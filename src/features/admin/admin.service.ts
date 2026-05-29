import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaAdminRepository } from 'src/prisma-repositories/admin.repo';
import { hash } from 'bcrypt';
import { createAdminDto } from './dto/createAdmin.dto';
import { adminResetCodeDto } from './dto/resetPasswordCode.dto';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { EmailService } from '../email/email.service';
import { adminResetPasswordDto } from './dto/resetPassword.dto';
import { updateAdminDto } from './dto/updateAdmin.dto';
import { ActivityLogService } from '../activity-log/activity-log.service';
import { PrismaService } from 'prisma/prisma.service';
import { DashboardDataFetchDto } from './dto/fetchDashData.dto';

@Injectable()
export class AdminService {
  constructor(
    private adminRepo: PrismaAdminRepository,
    private codeRepo: PrismaOtpRepository,
    private emailService: EmailService,
    private prisma: PrismaService, // private adminNotification: AdminPushNotification
  ) {}

  async dashboardData(data: DashboardDataFetchDto) {
    const { start_date, end_date } = data;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0); // set time to 00:00:00.000
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999); // set time to 23:59:59.999
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

    const active_devices = await this.prisma.solarDevice.count({
      where: {
        updatedAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_customers = await this.prisma.user.count({
      where: {
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_active_asset_requests = await this.prisma.assetRequest.count({
      where: {
        payment_status: 'completed',
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_merchants = await this.prisma.merchant.count({
      where: {
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_transaction_volume = await this.prisma.payment.aggregate({
      _sum: {
        amount_paid: true,
      },
      where: {
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_completed_payment_percent =
      await this.prisma.assetLoan.aggregate({
        _avg: {
          total_amount: true,
        },
        where: {
          status: 'completed',
          createdAt: {
            gte: startDateISOString,
            lte: endDateISOString,
          },
        },
      });

    const total_outstanding_payment_percent =
      await this.prisma.assetLoan.aggregate({
        _avg: {
          remaining_balance: true,
        },
        where: {
          status: 'pending',
          createdAt: {
            gte: startDateISOString,
            lte: endDateISOString,
          },
        },
      });

    const total_payment_percent =
      total_completed_payment_percent._avg.total_amount +
      total_outstanding_payment_percent._avg.remaining_balance;

    const total_completed_payment = await this.prisma.assetLoan.aggregate({
      _sum: {
        total_amount: true,
      },
      where: {
        status: 'completed',
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_outstanding_payment = await this.prisma.assetLoan.aggregate({
      _sum: {
        remaining_balance: true,
      },
      where: {
        status: 'pending',
        createdAt: {
          gte: startDateISOString,
          lte: endDateISOString,
        },
      },
    });

    const total_payment =
      total_completed_payment._sum.total_amount +
      total_outstanding_payment._sum.remaining_balance;

    return {
      active_devices,
      total_customers,
      total_active_asset_requests,
      total_merchants,
      total_transaction_volume: total_transaction_volume._sum.amount_paid,
      total_completed_payment_percent:
        total_completed_payment_percent._avg.total_amount ?? 0,
      total_outstanding_payment_percent:
        total_outstanding_payment_percent._avg.remaining_balance ?? 0,
      total_payment_percent,
      total_completed_payment: total_completed_payment._sum.total_amount ?? 0,
      total_outstanding_payment:
        total_outstanding_payment._sum.remaining_balance ?? 0,
      total_payment,
    };
  }

  async createStaff(data: createAdminDto, adminId: string) {
    const { email, firstname, lastname, phone, roleId } = data;

    const createdBy = await this.adminRepo.findAdminByAny(adminId);

    const findEmail = await this.adminRepo.findAdminByAny(email);

    const findPhone = await this.adminRepo.findAdminByAny(phone);

    if (findEmail) {
      throw new BadRequestException('Email Already Exist');
    }

    if (findPhone) {
      throw new BadRequestException('Phone Already Exist');
    }

    const temp_password = await this.generateTempPassword(10);
    console.log(temp_password);
    const hash_password = await hash(temp_password, 10);
    // Append the hashed password to the data object
    data.password = hash_password;
    const newAdmin = await this.adminRepo.createNewAdmin(data);
    await this.emailService.sendAdminActivationEmail(
      email,
      firstname,
      temp_password,
    );

    ActivityLogService.createActivityLog(
      'admin',
      `A new admin was created by ${createdBy.firstname}`,
    );
    // await this.adminNotification.sendAdminCreatedNotification(email);

    return {
      message: 'Account Created Successfully',
    };
  }

  async getStaffById(id: number) {
    const staff = await this.adminRepo.findAdminByAny(Number(id));

    if (!staff) {
      throw new BadRequestException('Staff Id does not exist');
    }

    return {
      data: staff,
      message: 'Staff Fetched Successfully',
    };
  }

  async updateStaff(id: number, data: updateAdminDto) {
    const staff = await this.adminRepo.findAdminByAny(Number(id));

    if (!staff) {
      throw new BadRequestException('Staff Id does not exist');
    }

    const update_staff = await this.adminRepo.updateAdmin(id, data);

    return {
      data: update_staff,
      message: 'Admin Updated Successfully',
    };
  }

  async resetPasswordCode(data: adminResetCodeDto) {
    const { email } = data;

    const findStaff = await this.adminRepo.findAdminByAny(email);
    const code = await this.codeRepo.createOtpForAdminEmail(
      'password',
      findStaff.id,
    );

    await this.emailService.sendPasswordResetCode(
      email,
      findStaff.firstname,
      code.code,
    );

    return {
      message: 'Code Sent Successfully',
    };
  }

  async resetPassword(data: adminResetPasswordDto) {
    const { email, password } = data;

    const findStaff = await this.adminRepo.findAdminByAny(email);
    const findCode = await this.codeRepo.findAdminOtpWithType(
      'password',
      findStaff.id,
    );
    if (findCode == null)
      throw new BadRequestException(
        'Request Authorization Code to change password',
      );
    if (findCode.is_used == false)
      throw new BadRequestException('Permission Not Authorized');

    const hashedPassword = await hash(password, 10);

    await this.adminRepo.updateAdmin(findStaff.id, {
      password: hashedPassword,
    });

    await this.emailService.sendPasswordResetSuccess(
      email,
      findStaff.firstname,
    );

    return {
      message: 'Password Changed Successfully',
    };
  }

  async toggleAdmin(id: number) {
    const admin = await this.adminRepo.findAdminByAny(id);

    if (!admin) {
      throw new BadRequestException('Admin Id does not exist');
    }

    const updatedAdmin = await this.adminRepo.updateAdmin(id, {
      status: !admin.status,
    });

    return {
      data: updatedAdmin,
      message: `Admin ${
        updatedAdmin.status ? 'activated' : 'deactivated'
      } successfully`,
    };
  }

  private async generateTempPassword(length: number): Promise<string> {
    const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let tempPassword = '';
    for (let i = 0; i < length; i++) {
      const randomIndex = Math.floor(Math.random() * characters.length);
      tempPassword += characters.charAt(randomIndex);
    }
    return tempPassword;
  }
}
