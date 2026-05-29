import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaAdminRoleRepository } from 'src/prisma-repositories/adminrole.repo';
import { createRoleDto } from './dto/createRole.dto';

@Injectable()
export class AdminRoleService {
  constructor(private roleRepo: PrismaAdminRoleRepository) {}

  async createRole(data: createRoleDto) {
    const role = await this.roleRepo.createRole(data);
    return {
      message: 'Role created sucessfully',
      data: role,
    };
  }

  async updateRole(id: number, data: any) {
    const role = await this.roleRepo.updateRole(id, data);

    return {
      message: 'Role updated sucessfully',
      data: role,
    };
  }

  async getAllRoles() {
    const role = await this.roleRepo.getAllRoles();
    return {
      message: 'Role fetched sucessfully',
      data: role,
    };
  }
}
