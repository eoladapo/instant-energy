import { BadRequestException, Injectable } from '@nestjs/common';
import { ProductStatus, SolarInverter } from '@prisma/client';
import { PrismaSolarInverterRepository } from 'src/prisma-repositories/solarinverter.repo';
import { CreateSolarInverterDto } from './dto/createProduct.dto';
import { recommendedProductDto } from './dto/recommend.dto';
import { PrismaEnergyProfileRepository } from 'src/prisma-repositories/energy-profile.repo';
import { ChangeProductStatusDto } from './dto/productStatus.dto';

@Injectable()
export class ProductService {
  constructor(
    private readonly solarInverterRepository: PrismaSolarInverterRepository,
    private energyProfileRepo: PrismaEnergyProfileRepository,
  ) {}

  async createSolarInverter(data: CreateSolarInverterDto, merchantId: number) {
    return this.solarInverterRepository.create(data, merchantId);
  }

  async getRecommendedSolarInverters(data: recommendedProductDto) {
    // Logic to determine recommended solar inverters based on energy profile and specific requirements
    const energyProfile = await this.energyProfileRepo.findOne(
      Number(data.energy_profile_id),
    );

    const recommendedInverters =
      await this.solarInverterRepository.findRecommendedByPowerRating(
        energyProfile.recommended_system_power,
      );

    return {
      data: recommendedInverters,
    };
  }

  async toggleProductStatus(id: number, status: ProductStatus) {
    const asset_request = await this.solarInverterRepository.findById(id);

    if (!asset_request) {
      throw new BadRequestException('Product does not exist');
    }

    const creditCheck = await this.solarInverterRepository.update(id, {
      status: status,
    });

    return {
      message: 'Status Updated Successfully',
      data: creditCheck,
    };
  }

  async getProductById(id: number) {
    const product = await this.solarInverterRepository.findById(Number(id));

    if (!product) {
      throw new BadRequestException('Product Id does not exist');
    }

    return {
      data: product,
      message: 'Product Fetched Successfully',
    };
  }

  async changeProductStatus(data: ChangeProductStatusDto) {
    const { productId, status } = data;
    //check if user exists
    const product = await this.solarInverterRepository.findById(
      Number(productId),
    );

    if (!product) {
      throw new BadRequestException('Product Id does not exist');
    }

    const updateStatus = await this.solarInverterRepository.update(productId, {
      status,
    });

    // await this.adminPushNotification.sendUserDeactivatedNotification(deactivatedUser.email);
    return {
      message: 'Product Updated Successfully',
      data: updateStatus,
    };
  }
}
