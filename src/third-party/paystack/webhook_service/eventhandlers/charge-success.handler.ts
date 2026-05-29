import { Injectable, Logger } from '@nestjs/common';
import { WebhookHandler } from '../interface/webhook-handler.interface';
import { WebhookData } from '../interface/webhook-data.interface';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import {
  AssetLoan,
  AssetRequest,
  PaymentStatus,
  RequestPaymentStatus,
} from '@prisma/client';
import { UserbalancehandlerService } from 'src/features/user/userbalance.service';
import { PrismaPaymentRepository } from 'src/prisma-repositories/payment.repo';
import { PrismaRepaymentRepository } from 'src/prisma-repositories/repayment.repo';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';
import { TransactionHelper } from 'src/helpers/transaction.helper';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { PrismaCardsRepository } from 'src/prisma-repositories/cards.repo';
import { CreateCardDto } from '../../dto/create-card.dto';
import { RepaymentHelper } from 'src/helpers/repayment.helper';

@Injectable()
export class ChargeSuccessfulHandler implements WebhookHandler {
  private readonly logger = new Logger(ChargeSuccessfulHandler.name);

  constructor(
    private readonly assetRequestRepo: PrismaAssetRequestRepository,
    private readonly userBalanceHandler: UserbalancehandlerService,
    private readonly paymentRepo: PrismaPaymentRepository,
    private readonly repaymentRepo: PrismaRepaymentRepository,
    private readonly assetLoanRepo: PrismaAssetLoanRepository,
    private readonly transactionHelper: TransactionHelper,
    private readonly userRepo: PrismaUserRepository,
    private readonly cardRepo: PrismaCardsRepository,
    private readonly repaymentHelper: RepaymentHelper,
  ) {}

  async handle(payload: WebhookData): Promise<void> {
    console.log(payload);

    const payment_channel = payload.data.channel;

    switch (payment_channel) {
      case 'card':
        await this.processCardPayment(payload.data);
        return;
      case 'bank_transfer':
        await this.processTransferPayment(payload.data);
        return;
      default:
        this.logger.warn(`Unexpected payment channel: ${payment_channel}`);
        break;
    }
  }

  private async processCardPayment(data: any) {
    const findUser = await this.userRepo.findUserByAny(data.customer.email);

    if (findUser) {
      await this.userBalanceHandler.creditUserBalance({
        userId: findUser.id,
        amount: data.amount,
      });

      await this.recordCreditPayment(data.amount, findUser.id);

      const checkCards = await this.cardRepo.findCardsByLast4(
        data.authorization.last4,
      );

      if (checkCards == null) {
        await this.saveCardInfo(
          data.authorization,
          findUser.id,
          data.reference,
        );
      }

      return;
    }

    this.logger.warn('User Not Found');

    return;
  }

  private async processTransferPayment(data: any) {
    const findAssetRequest =
      await this.assetRequestRepo.findAssetRequestByAccountNumber(
        data.authorization.receiver_bank_account_number,
      );

    if (findAssetRequest != null) {
      const payment_plan = findAssetRequest.payment_plan;

      let actual_amount: number;

      let payment_status: RequestPaymentStatus;

      switch (payment_plan) {
        case 'lease_to_own':
          if (findAssetRequest.asset_loan != null) {
            // TODO: made changes here
            await this.repaymentHelper.recordRepayment(
              findAssetRequest.asset_loan,
              data.amount,
            );
          }

          await this.createAssetLoan(findAssetRequest, data.amount);

          return;
        case 'outright_buy':
          const new_amount_paid =
            findAssetRequest.amount_paid + Number(data.amount);

          if (new_amount_paid >= findAssetRequest.total_amount) {
            actual_amount = findAssetRequest.total_amount;
            const excess = new_amount_paid - actual_amount;

            if (excess > 0) {
              await this.userBalanceHandler.creditUserBalance({
                userId: findAssetRequest.user_id,
                amount: excess,
              });

              await this.recordCreditPayment(excess, findAssetRequest.user_id);
            }

            //Determine Installation Date

            //Update Asset Request
            await this.assetRequestRepo.updateAssetRequest(
              findAssetRequest.id,
              {
                payment_status: 'completed',
                amount_paid: actual_amount,
                deposit_status: 'DONE',
                installation_status: 'PENDING',
              },
            );

            await this.recordPayment(
              data.reference,
              actual_amount,
              findAssetRequest,
            );
          } else if (new_amount_paid < findAssetRequest.total_amount) {
            //Update Asset Request
            await this.assetRequestRepo.updateAssetRequest(
              findAssetRequest.id,
              {
                payment_status: 'partial',
                amount_paid: new_amount_paid,
                deposit_status: 'PARTIAL',
              },
            );

            await this.recordPayment(
              data.reference,
              new_amount_paid,
              findAssetRequest,
            );
          }
          //send Notification

          return;
        default:
          this.logger.warn(`Unexpected payment plan: ${payment_plan}`);
          break;
      }
    }

    this.logger.warn('Asset Request Not Found');

    return;
  }

