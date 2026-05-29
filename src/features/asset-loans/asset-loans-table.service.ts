import { Injectable } from '@nestjs/common';
import { PaginateFunction, paginator } from 'prisma/paginator';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';

@Injectable()
export class AssetLoanTableService {
  constructor(private assetLoanRepo: PrismaAssetLoanRepository) {}

  async getAllAssetLoans(userId: number | null, data: any) {
    // Extract data from the request payload
    const { search_term, page_number, start_date, end_date, page_size } = data;
    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0); // set time to 00:00:00.000
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999); // set time to 23:59:59.999
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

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
      this.sumTotalAmountByStatus('', userId),
      this.sumTotalAmountByStatus('pending', userId),
      this.sumTotalAmountByStatus('completed', userId),
      this.fetchAllAssetLoans(
        userId,
        startDateISOString,
        endDateISOString,
        search_term,
        page_number,
        pageSize,
      ),
      this.sumTotalAmountLastWeekByStatus('', userId),
      this.sumTotalAmountLastWeekByStatus('pending', userId),
      this.sumTotalAmountLastWeekByStatus('completed', userId),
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

    // Return the data
    return {
      data: assetLoans.data,
      meta: assetLoans.meta,
      total_loan_amount: totalLoanAmount,
      total_outstanding_amount: totalOutstandingAmount,
      total_completed_amount: totalCompletedAmount,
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

  private async sumTotalAmountByStatus(
    status: string,
    userId: number | null,
  ): Promise<number> {
    const where = this.buildWhereClause(status, userId);
    return await this.assetLoanRepo.sum({ where, sum: { total_amount: true } });
  }

  private async fetchAllAssetLoans(
    userId: number | null,
    startDate: string,
    endDate: string,
    searchTerm: string,
    pageNumber: number,
    pageSize: number,
  ) {
    const where = this.buildWhereClause('', userId);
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
        include: { user: true, repayments: true, asset_request: true },
        orderBy: { id: 'desc' },
      },
      { page: pageNumber, perPage: pageSize },
    );
  }

  private async sumTotalAmountLastWeekByStatus(
    status: string,
    userId: number | null,
  ): Promise<number> {
    const where = this.buildWhereClause(status, userId, true);
    return await this.assetLoanRepo.sum({ where, sum: { total_amount: true } });
  }

  private buildWhereClause(
    status: string,
    userId: number | null,
    lastWeek?: boolean,
  ) {
    const where: any = { ...(userId && { user_id: userId }) };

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
