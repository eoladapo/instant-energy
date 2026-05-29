import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { EmailService } from '../email/email.service';
import { OtpHelper } from 'src/helpers/otp.helper';
import { verifyCodeDto } from './dto/verifyCode.dto';
import { resendCodeDto } from './dto/resendCode.dto';
import { codeType } from '@prisma/client';

@Injectable()
export class MerchantOtpService {
  constructor(
    private codeRepo: PrismaOtpRepository,
    private merchantRepo: PrismaMerchantRepository,
    private emailService: EmailService,
    private otpHelper: OtpHelper,
  ) {}

  /**
   * The function `verifyMerchantCode` in TypeScript verifies a merchant's code based on the type of
   * verification requested.
   * @param {any} headers - The `headers` parameter in the `verifyMerchantCode` function likely
   * contains information such as authorization tokens, content type, or other metadata related to the
   * HTTP request being made to the server. These headers are commonly used to provide additional
   * information or authentication for the request.
   * @param {verifyCodeDto} data - The `data` parameter in the `verifyMerchantCode` function contains
   * information about the verification process. It includes the following properties:
   */
  async verifyMerchantCode(headers: any, data: verifyCodeDto) {
    const { type, email, code } = data;
    const findMerchant = await this.merchantRepo.findMerchantByAny(email);
    const findCode = await this.checkIfMerchantCodeExists(
      findMerchant.id,
      type,
    );

    await this.otpHelper.checkIfCodeIsUsed(findCode);
    await this.otpHelper.checkValidity(findCode);

    switch (type) {
      case 'email':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.merchantRepo.updateMerchant(findMerchant.businessEmail, {
          isEmailVerified: true,
          regStep: 'business_info',
        });
        await this.codeRepo.approveCode(findCode.id);
        await this.emailService.sendEmailVerifiedSuccess(
          findMerchant.businessEmail,
          findMerchant.businessName,
        );
        break;
      case 'password':
        await this.otpHelper.compareOtp(findCode.code, code);
        await this.codeRepo.approveCode(findCode.id);
        break;

      default:
        throw new BadRequestException('Invalid verification type');
    }
  }

  /* The `resendMerchantCode` function in the `MerchantOtpService` class is responsible for resending
  verification codes to merchants based on the specified type (email, password, pin). Here's a
  breakdown of what the function does: */
  async resendMerchantCode(data: resendCodeDto): Promise<void> {
    const { type, email } = data;
    const findMerchant = await this.merchantRepo.findMerchantByAny(email);
    const code = await this.codeRepo.createOtpForMerchantEmail(
      type,
      findMerchant.id,
    );

    switch (type) {
      case 'email':
        await this.emailService.sendEmailConfirmationCode(
          findMerchant.businessEmail,
          findMerchant.businessName,
          code.code,
        );
        break;
      case 'password':
        await this.emailService.sendPasswordResetCode(
          findMerchant.businessEmail,
          findMerchant.businessName,
          code.code,
        );
        break;

      default:
        throw new BadRequestException('Invalid Code type');
    }
  }

  //Private Functionss

  private async checkIfMerchantCodeExists(merchantId: number, type: codeType) {
    const findCode = await this.codeRepo.findMerchantOtpWithType(
      type,
      merchantId,
    );

    await this.otpHelper.throwExceptionIfCodeNotFound(findCode);

    return findCode;
  }
}
