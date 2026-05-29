import { BadRequestException, Injectable } from '@nestjs/common';
import { Appliance, EnergyProfile } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { EnergyProfileInterface } from 'src/repository-interfaces/energy-profile.interface';

@Injectable()
export class PrismaEnergyProfileRepository implements EnergyProfileInterface {
  constructor(private prisma: PrismaService) {}

  async create(data: any): Promise<EnergyProfile> {
    return await this.prisma.energyProfile.create({
      data,
    });
  }

  async update(id: number, data: any): Promise<EnergyProfile> {
    const updateEProfile = await this.prisma.energyProfile.update({
      where: { id },
      data,
    });

    return await this.findOne(updateEProfile.id);
  }

  async findOne(
    id: number,
  ): Promise<EnergyProfile & { appliances: Appliance[] }> {
    const profile = await this.prisma.energyProfile.findFirst({
      where: {
        id,
      },
      include: {
        appliances: true,
      },
    });

    await this.throwExceptionIfEnergyProfileNotFound(profile);

    return profile;
  }

  async findMany(userId: number): Promise<EnergyProfile[]> {
    return await this.prisma.energyProfile.findMany({
      where: {
        user_id: userId,
      },
      include: {
        appliances: true,
      },
    });
  }

  async throwExceptionIfEnergyProfileNotFound(
    energyProfile: EnergyProfile | null,
  ): Promise<void> {
    if (!energyProfile) {
      throw new BadRequestException('Energy Profile Does Not Exist');
    }
  }
}
