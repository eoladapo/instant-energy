import { UserbalancehandlerService } from 'src/features/user/userbalance.service';
import { PrismaRepaymentRepository } from 'src/prisma-repositories/repayment.repo';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';
import { TransactionHelper } from 'src/helpers/transaction.helper';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import { AssetLoan } from '@prisma/client';
import { Injectable } from '@nestjs/common';

@Injectable()
export class RepaymentHelper {
  constructor(
    private readonly assetRequestRepo: PrismaAssetRequestRepository,
    private readonly userBalanceHandler: UserbalancehandlerService,
    private readonly repaymentRepo: PrismaRepaymentRepository,
    private readonly assetLoanRepo: PrismaAssetLoanRepository,
    private readonly transactionHelper: TransactionHelper,
  ) {}

  async recordRepayment(asset_loan: AssetLoan, amount_paid: number) {
    const new_amount_paid = asset_loan.amount_paid + amount_paid;

    const ref = await this.transactionHelper.generateUniqueReference(10);

    if (new_amount_paid >= asset_loan.total_amount) {
      const excess = new_amount_paid - asset_loan.total_amount;

      const actual_amount = asset_loan.total_amount;

      if (excess > 0) {
        const update_asset_loan = await this.assetLoanRepo.update(
          asset_loan.id,
          {
            amount_paid: actual_amount,
            remaining_balance: 0,
            status: 'completed',
          },
        );

        await this.userBalanceHandler.creditUserBalance({
          userId: asset_loan.user_id,
          amount: excess,
        });

        //record
      }

      await this.assetRequestRepo.updateAssetRequest(
        asset_loan.asset_request_id,
        {
          amount_paid: new_amount_paid,
          payment_status: 'completed',
        },
      );

      await this.repaymentRepo.create({
        asset_loan: { connect: { id: asset_loan.id } },
        payment_ref: ref,
        date_paid: new Date(),
        amount_paid: actual_amount,
        user_id: asset_loan.user_id,
      });

      //TODO Send Notification

      return;
    }
    // Calculate next_due_date and next_amount_due
    const next_due_date = new Date(asset_loan.next_due_date);
    next_due_date.setMonth(next_due_date.getMonth() + 1);

    let next_amount_due = asset_loan.monthly_amount;
    // Deduct excess amount from monthly_amount
    const excess_amount = amount_paid - asset_loan.next_amount_due;
    if (excess_amount > 0) {
      next_amount_due -= excess_amount;

      // If next_amount_due is negative, adjust next_due_date and next_amount_due
      if (next_amount_due < 0) {
        const months_to_skip = Math.ceil(
          Math.abs(next_amount_due) / asset_loan.monthly_amount,
        );
        next_due_date.setMonth(next_due_date.getMonth() + months_to_skip);
        next_amount_due += months_to_skip * asset_loan.monthly_amount;
      }
    }

    const update_asset_loan = await this.assetLoanRepo.update(asset_loan.id, {
      next_amount_due,
      next_due_date,
      amount_paid: new_amount_paid,
      remaining_balance: asset_loan.total_amount - new_amount_paid,
    });

    await this.repaymentRepo.create({
      asset_loan: { connect: { id: asset_loan.id } },
      payment_ref: ref,
      date_paid: new Date(),
      amount_paid: amount_paid,
      user_id: asset_loan.user_id,
    });

    await this.assetRequestRepo.updateAssetRequest(
      asset_loan.asset_request_id,
      {
        amount_paid: new_amount_paid,
      },
    );

    //TODO Send Notification
  }
}
