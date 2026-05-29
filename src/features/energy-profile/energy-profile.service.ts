import {
  BadRequestException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { Appliance, EnergyProfile, Prisma } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { PrismaApplianceRepository } from 'src/prisma-repositories/appliance.repo';
import { PrismaEnergyProfileRepository } from 'src/prisma-repositories/energy-profile.repo';
import { createEnergyProfileDto } from './dto/createEnergyProfile.dto';
import { createApplianceDto } from './dto/createAppliance.dto';
import { InverterCalculator } from 'src/helpers/inverterPowerCalculator.helper';

@Injectable()
export class EnergyProfileService {
  constructor(
    private energyProfileRepo: PrismaEnergyProfileRepository,
    private applianceRepo: PrismaApplianceRepository,
    private recommenderSystemHelper: InverterCalculator,
  ) {}

  async createEnergyProfile(data: createEnergyProfileDto, userId: number) {
    data.user_id = userId;
    const create = await this.energyProfileRepo.create(data);

    return {
      data: create,
      message: 'Energy Profile Fetched',
    };
  }

  async getSingleEnergyProfile(profileId: number) {
    const get_profile = await this.energyProfileRepo.findOne(Number(profileId));

    return {
      data: get_profile,
      message: 'Energy Profile Fetched',
    };
  }

  async getUserEnergyProfile(userId: number) {
    const get_profiles = await this.energyProfileRepo.findMany(userId);

    return {
      data: get_profiles,
      message: 'Energy Profile Created',
    };
  }

  async createOrUpdateAppliance(data: createApplianceDto) {
    const energyProfile = await this.energyProfileRepo.findOne(
      data.energy_profile_id,
    );

    let createAppliance: Appliance;

    const existingAppliance = energyProfile.appliances.find(
      (appliance) => appliance.name === data.name,
    );

    if (existingAppliance) {
      // Update existing appliance
      createAppliance = await this.applianceRepo.update(
        existingAppliance.id,
        data,
      );
    } else {
      // Create new appliance
      createAppliance = await this.applianceRepo.create(data);
    }

    const res = await this.updateEnergyProfile(energyProfile);

    return {
      data: res,
      message: 'Appliance Added Successfully',
    };
  }

  async deleteApplianceAndUpdateProfile(applianceId: number) {
    // Find the appliance to be deleted
    const applianceToDelete = await this.applianceRepo.findOne(applianceId);

    // Find the associated energy profile
    const energyProfile = await this.energyProfileRepo.findOne(
      applianceToDelete.energy_profile_id,
    );

    // Delete the appliance
    await this.applianceRepo.delete(applianceId);

    // Update energy profile fields
    const data = await this.updateEnergyProfile(energyProfile);

    return {
      data,
      message: 'Appliance Deleted Successfully',
    };
  }

  async getApplianceList() {
    try {
      const path = require('path');

      const fs = require('fs');

      const filePath = path.join(
        __dirname,
        '../../../../src/common/stubs/appliances.json',
      );
      const fileContents = fs.readFileSync(filePath, 'utf-8');
      const appliances = JSON.parse(fileContents);

      return {
        data: appliances,
        message: 'Fetched Successfully',
      };
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }

  private async updateEnergyProfile(
    energyProfile: EnergyProfile,
  ): Promise<EnergyProfile> {
    // Fetch the latest state of the energy profile
    const updatedEnergyProfile = await this.energyProfileRepo.findOne(
      energyProfile.id,
    );

    const totalAppliance = updatedEnergyProfile.total_appliance + 1;
    const totalAddedWatts = updatedEnergyProfile.appliances.reduce(
      (sum, appliance) => sum + appliance.power_rating,
      0,
    );
    const averageDailyHours =
      updatedEnergyProfile.appliances.reduce(
        (sum, appliance) => sum + appliance.usage_hours,
        0,
      ) / totalAppliance;
    const averagePeakPowers = updatedEnergyProfile.appliances.map(
      (appliance) => appliance.averagePeakPower,
    );
    const recommendedSystemPower =
      this.recommenderSystemHelper.calculateInverterPowerRating(
        totalAddedWatts,
        averagePeakPowers,
      );

    console.log(averageDailyHours);

    const updateProfile = {
      total_appliance: totalAppliance,
      total_added_watts: totalAddedWatts,
      average_daily_hours: averageDailyHours,
      recommended_system_power: recommendedSystemPower,
    };

    // Update the energy profile
    return await this.energyProfileRepo.update(
      updatedEnergyProfile.id,
      updateProfile,
    );
  }
}
