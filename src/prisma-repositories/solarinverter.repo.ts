import { Prisma, PrismaClient, SolarInverter } from '@prisma/client';
import { Injectable } from '@nestjs/common';
import { CreateSolarInverterDto } from 'src/features/product/dto/createProduct.dto';
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class PrismaSolarInverterRepository {
  constructor(private prisma: PrismaService) {}

  async findAll(): Promise<SolarInverter[]> {
    return this.prisma.solarInverter.findMany();
  }

  async findById(id: number): Promise<SolarInverter | null> {
    return this.prisma.solarInverter.findUnique({
      where: { id },
    });
  }

  async create(
    data: CreateSolarInverterDto,
    merchantId: number,
  ): Promise<SolarInverter> {
    return this.prisma.solarInverter.create({
      data: {
        ...data,
        merchant: { connect: { id: merchantId } }, // Connects the solar inverter to the merchant
      },
    });
  }

  async update(
    id: number,
    data: Partial<SolarInverter>,
  ): Promise<SolarInverter> {
    return this.prisma.solarInverter.update({
      where: { id },
      data,
    });
  }

  async delete(id: number): Promise<SolarInverter> {
    return this.prisma.solarInverter.delete({
      where: { id },
    });
  }

  async findRecommendedByPowerRating(
    recommendedPowerRating: number,
  ): Promise<SolarInverter[]> {
    // Define a tolerance range (e.g., +/- 5%) around the recommended power rating
    const tolerancePercentage = 5; // Adjust this value based on your requirements
    const minPowerRating =
      recommendedPowerRating * (1 - tolerancePercentage / 100);
    const maxPowerRating =
      recommendedPowerRating * (1 + tolerancePercentage / 100);

    // Query the database to find solar inverters within the recommended power rating range
    const recommendedInverters = await this.prisma.solarInverter.findMany({
      where: {
        powerRating: {
          gte: minPowerRating, // Greater than or equal to minPowerRating
          lte: maxPowerRating, // Less than or equal to maxPowerRating
        },
        status: {
          in: ['active', 'approved'], // Filter by status (active or approved)
        },
      },
    });

    return recommendedInverters;
  }

  async count(args: {
    where: Prisma.SolarInverterWhereInput;
  }): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.solarInverter.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    console.log(args.where);
    const findMany = await this.prisma.solarInverter.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }
}