  private async saveCardInfo(
    data: CreateCardDto,
    user_id: number,
    ref: string,
  ) {
    await this.cardRepo.createCard(data, user_id, ref);
  }

  private async createAssetLoan(
    asset_request: AssetRequest,
    deposit_amount: number,
  ) {
    const total_loan_amount = asset_request.total_amount;
    const duration = asset_request.repayment_tenure;

    // Calculate repayment_start_date and repayment_end_date
    const repayment_start_date = new Date();
    const repayment_end_date = new Date();
    repayment_end_date.setMonth(repayment_end_date.getMonth() + duration);

    // Calculate monthly_amount
    const monthly_amount =
      (total_loan_amount - asset_request.preferred_upfront) / duration;

    if (deposit_amount >= asset_request.preferred_upfront) {
      // TODO  Update Asset Request

      await this.assetRequestRepo.updateAssetRequest(asset_request.id, {
        amount_paid: deposit_amount,
        payment_status: 'partial',
        deposit_status: 'DONE',
        installation_status: 'PENDING',
      });

      // Calculate next_due_date and next_amount_due
      const next_due_date = new Date(repayment_start_date);
      next_due_date.setMonth(next_due_date.getMonth() + 1);

      let next_amount_due = monthly_amount;
      // Deduct excess amount from monthly_amount
      const excess_amount = deposit_amount - asset_request.preferred_upfront;
      if (excess_amount > 0) {
        next_amount_due -= excess_amount;

        // If next_amount_due is negative, adjust next_due_date and next_amount_due
        if (next_amount_due < 0) {
          const months_to_skip = Math.ceil(
            Math.abs(next_amount_due) / monthly_amount,
          );
          next_due_date.setMonth(next_due_date.getMonth() + months_to_skip);
          next_amount_due += months_to_skip * monthly_amount;
        }
      }

      const create_asset_loan = await this.assetLoanRepo.create({
        repayment_start_date: repayment_start_date,
        repayment_end_date: repayment_end_date,
        duration: duration,
        monthly_amount: monthly_amount,
        next_amount_due: next_amount_due,
        next_due_date: next_due_date,
        total_amount: total_loan_amount,
        amount_paid: deposit_amount, // Initial amount paid is the deposit amount
        remaining_balance: total_loan_amount - deposit_amount, // Initial remaining balance is total loan amount minus deposit amount
        status: 'pending', // Assuming loan status starts as pending
        user: {
          connect: { id: asset_request.user_id },
        },
        interest_rate: 20,
        asset_request: {
          connect: { id: asset_request.id },
        },
      });

      const ref = await this.transactionHelper.generateUniqueReference(10);

      await this.repaymentRepo.create({
        asset_loan: { connect: { id: create_asset_loan.id } },
        payment_ref: ref,
        date_paid: repayment_start_date,
        amount_paid: deposit_amount,
        user_id: asset_request.user_id,
      });

      return;
    }

    await this.assetRequestRepo.updateAssetRequest(asset_request.id, {
      amount_paid: deposit_amount,
      payment_status: 'partial',
      deposit_status: 'PARTIAL',
      installation_status: 'PENDING',
    });

    // Calculate next_due_date and next_amount_due
    const next_due_date = new Date(repayment_start_date);
    next_due_date.setMonth(next_due_date.getMonth() + 1);

    const next_amount_due = monthly_amount;
  }

