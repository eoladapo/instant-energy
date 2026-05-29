import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Put,
  Query,
  UseGuards,
} from '@nestjs/common';
import { AdminService } from './admin.service';
import { AdminGuard } from 'src/common/guards';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { dataFetchDto } from './dto/dataFetch.dto';
import { AdminTableService } from './adminTable.service';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { GetCurrentUser } from 'src/common/decorators';
import { AdminRoleService } from './adminrole.service';
import { createRoleDto } from './dto/createRole.dto';
import { updateRoleDto } from './dto/updateRole.dto';
import { adminResetCodeDto } from './dto/resetPasswordCode.dto';
import { adminResetPasswordDto } from './dto/resetPassword.dto';
import { createAdminDto } from './dto/createAdmin.dto';
import { updateAdminDto } from './dto/updateAdmin.dto';
import { DashboardDataFetchDto } from './dto/fetchDashData.dto';

@ApiTags('Admin')
@Controller({
  path: 'admin',
  version: '1',
})
export class AdminController {
  constructor(
    private readonly adminService: AdminService,
    private readonly adminTableService: AdminTableService,
    private readonly adminRoleService: AdminRoleService,
    private readonly dtoValidator: DtoValidator,
  ) {}

  @Post('create')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new admin' })
  @ApiBody({
    type: createAdminDto,
    description: 'Create admin',
  })
  async createStaff(
    @Body() data: any,
    @GetCurrentUser('email') adminEmail: string,
  ) {
    await this.dtoValidator.validateDto(data, createAdminDto);

    return this.adminService.createStaff(data, adminEmail);
  }

  @Put('update/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Update Admin' })
  @ApiBody({
    type: updateAdminDto,
    description: 'Update admin',
  })
  async updateStaff(@Body() data: any, @Param('id') id: number) {
    await this.dtoValidator.validateDto(data, updateAdminDto);

    return this.adminService.updateStaff(Number(id), data);
  }

  @Get('get-all')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get All Registered Staff' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL USERS',
  })
  async getAllStaffs(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.adminTableService.getAllStaffs(data);
  }

  @Get('get/current')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Current Logged In  Staff' })
  @ApiBody({
    description: 'Current Logged In  Staff',
  })
  async getCurrentAdmin(@GetCurrentUser('sub') adminId: number) {
    return this.adminService.getStaffById(adminId);
  }

  @Get('get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Single Registered Staff ' })
  @ApiBody({
    description: 'GET Staff BY ID',
  })
  async getStaffyId(@Param('id') id: number) {
    return await this.adminService.getStaffById(Number(id));
  }

  @Post('password-reset/code')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Request Password Reset' })
  @ApiBody({
    type: adminResetCodeDto,
    description: 'Send Password Reset Code for Admin',
  })
  async resetCode(@Body() data: any) {
    await this.dtoValidator.validateDto(data, adminResetCodeDto);

    return this.adminService.resetPasswordCode(data);
  }

  @Post('password-reset/change')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Change Password' })
  @ApiBody({
    type: adminResetPasswordDto,
    description: 'RESET PASSWORD',
  })
  async resetPassword(@Body() data: any) {
    await this.dtoValidator.validateDto(data, adminResetPasswordDto);
    return this.adminService.resetPassword(data);
  }

  @Post('create-role')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new role for admin' })
  @ApiBody({ type: createRoleDto })
  async createRole(@Body() data: any) {
    await this.dtoValidator.validateDto(data, createRoleDto);
    return await this.adminRoleService.createRole(data);
  }

  @Post('update-role/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Update a role for admin' })
  @ApiBody({ type: updateRoleDto })
  async updateRole(@Body() data: any, @Param('id') roleId: number) {
    await this.dtoValidator.validateDto(data, updateRoleDto);
    return await this.adminRoleService.updateRole(Number(roleId), data);
  }

  @Get('get-all-roles')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get All roles for admin' })
  async getAllRoles() {
    return await this.adminRoleService.getAllRoles();
  }

  @Put('toggle-status/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Toggle Admin Status' })
  async toggleAdminStatus(@Param('id') id: number) {
    return await this.adminService.toggleAdmin(Number(id));
  }

  @Post('dashboard-data')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Fetch Admin Dashboard Data with Date Range' })
  @ApiBody({ type: DashboardDataFetchDto })
  async getDashboardDataWithDateRange(@Body() data: DashboardDataFetchDto) {
    return await this.adminService.dashboardData(data);
  }
}
