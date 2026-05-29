import { BadRequestException, Injectable } from '@nestjs/common';
import { Appliance } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { ApplianceInterface } from 'src/repository-interfaces/appliance.interface';

@Injectable()
export class PrismaApplianceRepository implements ApplianceInterface {
  constructor(private readonly prisma: PrismaService) {}

  async create(data: any): Promise<Appliance> {
    const appliance = await this.prisma.appliance.create({
      data: {
        ...data,
      },
    });

    return appliance;
  }

  async update(id: number, data: any): Promise<Appliance> {
    const appliance = await this.prisma.appliance.update({
      where: {
        id,
      },
      data: {
        ...data,
      },
    });

    return appliance;
  }

  async findOne(id: number): Promise<Appliance> {
    const findAppliance = await this.prisma.appliance.findFirst({
      where: {
        id,
      },
    });

    await this.throwExceptionIfApplianceNotFound(findAppliance);

    return findAppliance;
  }

  async delete(id: number) {
    const deleteAppliance = await this.prisma.appliance.delete({
      where: {
        id,
      },
    });
  }

  async throwExceptionIfApplianceNotFound(
    appliance: Appliance | null,
  ): Promise<void> {
    if (!appliance) {
      throw new BadRequestException('Appliance Does Not Exist');
    }
  }
}
