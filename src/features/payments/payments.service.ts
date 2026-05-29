import { BadRequestException, Injectable } from '@nestjs/common';
import { AssetLoan } from '@prisma/client';
import { RepaymentHelper } from 'src/helpers/repayment.helper';
import { TransactionHelper } from 'src/helpers/transaction.helper';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import { PrismaPaymentRepository } from 'src/prisma-repositories/payment.repo';

@Injectable()
export class PaymentsService {
  constructor(
    private readonly paymentRepo: PrismaPaymentRepository,
    private readonly transactionHelper: TransactionHelper,
    private readonly assetRequestRepo: PrismaAssetRequestRepository,
    private readonly repaymentHelper: RepaymentHelper,
  ) {}

  async getPaymentById(id: number) {
    const payment = await this.paymentRepo.getSinglePayment(Number(id));

    if (!payment) {
      throw new BadRequestException('Paymemnt Id does not exist');
    }

    return {
      data: payment,
      message: 'Payment Fetched Successfully',
    };
  }

  async getUserPayments(userId: number) {
    const payments = await this.paymentRepo.getPaymentForUser(userId);

    return {
      data: payments,
      message: 'Payments Fetched Successfully',
    };
  }

  async createAssetRequestPayment(
    data: any,
  ): Promise<{ data: any; message: string }> {
    if (data.amount_paid <= 0) {
      throw new BadRequestException('Payment amount must be positive');
    }

    // Find asset request with all relations including asset_loan
    const asset_request = await this.assetRequestRepo.findAssetRequestByUUID(
      data.asset_request_id,
    );

    if (!asset_request) {
      throw new BadRequestException('Asset Request Id does not exist');
    }

    const asset_loan = (asset_request as { asset_loan?: AssetLoan }).asset_loan;

    if (!asset_loan) {
      throw new BadRequestException(
        'No asset loan associated with this request. Please create an asset loan first',
      );
    }

    // create payment
    const createPayment = await this.repaymentHelper.recordRepayment(
      asset_loan,
      data.amount_paid,
    );
    return {
      data: createPayment,
      message: 'Asset Request Payment created successfully',
    };
  }

  async createPaymentForMerchant(merchantId: number, data: any) {
    const currentDate = new Date();

    const ref = await this.transactionHelper.generateUniqueReference(10);

    const asset_request = await this.assetRequestRepo.findAssetRequestById(
      Number(data.asset_request_id),
    );

    const createPayment = await this.paymentRepo.createPaymentForMerchant(
      {
        payment_ref: ref,
        amount_paid: data.amount_paid,
        balance_amount: data.balance_amount,
        date_paid: currentDate,
        payment_category: 'merchant',
        payment_status: 'successful',
        payment_type: 'credit',
      },
      merchantId,
    );

    return {
      data: createPayment,
      message: 'Payments Created Successfully',
    };
  }
}
