import { BadRequestException, Injectable } from '@nestjs/common';
import { Merchant, Prisma } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { MerchantInterface } from 'src/repository-interfaces/merchant.interface';

export type SafeMerchant = Omit<Merchant, 'password'>;

@Injectable()
export class PrismaMerchantRepository implements MerchantInterface {
  constructor(private prisma: PrismaService) {}

  async createMerchant(data: any): Promise<SafeMerchant> {
    const { businessEmail } = data;

    const newMerchant = await this.prisma.merchant.upsert({
      where: { businessEmail },
      update: {
        ...data,
      },
      create: {
        ...data,
      },
    });

    return this.hideSensitiveDetails(newMerchant);
  }

  async newMerchant(data: any): Promise<SafeMerchant> {
    const merchant = await this.prisma.merchant.create({
      data,
    });

    return this.hideSensitiveDetails(merchant);
  }

  async findMerchantByAny(uniqueId: any): Promise<SafeMerchant> {
    // Determine the search criteria based on the type of uniqueId
    const searchCriteria: Prisma.MerchantWhereInput =
      typeof uniqueId === 'number'
        ? { id: uniqueId }
        : {
            OR: [
              { businessEmail: String(uniqueId) },
              { directorPhoneNumber: String(uniqueId) },
              { uuid: String(uniqueId) },
            ],
          };

    // Find the user based on the search criteria
    const foundMerchant = await this.prisma.merchant.findFirst({
      where: searchCriteria,
    });

    // Check if user is not found, throw an exception
    // await this.throwExceptionIfMerchantNotFound(foundMerchant);

    return await this.hideSensitiveDetails(foundMerchant);
  }

  async updateMerchant(
    email: string,
    data: Prisma.MerchantUpdateInput,
  ): Promise<SafeMerchant> {
    let updatedMerchant: Merchant;
    // Start a Prisma transaction
    await this.prisma.$transaction(async (transaction) => {
      // Update the user data within the transaction
      updatedMerchant = await transaction.merchant.update({
        where: { businessEmail: email },
        data,
      });
    });

    // Transaction was successful, and changes are committed
    return await this.hideSensitiveDetails(updatedMerchant);
  }

  async getPassword(uniqueId: any) {
    const merchant = await this.prisma.merchant.findFirst({
      where: {
        businessEmail: uniqueId,
      },
    });

    return merchant.password;
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.merchant.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.merchant.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }

  //Private Functions

  async throwExceptionIfMerchantNotFound(
    merchant: SafeMerchant | Merchant | null,
  ): Promise<void> {
    if (!merchant) {
      throw new BadRequestException('Account Does Not Exist');
    }
  }

  private async hideSensitiveDetails(
    merchant: Merchant,
  ): Promise<SafeMerchant> {
    if (merchant) {
      // Omit sensitive details
      const { password, ...safeMechant } = merchant;
      return safeMechant;
    }
  }
}
