import { BadRequestException, Injectable } from '@nestjs/common';
import { Code, codeType } from '@prisma/client';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { EmailService } from '../email/email.service';
import { differenceInMinutes } from 'date-fns';
import { verifyCodeUserDto } from './dto/verifyCodeUser.dto';
import { resendUserCodeDto } from './dto/resendUser.dto';
import { OtpHelper } from 'src/helpers/otp.helper';

@Injectable()
export class UserOtpService {
  constructor(
    private codeRepo: PrismaOtpRepository,
    private userRepo: PrismaUserRepository,
    private emailService: EmailService,
    private otpHelper: OtpHelper,
  ) {}

  async verifyUserCode(headers: any, data: verifyCodeUserDto) {
    const { type, loginId, code } = data;
    const findUser = await this.userRepo.findUserByAny(loginId);
    const findCode = await this.checkIfUserCodeExists(findUser.id, type);

    await this.otpHelper.checkIfCodeIsUsed(findCode);
    await this.otpHelper.checkValidity(findCode);

    switch (type) {
      case 'email':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.userRepo.updateUser(findUser.id, {
          isEmailVerified: true,
          regStep: 'security_pin',
        });
        await this.codeRepo.approveCode(findCode.id);
        await this.emailService.sendEmailVerifiedSuccess(
          findUser.email,
          findUser.firstname,
        );
        break;
      case 'password':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.codeRepo.approveCode(findCode.id);
        break;

      case 'pin':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.codeRepo.approveCode(findCode.id);
        break;
      default:
        throw new BadRequestException('Invalid verification type');
    }
  }

  async resendUserCode(data: resendUserCodeDto): Promise<void> {
    const { type, loginId } = data;
    const findUser = await this.userRepo.findUserByAny(loginId);
    const code = await this.codeRepo.createOtpForUserEmail(type, findUser.id);

    switch (type) {
      case 'email':
        await this.emailService.sendEmailConfirmationCode(
          findUser.email,
          findUser.firstname,
          code.code,
        );
        break;
      case 'password':
        await this.emailService.sendPasswordResetCode(
          findUser.email,
          findUser.firstname,
          code.code,
        );
        break;
      case 'pin':
        await this.emailService.sendPinResetCode(
          findUser.email,
          findUser.firstname,
          code.code,
        );
        break;
    }
  }

  //Private Functionss

  private async checkIfUserCodeExists(userId: number, type: codeType) {
    const findCode = await this.codeRepo.findUserOtpWithType(type, userId);

    await this.otpHelper.throwExceptionIfCodeNotFound(findCode);

    return findCode;
  }
}
