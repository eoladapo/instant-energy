import { Injectable } from '@nestjs/common';
import { PaginateFunction, paginator } from 'prisma/paginator';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';

@Injectable()
export class UntappedLoansTableService {
  constructor(private assetLoanRepo: PrismaAssetLoanRepository) {}

  async getAllAssetLoans(data: any) {
    // Extract data from the request payload
    const { search_term, page_number, start_date, end_date, page_size } = data;
    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date).toISOString();
    const endDate = new Date(end_date).toISOString();

    const totalOutstanding =
      (await this.sumTotalAmountByStatus('pending')) -
      (await this.sumTotalAmountPaid('pending'));

    // Fetch various statistics about asset loans
    const [
      totalLoanAmount,
      totalOutstandingAmount,
      totalCompletedAmount,
      assetLoans,
      totalLoanAmountLastWeek,
      totalOutstandingAmountLastWeek,
      totalCompletedAmountLastWeek,
    ] = await Promise.all([
      this.sumTotalAmountByStatus(''),
      totalOutstanding,
      this.sumTotalAmountByStatus('completed'),
      this.fetchAllAssetLoans(
        startDate,
        endDate,
        search_term,
        page_number,
        pageSize,
      ),
      this.sumTotalAmountLastWeekByStatus(''),
      this.sumTotalAmountLastWeekByStatus('pending'),
      this.sumTotalAmountLastWeekByStatus('completed'),
    ]);

    // Calculate percentage changes
    const totalLoanAmountChange = this.calculatePercentage(
      totalLoanAmountLastWeek,
      totalLoanAmount,
    );
    const totalOutstandingAmountChange = this.calculatePercentage(
      totalOutstandingAmountLastWeek,
      totalOutstandingAmount,
    );
    const totalCompletedAmountChange = this.calculatePercentage(
      totalCompletedAmountLastWeek,
      totalCompletedAmount,
    );

    // Convert Naira amounts to dollars
    const conversionRate = 858.52;
    const totalLoanAmountInDollars = totalLoanAmount / conversionRate;
    const totalOutstandingAmountInDollars =
      totalOutstandingAmount / conversionRate;
    const totalCompletedAmountInDollars = totalCompletedAmount / conversionRate;

    // Convert Naira amounts in asset loans data to dollars
    const assetLoansDataInDollars = assetLoans.data.map((loan: any) => ({
      ...loan,
      monthly_amount: loan.monthly_amount / conversionRate,
      next_amount_due: loan.next_amount_due / conversionRate,
      total_amount: loan.total_amount / conversionRate,
      amount_paid: loan.amount_paid / conversionRate,
      remaining_balance: loan.remaining_balance / conversionRate,
    }));

    // Return the data
    return {
      data: assetLoansDataInDollars,
      meta: assetLoans.meta,
      total_loan_amount: totalLoanAmountInDollars,
      total_outstanding_amount: totalOutstandingAmountInDollars,
      total_completed_amount: totalCompletedAmountInDollars,
      total_loan_amount_percentage_change: totalLoanAmountChange,
      total_outstanding_amount_percentage_change: totalOutstandingAmountChange,
      total_completed_amount_percentage_change: totalCompletedAmountChange,
      message: 'Asset Loans Fetched Successfully',
    };
  }

  private async calculatePercentage(
    value: number,
    total: number,
  ): Promise<number> {
    return (Math.max(total - value, 0) / total) * 100;
  }

  private async sumTotalAmountByStatus(status: string): Promise<number> {
    const where = this.buildWhereClause(status);
    return await this.assetLoanRepo.sum({ where, sum: { total_amount: true } });
  }

  private async sumTotalAmountPaid(status: string): Promise<number> {
    const where = this.buildWhereClause(status);
    return await this.assetLoanRepo.sum({ where, sum: { amount_paid: true } });
  }

  private async fetchAllAssetLoans(
    startDate: string,
    endDate: string,
    searchTerm: string,
    pageNumber: number,
    pageSize: number,
  ) {
    const where = this.buildWhereClause('');
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.assetLoanRepo,
      {
        where: {
          ...where,
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          // OR: [{ title: { contains: searchTerm?.toString(), mode: 'insensitive' } }],
        },
        include: {
          user: true,
          repayments: true,
          asset_request: { include: { product: true } },
        },
        orderBy: { id: 'desc' },
      },
      { page: pageNumber, perPage: pageSize },
    );
  }

  private async sumTotalAmountLastWeekByStatus(
    status: string,
  ): Promise<number> {
    const where = this.buildWhereClause(status, true);
    return await this.assetLoanRepo.sum({ where, sum: { total_amount: true } });
  }

  private buildWhereClause(status: string, lastWeek?: boolean) {
    const where: any = {};

    if (status) {
      where.status = status;
    }

    if (lastWeek) {
      const lastWeekStartDate = new Date();
      lastWeekStartDate.setDate(lastWeekStartDate.getDate() - 7);
      where.AND = [{ createdAt: { gte: lastWeekStartDate } }];
    }

    return where;
  }
}
