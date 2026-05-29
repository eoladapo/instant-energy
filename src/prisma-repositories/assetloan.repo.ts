import { Injectable } from '@nestjs/common';
import { Prisma, AssetLoan } from '@prisma/client'; // Import Prisma types
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class PrismaAssetLoanRepository {
  constructor(private readonly prisma: PrismaService) {}

  async create(assetLoanData: Prisma.AssetLoanCreateInput): Promise<AssetLoan> {
    return this.prisma.assetLoan.create({
      data: {
        ...assetLoanData,
      },
    });
  }

  async findAll(): Promise<AssetLoan[]> {
    return this.prisma.assetLoan.findMany();
  }

  async findAllForUser(user_id: number): Promise<AssetLoan[]> {
    return this.prisma.assetLoan.findMany({
      where: {
        user_id,
      },
      include: {
        user: true,
        asset_request: true,
        repayments: true,
      },
    });
  }

  async findById(id: number): Promise<AssetLoan | null> {
    return this.prisma.assetLoan.findUnique({
      where: { id },
      include: {
        user: true,
        asset_request: true,
        repayments: true,
      },
    });
  }

  async update(
    id: number,
    assetLoanData: Prisma.AssetLoanUpdateInput,
  ): Promise<AssetLoan> {
    return this.prisma.assetLoan.update({ where: { id }, data: assetLoanData });
  }

  async delete(id: number): Promise<AssetLoan> {
    return this.prisma.assetLoan.delete({ where: { id } });
  }

  async sum(args: any): Promise<number> {
    const sumClause = args.sum ?? {}; // Use an empty object if args is null
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getSum = await this.prisma.assetLoan.aggregate({
      _sum: sumClause,
      where: whereClause,
    });
    return getSum._sum[Object.keys(sumClause)[0]] ?? 0;
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.assetLoan.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.assetLoan.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }
}
