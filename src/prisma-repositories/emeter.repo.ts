import { Injectable } from '@nestjs/common';
import { EMeter, Prisma } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class PrismaEMeterRepository {
  constructor(private prisma: PrismaService) {}

  async createMeter(data: Prisma.EMeterCreateInput): Promise<EMeter> {
    return await this.prisma.eMeter.create({ data });
  }

  async getMeterById(id: number): Promise<EMeter | null> {
    return await this.prisma.eMeter.findUnique({ where: { id } });
  }

  async getMeterByNumber(
    meter_number: string,
    user_id: number,
  ): Promise<EMeter | null> {
    return await this.prisma.eMeter.findFirst({
      where: { meter_number, user_id },
    });
  }

  async getMetersByUserId(user_id: number): Promise<EMeter[] | []> {
    return await this.prisma.eMeter.findMany({ where: { user_id } });
  }

  async updateMeter(
    id: number,
    data: Prisma.EMeterUpdateInput,
  ): Promise<EMeter | null> {
    return await this.prisma.eMeter.update({ where: { id }, data });
  }

  async deleteMeter(id: number): Promise<EMeter | null> {
    return await this.prisma.eMeter.delete({ where: { id } });
  }
}
