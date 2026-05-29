import { Injectable } from '@nestjs/common';
import { Prisma, Payment, Repayment } from '@prisma/client'; // Import Prisma types
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class PrismaRepaymentRepository {
  constructor(private readonly prisma: PrismaService) {}

  async create(paymentData: Prisma.RepaymentCreateInput): Promise<Repayment> {
    return this.prisma.repayment.create({ data: paymentData });
  }

  async findAll(): Promise<Repayment[]> {
    return this.prisma.repayment.findMany();
  }

  async findById(id: number): Promise<Repayment | null> {
    return this.prisma.repayment.findUnique({ where: { id } });
  }

  async update(
    id: number,
    paymentData: Prisma.RepaymentUpdateInput,
  ): Promise<Repayment> {
    return this.prisma.repayment.update({ where: { id }, data: paymentData });
  }

  async delete(id: number): Promise<Repayment> {
    return this.prisma.repayment.delete({ where: { id } });
  }

  // Add additional methods as needed

  async sum(args: any): Promise<number> {
    const sumClause = args.sum ?? {}; // Use an empty object if args is null
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getSum = await this.prisma.repayment.aggregate({
      _sum: sumClause,
      where: whereClause,
    });
    return getSum._sum[Object.keys(sumClause)[0]] ?? 0;
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.repayment.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.repayment.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }
}