  private async recordPayment(
    reference: string,
    amount: number,
    asset_request: AssetRequest,
  ) {
    const currentDate = new Date();

    await this.paymentRepo.createPaymentForAssetRequest(
      {
        payment_ref: reference,
        amount_paid: amount,
        payment_status: 'successful',
        payment_category: 'asset',
        payment_type: 'debit',
        date_paid: currentDate,
      },
      asset_request.id,
      asset_request.user_id,
    );
  }

  private async recordCreditPayment(amount: number, user_id: number) {
    const currentDate = new Date();

    const ref = await this.transactionHelper.generateUniqueReference(10);

    await this.paymentRepo.createPaymentForUser(
      {
        payment_ref: ref,
        amount_paid: amount,
        payment_status: 'successful',
        payment_category: 'deposit',
        payment_type: 'credit',
        date_paid: currentDate,
      },
      user_id,
    );
  }

  // async recordRepayment(asset_loan: AssetLoan, amount_paid: number) {
  //   const new_amount_paid = asset_loan.amount_paid + amount_paid;

  //   const ref = await this.transactionHelper.generateUniqueReference(10);

  //   if (new_amount_paid >= asset_loan.total_amount) {
  //     const excess = new_amount_paid - asset_loan.total_amount;

  //     const actual_amount = asset_loan.total_amount;

  //     if (excess > 0) {
  //       const update_asset_loan = await this.assetLoanRepo.update(
  //         asset_loan.id,
  //         {
  //           amount_paid: actual_amount,
  //           remaining_balance: 0,
  //           status: 'completed',
  //         },
  //       );

  //       await this.userBalanceHandler.creditUserBalance({
  //         userId: asset_loan.user_id,
  //         amount: excess,
  //       });

  //       //record
  //     }

  //     await this.assetRequestRepo.updateAssetRequest(
  //       asset_loan.asset_request_id,
  //       {
  //         amount_paid: new_amount_paid,
  //         payment_status: 'completed',
  //       },
  //     );

  //     await this.repaymentRepo.create({
  //       asset_loan: { connect: { id: asset_loan.id } },
  //       payment_ref: ref,
  //       date_paid: new Date(),
  //       amount_paid: actual_amount,
  //       user_id: asset_loan.user_id,
  //     });

  //     //TODO Send Notification

  //     return;
  //   }
  //   // Calculate next_due_date and next_amount_due
  //   const next_due_date = new Date(asset_loan.next_due_date);
  //   next_due_date.setMonth(next_due_date.getMonth() + 1);

  //   let next_amount_due = asset_loan.monthly_amount;
  //   // Deduct excess amount from monthly_amount
  //   const excess_amount = amount_paid - asset_loan.next_amount_due;
  //   if (excess_amount > 0) {
  //     next_amount_due -= excess_amount;

  //     // If next_amount_due is negative, adjust next_due_date and next_amount_due
  //     if (next_amount_due < 0) {
  //       const months_to_skip = Math.ceil(
  //         Math.abs(next_amount_due) / asset_loan.monthly_amount,
  //       );
  //       next_due_date.setMonth(next_due_date.getMonth() + months_to_skip);
  //       next_amount_due += months_to_skip * asset_loan.monthly_amount;
  //     }
  //   }

  //   const update_asset_loan = await this.assetLoanRepo.update(asset_loan.id, {
  //     next_amount_due,
  //     next_due_date,
  //     amount_paid: new_amount_paid,
  //     remaining_balance: asset_loan.total_amount - new_amount_paid,
  //   });

  //   await this.repaymentRepo.create({
  //     asset_loan: { connect: { id: asset_loan.id } },
  //     payment_ref: ref,
  //     date_paid: new Date(),
  //     amount_paid: amount_paid,
  //     user_id: asset_loan.user_id,
  //   });

  //   await this.assetRequestRepo.updateAssetRequest(
  //     asset_loan.asset_request_id,
  //     {
  //       amount_paid: new_amount_paid,
  //     },
  //   );

  //   //TODO Send Notification
  // }
}
