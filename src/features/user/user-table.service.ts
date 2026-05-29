import { Injectable } from '@nestjs/common';
import { dataFetchDto } from './dto/dataFetch.dto';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { PaginateFunction, paginator } from 'prisma/paginator';

@Injectable()
export class UserTableService {
  constructor(private userRepo: PrismaUserRepository) {}

  async getAllUsers(data: any) {
    const { search_term, page_number, start_date, end_date, page_size, type } =
      data;

    const pageSize = page_size ?? 10;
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

    const newlyRegistered = await this.countNewlyRegisteredUsers(
      startOfToday,
      endOfToday,
    );
    const activeUsers = await this.countActiveUsers();
    const inActiveUsers = await this.countInactiveUsers();
    const totalUsers = await this.getTotalUsers();
    const allUsers = await this.fetchAllUsers(
      startDateISOString,
      endDateISOString,
      search_term,
      type,
      page_number,
      pageSize,
    );

    const activePercentage = this.calculatePercentage(activeUsers, totalUsers);
    const inactivePercentage = this.calculatePercentage(
      inActiveUsers,
      totalUsers,
    );
    const newPercentage = this.calculatePercentage(newlyRegistered, totalUsers);

    return {
      data: allUsers.data,
      meta: allUsers.meta,
      activeUsers,
      inActiveUsers,
      totalUsers,
      activePercentage,
      inactivePercentage,
      newPercentage,
      message: 'Users fetched successfully',
    };
  }

  async countNewlyRegisteredUsers(startDate: Date, endDate: Date) {
    return await this.userRepo.count({
      where: {
        AND: [
          { createdAt: { lte: startDate } },
          { createdAt: { gte: endDate } },
        ],
      },
    });
  }

  async countActiveUsers() {
    return await this.userRepo.count({
      where: {
        status: true,
      },
    });
  }

  async countInactiveUsers() {
    return await this.userRepo.count({
      where: {
        status: false,
      },
    });
  }

  async getTotalUsers() {
    return await this.userRepo.count({});
  }

  async fetchAllUsers(
    startDate: string,
    endDate: string,
    search_term: string,
    typeValue: boolean | null,
    page_number: number,
    pageSize: number,
  ) {
    const paginate: PaginateFunction = paginator({ perPage: pageSize });
    return await paginate(
      this.userRepo,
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
          status: typeValue !== null ? { equals: typeValue } : undefined,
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
