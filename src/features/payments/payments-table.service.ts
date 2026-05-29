import { Injectable } from '@nestjs/common';
import { PaginateFunction, paginator } from 'prisma/paginator';
import { PrismaPaymentRepository } from 'src/prisma-repositories/payment.repo';

interface PaymentQueryParams {
  type: string;
  merchantId?: number;
  userId?: number;
}

@Injectable()
export class PaymentTableService {
  constructor(private paymentRepo: PrismaPaymentRepository) {}

  async getAllPayments(
    merchantId: number | null,
    userId: number | null,
    data: any,
  ) {
    const { type, search_term, page_number, start_date, end_date, page_size } =
      data;
    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0);

    // Set endDate to the end of the day
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999);

    const params: PaymentQueryParams = { type, merchantId, userId };

    const [
      totalPayment,
      totalSuccessfulPayment,
      totalOutstanding,
      payments,
      totalPaymentAmount,
      totalSuccessfulPaymentAmount,
      totalOutstandingAmount,
      totalPaymentLastWeek,
      totalSuccessfulPaymentLastWeek,
      totalOutstandingPaymentLastWeek,
    ] = await Promise.all([
      this.getCountByPaymentStatus(params, ''),
      this.getCountByPaymentStatus(params, 'successful'),
      this.getCountByPaymentStatus(params, 'pending'),
      this.fetchAllPayments(
        params,
        startDate.toISOString(),
        endDate.toISOString(),
        search_term,
        page_number,
        pageSize,
      ),
      this.sumAmountPaymentStatus(params, ''),
      this.sumAmountPaymentStatus(params, 'successful'),
      this.sumAmountPaymentStatus(params, 'pending'),
      this.countPaymentLastWeekByStatus(params, ''),
      this.countPaymentLastWeekByStatus(params, 'successful'),
      this.countPaymentLastWeekByStatus(params, 'pending'),
    ]);

    const totalPaymentChange = this.calculatePercentage(
      totalPaymentLastWeek,
      totalPayment,
    );
    const totalSuccessfulChange = this.calculatePercentage(
      totalSuccessfulPaymentLastWeek,
      totalSuccessfulPayment,
    );
    const totalOutstandingChange = this.calculatePercentage(
      totalOutstandingPaymentLastWeek,
      totalOutstanding,
    );

    return {
      data: payments.data,
      meta: payments.meta,
      total_payment: totalPaymentAmount,
      total_payment_success: totalSuccessfulPaymentAmount,
      total_payment_outstanding: totalOutstandingAmount,
      total_payment_percentage_change: totalPaymentChange,
      total_payment_success_percentage_change: totalSuccessfulChange,
      total_outstanding_percentage_change: totalOutstandingChange,
      message: 'Payments Fetched Successfully',
    };
  }

  private async calculatePercentage(
    value: number,
    total: number,
  ): Promise<number> {
    return (Math.max(total - value, 0) / total) * 100;
  }

  private async sumAmountPaymentStatus(
    params: PaymentQueryParams,
    paymentStatus: string,
  ) {
    const { type, merchantId, userId } = params;
    const where = this.buildWhereClause(
      type,
      merchantId,
      userId,
      paymentStatus,
    );
    return await this.paymentRepo.sum({ where, sum: { amount_paid: true } });
  }

  private async getCountByPaymentStatus(
    params: PaymentQueryParams,
    paymentStatus: string,
  ): Promise<number> {
    const where = this.buildWhereClause(
      params.type,
      params.merchantId,
      params.userId,
      paymentStatus,
    );
    return await this.paymentRepo.count({ where });
  }

  private async fetchAllPayments(
    params: PaymentQueryParams,
    startDate: string,
    endDate: string,
    searchTerm: string,
    pageNumber: number,
    pageSize: number,
  ) {
    const where = this.buildWhereClause(
      params.type,
      params.merchantId,
      params.userId,
    );
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.paymentRepo,
      {
        where: {
          ...where,
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          // OR: [{ biller: { contains: searchTerm?.toString(), mode: 'insensitive' } }],
        },
        orderBy: { id: 'desc' },
        include: { user: true },
      },
      { page: pageNumber, perPage: pageSize },
    );
  }

  private async countPaymentLastWeekByStatus(
    params: PaymentQueryParams,
    paymentStatus: string,
  ) {
    const where = this.buildWhereClause(
      params.type,
      params.merchantId,
      params.userId,
      paymentStatus,
      true,
    );
    return await this.paymentRepo.count({ where });
  }

  private buildWhereClause(
    type: string,
    merchantId: number | null,
    userId: number | null,
    paymentStatus?: string,
    lastWeek?: boolean,
  ) {
    const where: any = {
      payment_category: type,
      ...(merchantId && { merchant_id: merchantId }),
      ...(userId && { user_id: userId }),
      ...(paymentStatus && { payment_status: paymentStatus }),
    };

    if (lastWeek) {
      const lastWeekStartDate = new Date();
      lastWeekStartDate.setDate(lastWeekStartDate.getDate() - 7);
      where.AND = [{ createdAt: { gte: lastWeekStartDate } }];
    }

    return where;
  }
}
