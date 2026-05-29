import { Injectable } from '@nestjs/common';
import { Prisma, AssetRequest, Payment, AssetLoan } from '@prisma/client'; // Import Prisma types
import { PrismaService } from 'prisma/prisma.service';
import { leaseToOwnDto } from 'src/features/asset-request/dto/leaseToOwn.dto';
import { outrightBuyDto } from 'src/features/asset-request/dto/outrightBuy.dto';

@Injectable()
export class PrismaAssetRequestRepository {
  constructor(private readonly prisma: PrismaService) {}

  async createAssetRequestOutright(
    data: outrightBuyDto,
  ): Promise<AssetRequest> {
    return this.prisma.assetRequest.create({
      data: {
        payment_plan: data.payment_plan,
        installation_address: data.installation_address,
        total_amount: data.total_amount,
        payment_account_number: data.payment_account_number,
        payment_bank: data.payment_bank,
        energyProfile: {
          connect: { id: data.energy_profile_id }, // Connects the energy profile by ID
        },
        user: {
          connect: { id: data.user_id },
        },
        product: {
          connect: { id: data.product_id },
        },
      },
    });
  }

  async createAssetRequestLease(data: leaseToOwnDto): Promise<AssetRequest> {
    return this.prisma.assetRequest.create({
      data: {
        payment_plan: data.payment_plan,
        preferred_upfront: data.preferred_upfront,
        repayment_tenure: data.repayment_tenure,
        total_amount: data.total_amount,
        additional_info_status: data.additional_info_status,
        credit_check_status: data.credit_check_status,
        energyProfile: {
          connect: { id: data.energy_profile_id }, // Connects the energy profile by ID
        },
        user: {
          connect: { id: data.user_id },
        },
        product: {
          connect: { id: data.product_id },
        },
      },
    });
  }

  async findAssetRequestById(id: number): Promise<AssetRequest | null> {
    return this.prisma.assetRequest.findUnique({
      where: { id },
      include: {
        user: true,
        asset_loan: true,
        energyProfile: {
          include: {
            appliances: true,
          },
        },
        payments: true,
        product: { include: { merchant: true } },
      },
    });
  }

  async findAssetRequestByUUID(uuid: string): Promise<AssetRequest | null> {
    return this.prisma.assetRequest.findUnique({
      where: { uuid },
      include: {
        user: true,
        asset_loan: true,
        energyProfile: {
          include: {
            appliances: true,
          },
        },
        payments: true,
        product: { include: { merchant: true } },
      },
    });
  }

  async getAssetRequestById(id: number): Promise<AssetRequest | null> {
    return this.prisma.assetRequest.findUnique({
      where: { id },
      include: {
        energyProfile: true,
        product: true,
      },
    });
  }

  async getRequestById(id: number): Promise<AssetRequest | null> {
    return this.prisma.assetRequest.findUnique({
      where: { id },
      include: {
        energyProfile: {
          include: {
            appliances: true,
          },
        },
        product: true,
        user: true,
      },
    });
  }

  async findAssetRequestByUserId(
    user_id: number,
  ): Promise<AssetRequest[] | []> {
    return this.prisma.assetRequest.findMany({
      where: { user_id },
      include: {
        energyProfile: true,
        product: true,
      },
    });
  }

  async findAssetRequestByAccountNumber(
    payment_account_number: string,
  ): Promise<
    (AssetRequest & { asset_loan: AssetLoan; payments: Payment[] }) | null
  > {
    return this.prisma.assetRequest.findFirst({
      where: {
        payment_account_number,
      },
      include: {
        asset_loan: true,
        payments: true,
      },
    });
  }

  async updateAssetRequest(
    id: number,
    data: Prisma.AssetRequestUpdateInput,
  ): Promise<AssetRequest> {
    return this.prisma.assetRequest.update({ where: { id }, data });
  }

  async connectAssetLoan(
    id: number,
    assetLoanId: number,
  ): Promise<AssetRequest> {
    return this.prisma.assetRequest.update({
      where: { id },
      data: {
        asset_loan: { connect: { id: assetLoanId } },
      },
    });
  }

  async connectPayment(id: number, paymentId: number): Promise<AssetRequest> {
    return this.prisma.assetRequest.update({
      where: { id },
      data: {
        payments: {
          connect: { id: paymentId },
        },
      },
    });
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.assetRequest.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.assetRequest.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }

  async getAssetRequestTotalAmount(assetRequestUuid: string) {
    const assetRequest = await this.prisma.assetRequest.findUnique({
      where: { uuid: assetRequestUuid },
      include: { asset_loan: true },
    });

    return { totalAmount: assetRequest.asset_loan.total_amount };
  }
}
