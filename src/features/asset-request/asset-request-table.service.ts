import { Injectable } from '@nestjs/common';
import { PaginateFunction, paginator } from 'prisma/paginator';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';

interface AssetRequestQueryParams {
  type: string;
  merchantId?: number;
  userId?: number;
}

@Injectable()
export class AssetRequestTableService {
  constructor(private assetRequestRepo: PrismaAssetRequestRepository) {}

  async getAllAssetRequests(
    merchantId: number | null,
    userId: number | null,
    data: any,
  ) {
    // Extract data from the request payload
    const { type, search_term, page_number, start_date, end_date, page_size } =
      data;
    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0); // set time to 00:00:00.000
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999); // set time to 23:59:59.999
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

    // Define parameters for the query
    const params: AssetRequestQueryParams = { type, merchantId, userId };

    // Fetch various statistics about asset requests
    const [
      totalApproved,
      totalDeclined,
      totalActive,
      assetRequests,
      totalApprovedLastWeek,
      totalDeclinedLastWeek,
      totalActiveLastWeek,
    ] = await Promise.all([
      this.getCountByStatus(params, 'approved'),
      this.getCountByStatus(params, 'declined'),
      this.getCountByStatus(params, null),
      this.fetchAllAssetRequests(
        params,
        startDateISOString,
        endDateISOString,
        search_term,
        page_number,
        pageSize,
      ),
      this.countAssetRequestsLastWeekByStatus(params, 'approved'),
      this.countAssetRequestsLastWeekByStatus(params, 'declined'),
      this.countAssetRequestsLastWeekByStatus(params, null),
    ]);

    // Calculate percentage changes
    const totalApprovedChange = this.calculatePercentage(
      totalApprovedLastWeek,
      totalApproved,
    );
    const totalDeclinedChange = this.calculatePercentage(
      totalDeclinedLastWeek,
      totalDeclined,
    );
    const totalActiveChange = this.calculatePercentage(
      totalActiveLastWeek,
      totalActive,
    );

    // Return the data
    return {
      data: assetRequests.data,
      meta: assetRequests.meta,
      total_approved: totalApproved,
      total_declined: totalDeclined,
      total_active: totalActive,
      total_approved_percentage_change: totalApprovedChange,
      total_declined_percentage_change: totalDeclinedChange,
      total_active_percentage_change: totalActiveChange,
      message: 'Asset Requests Fetched Successfully',
    };
  }

  private async calculatePercentage(
    value: number,
    total: number,
  ): Promise<number> {
    return (Math.max(total - value, 0) / total) * 100;
  }

  private async getCountByStatus(
    params: AssetRequestQueryParams,
    status: string,
  ): Promise<number> {
    const where = this.buildWhereClause(params, status);
    return await this.assetRequestRepo.count({ where });
  }

  private async fetchAllAssetRequests(
    params: AssetRequestQueryParams,
    startDate: string,
    endDate: string,
    searchTerm: string,
    pageNumber: number,
    pageSize: number,
  ) {
    const where = this.buildWhereClause(params);
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.assetRequestRepo,
      {
        where: {
          ...where,
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          // OR: [{ product_id: { contains: searchTerm?.toString(), mode: 'insensitive' } }],
        },
        include: { user: true },
        orderBy: { id: 'desc' },
      },
      { page: pageNumber, perPage: pageSize },
    );
  }

  private async countAssetRequestsLastWeekByStatus(
    params: AssetRequestQueryParams,
    status: string,
  ) {
    const where = this.buildWhereClause(params, status, true);
    return await this.assetRequestRepo.count({ where });
  }

  private buildWhereClause(
    params: AssetRequestQueryParams,
    status?: string,
    lastWeek?: boolean,
  ) {
    const { type, merchantId, userId } = params;
    const where: any = {
      ...(merchantId && {
        product: {
          merchantId,
        },
      }),
      ...(userId && { user_id: userId }),
    };

    if (type) {
      where.credit_check_status = type.toUpperCase();
    }

    if (lastWeek) {
      const lastWeekStartDate = new Date();
      lastWeekStartDate.setDate(lastWeekStartDate.getDate() - 7);
      where.AND = [{ createdAt: { gte: lastWeekStartDate } }];
    }

    return where;
  }
}
