import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaAdminRepository } from 'src/prisma-repositories/admin.repo';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { EmailService } from '../email/email.service';
import { OtpHelper } from 'src/helpers/otp.helper';
import { verifyCodeDto } from './dto/verifyCode.dto';
import { codeType } from '@prisma/client';
import { resendCodeDto } from './dto/resendCode.dto';

@Injectable()
export class AdminOtpService {
  constructor(
    private codeRepo: PrismaOtpRepository,
    private adminRepo: PrismaAdminRepository,
    private emailService: EmailService,
    private otpHelper: OtpHelper,
  ) {}

  async verifyAdminCode(headers: any, data: verifyCodeDto) {
    const { type, email, code } = data;
    const findAdmin = await this.adminRepo.findAdminByAny(email);
    const findCode = await this.checkIfAdminCodeExists(findAdmin.id, type);

    await this.otpHelper.checkIfCodeIsUsed(findCode);
    await this.otpHelper.checkValidity(findCode);

    switch (type) {
      case 'password':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.codeRepo.approveCode(findCode.id);
        break;

      default:
        throw new BadRequestException('Invalid verification type');
    }
  }

  async resendAdminCode(data: resendCodeDto): Promise<void> {
    const { type, email } = data;
    const findAdmin = await this.adminRepo.findAdminByAny(email);
    const code = await this.codeRepo.createOtpForAdminEmail(type, findAdmin.id);

    switch (type) {
      case 'password':
        await this.emailService.sendPasswordResetCode(
          findAdmin.email,
          findAdmin.firstname,
          code.code,
        );
        break;
      default:
        throw new BadRequestException('Invalid Code type');
    }
  }

  //Private Functionss

  private async checkIfAdminCodeExists(adminId: number, type: codeType) {
    const findCode = await this.codeRepo.findAdminOtpWithType(type, adminId);

    await this.otpHelper.throwExceptionIfCodeNotFound(findCode);

    return findCode;
  }
}
