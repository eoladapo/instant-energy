import { Injectable } from '@nestjs/common';
import { Prisma, Payment, PaymentCategory } from '@prisma/client'; // Import Prisma types
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class PrismaPaymentRepository {
  constructor(private readonly prisma: PrismaService) {}

  async create(paymentData: Prisma.PaymentCreateInput): Promise<Payment> {
    return await this.prisma.payment.create({ data: paymentData });
  }

  async getPaymentForMerchant(merchantId: number): Promise<Payment[]> {
    return await this.prisma.payment.findMany({
      where: { merchant_id: merchantId },
    });
  }

  async getPaymentForUser(userId: number): Promise<Payment[]> {
    return await this.prisma.payment.findMany({ where: { user_id: userId } });
  }

  async getSinglePayment(paymentId: number): Promise<Payment> {
    return await this.prisma.payment.findFirst({
      where: {
        id: paymentId,
      },
    });
  }

  async updatePayment(
    id: number,
    data: Prisma.PaymentUpdateInput,
  ): Promise<Payment | null> {
    return await this.prisma.payment.update({ where: { id }, data });
  }

  // async getAllPaymentByCategory(category: PaymentCategory) {}

  async createPaymentForUser(
    data: Prisma.PaymentCreateInput,
    userId: number,
  ): Promise<Payment> {
    return await this.prisma.payment.create({
      data: {
        ...data,
        user: { connect: { id: userId } },
      },
    });
  }

  async createPaymentForAssetRequest(
    paymentData: Prisma.PaymentCreateInput,
    assetRequestId: number,
    user_id: number,
  ): Promise<Payment> {
    return await this.prisma.payment.create({
      data: {
        ...paymentData,
        asset_request: { connect: { id: assetRequestId } },
        user: { connect: { id: user_id } },
      },
    });
  }

  async createPaymentForMerchant(
    data: Prisma.PaymentCreateInput,
    merchantId: number,
  ): Promise<Payment> {
    return await this.prisma.payment.create({
      data: {
        ...data,
        merchant: { connect: { id: merchantId } },
      },
    });
  }

  async sum(args: any): Promise<number> {
    const sumClause = args.sum ?? {}; // Use an empty object if args is null
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getSum = await this.prisma.payment.aggregate({
      _sum: sumClause,
      where: whereClause,
    });
    return getSum._sum[Object.keys(sumClause)[0]] ?? 0;
  }

  async count(args: { where: Prisma.PaymentWhereInput }): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.payment.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.payment.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }
}
