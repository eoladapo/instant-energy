import { Injectable } from '@nestjs/common';
import { dataFetchDto } from './dto/dataFetch.dto';
import { PrismaAdminRepository } from 'src/prisma-repositories/admin.repo';
import { PaginateFunction, paginator } from 'prisma/paginator';

@Injectable()
export class AdminTableService {
  constructor(private adminRepo: PrismaAdminRepository) {}

  async getAllStaffs(data: dataFetchDto) {
    const { search_term, page_number, start_date, end_date, page_size, type } =
      data;

    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0); // set time to 00:00:00.000
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999); // set time to 23:59:59.999
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

    const startOfToday = new Date();
    startOfToday.setHours(0, 0, 0, 0); // set time to 00:00:00.000

    const endOfToday = new Date();
    endOfToday.setHours(23, 59, 59, 999); // set time to 23:59:59.999

    const newlyRegistered = await this.countNewlyRegisteredStaffs(
      startOfToday,
      endOfToday,
    );
    const activeStaffs = await this.countActiveStaffs();
    const inActiveStaffs = await this.countInactiveStaffs();
    const totalStaffs = await this.getTotalStaffs();
    const allStaff = await this.fetchAllAdmins(
      startDateISOString,
      endDateISOString,
      search_term,
      type,
      page_number,
      pageSize,
    );

    const activePercentage = this.calculatePercentage(
      activeStaffs,
      totalStaffs,
    );
    const inactivePercentage = this.calculatePercentage(
      inActiveStaffs,
      totalStaffs,
    );
    const newPercentage = this.calculatePercentage(
      newlyRegistered,
      totalStaffs,
    );

    return {
      data: allStaff.data,
      meta: allStaff.meta,
      activeStaffs,
      inActiveStaffs,
      totalStaffs,
      activePercentage,
      inactivePercentage,
      newPercentage,
      message: 'Staffs fetched successfully',
    };
  }

  async countNewlyRegisteredStaffs(startDate: Date, endDate: Date) {
    return await this.adminRepo.count({
      where: {
        AND: [
          { createdAt: { lte: startDate } },
          { createdAt: { gte: endDate } },
        ],
      },
    });
  }

  async countActiveStaffs() {
    return await this.adminRepo.count({
      where: {
        status: true,
      },
    });
  }

  async countInactiveStaffs() {
    return await this.adminRepo.count({
      where: {
        status: false,
      },
    });
  }

  async getTotalStaffs() {
    return await this.adminRepo.count({});
  }

  async fetchAllAdmins(
    startDate: string,
    endDate: string,
    search_term: string,
    typeValue: boolean | null,
    page_number: number,
    pageSize: number,
  ) {
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.adminRepo,
      {
        where: {
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          OR: [
            {
              fullname: {
                contains: search_term?.toString(),
                mode: 'insensitive',
              },
            },
            {
              firstname: {
                contains: search_term?.toString(),
                mode: 'insensitive',
              },
            },
            {
              lastname: {
                contains: search_term?.toString(),
                mode: 'insensitive',
              },
            },
            {
              email: { contains: search_term?.toString(), mode: 'insensitive' },
            },
            {
              phone: { contains: search_term?.toString(), mode: 'insensitive' },
            },
          ],
          // status: typeValue !== null ? { equals: typeValue } : undefined,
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

  calculatePercentage(value: number, total: number): number {
    return (Math.max(total - value, 0) / total) * 100;
  }
}
