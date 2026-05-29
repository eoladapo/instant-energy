import { Injectable } from '@nestjs/common';
import { PrismaClient } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';

const prisma = new PrismaClient();

@Injectable()
export class ActivityLogService {
  constructor(private readonly prisma: PrismaService) {}

  static async createActivityLog(userType: string, description: string) {
    const create = await prisma.activityLog.create({
      data: {
        type: userType,
        content: description,
      },
    });

    return {
      data: create,
    };
  }

  async getActivityLogs(type: string) {
    const get = await this.prisma.activityLog.findMany({
      where: {
        type,
      },
      orderBy: {
        createdAt: 'desc',
      },
    });

    return {
      data: get,
    };
  }
}
