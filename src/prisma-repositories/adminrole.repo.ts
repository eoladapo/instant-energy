import { PrismaService } from 'prisma/prisma.service';
import { Injectable } from '@nestjs/common';
import { AdminRole, Prisma } from '@prisma/client';

@Injectable()
export class PrismaAdminRoleRepository {
  constructor(private prisma: PrismaService) {}

  async createRole(data: any): Promise<AdminRole> {
    const role = await this.prisma.adminRole.create({
      data,
    });
    return role;
  }

  async updateRole(id: number, data: Prisma.AdminRoleUpdateInput) {
    const updateRole = await this.prisma.adminRole.update({
      where: {
        id,
      },
      data,
    });

    return updateRole;
  }

  async getAllRoles(): Promise<AdminRole[]> {
    const role = await this.prisma.adminRole.findMany({});
    return role;
  }
}
