import { Injectable } from '@nestjs/common';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { dataFetchDto } from './dto/dataFetch.dto';
import { PaginateFunction, paginator } from 'prisma/paginator';

@Injectable()
export class MerchantTableService {
  constructor(private merchantRepo: PrismaMerchantRepository) {}

  async getAllMerchants(data: any) {
    const { search_term, page_number, start_date, end_date, page_size, type } =
      data;

    const pageSize = page_size ?? 10;
    // Set startDate to the start of today (00:00:00)
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0);

    // Set endDate to the end of today (23:59:59.999)
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999);

    // Convert to ISO string if needed
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

    const startOfToday = new Date();
    startOfToday.setHours(0, 0, 0, 0); // set time to 00:00:00.000

    const endOfToday = new Date();
    endOfToday.setHours(23, 59, 59, 999); // set time to 23:59:59.999

    const newlyRegistered = await this.countNewlyRegisteredMerchants(
      startOfToday,
      endOfToday,
    );
    const activeMerchants = await this.countActiveMerchants();
    const inActiveMerchants = await this.countInactiveMerchants();
    const totalMerchants = await this.getTotalMerchants();
    const allMerchants = await this.fetchAllMerchants(
      startDateISOString,
      endDateISOString,
      search_term,
      type,
      page_number,
      pageSize,
    );

    const activePercentage = this.calculatePercentage(
      activeMerchants,
      totalMerchants,
    );
    const inactivePercentage = this.calculatePercentage(
      inActiveMerchants,
      totalMerchants,
    );
    const newPercentage = this.calculatePercentage(
      newlyRegistered,
      totalMerchants,
    );

    return {
      data: allMerchants.data,
      meta: allMerchants.meta,
      activeMerchants,
      inActiveMerchants,
      totalMerchants,
      activePercentage,
      inactivePercentage,
      newPercentage,
      message: 'Merchants fetched successfully',
    };
  }

  //functions
  async countNewlyRegisteredMerchants(startDate: Date, endDate: Date) {
    return await this.merchantRepo.count({
      where: {
        AND: [
          { createdAt: { lte: startDate } },
          { createdAt: { gte: endDate } },
        ],
      },
    });
  }

  async countActiveMerchants() {
    return await this.merchantRepo.count({
      where: {
        kycStatus: 'verified',
      },
    });
  }

  async countInactiveMerchants() {
    return await this.merchantRepo.count({
      where: {
        kycStatus: 'notverified',
      },
    });
  }

  async getTotalMerchants() {
    return await this.merchantRepo.count({});
  }

  async fetchAllMerchants(
    startDate: string,
    endDate: string,
    search_term: string,
    typeValue: string | null,
    page_number: number,
    pageSize: number,
  ) {
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.merchantRepo,
      {
        where: {
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          OR: [
            {
              businessName: {
                contains: search_term?.toString(),
                mode: 'insensitive',
              },
            },
          ],
          kycStatus:
            typeValue != null && typeValue != ''
              ? { equals: typeValue }
              : undefined,
        },
        orderBy: {
          id: 'desc',
        },
      },
      {
        page: page_number,
        perPage: pageSize,
      },
    );
  }

  async calculatePercentage(value: number, total: number): Promise<number> {
    return (Math.max(total - value, 0) / total) * 100;
  }
}
