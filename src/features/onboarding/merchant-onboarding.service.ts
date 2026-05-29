import {
  BadRequestException,
  HttpException,
  HttpStatus,
  Injectable,
} from '@nestjs/common';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { merchantBasicInfoDto } from './dto/merchantBasicInfo.dto';
import { merchantBusinessInfoDto } from './dto/merchantBusinessInfo.dto';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { EmailService } from '../email/email.service';
import { OnboardingHelper } from 'src/helpers/onboarding.helper';
import { AuthHelper } from 'src/helpers/auth.helper';
import * as bcrypt from 'bcrypt';

@Injectable()
export class MerchantOnboardingService {
  constructor(
    private dtoValidator: DtoValidator,
    private merchantRepo: PrismaMerchantRepository,
    private codeRepo: PrismaOtpRepository,
    private emailService: EmailService,
    private onboardingHelper: OnboardingHelper,
    private authHelper: AuthHelper,
  ) {}

  async createNewAccount(data: any) {
    const { regStep } = data;

    try {
      switch (regStep) {
        case 'basic_info':
          return await this.handleBasicInfoRegistration(data);
          break;

        case 'business_info':
          return await this.handleBusinessInfoRegistration(data);
          break;

        default:
          throw new BadRequestException('Unrecognized Registration Step');
      }
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }

  private async handleBasicInfoRegistration(data: merchantBasicInfoDto) {
    await this.dtoValidator.validateDto(data, merchantBasicInfoDto);
    await this.onboardingHelper.checkMerchantStep(
      data.businessEmail,
      data.regStep,
    );
    data.password = await bcrypt.hash(data.password, 10);
    data.regStep = 'verify_email';
    const newMerchant = await this.merchantRepo.createMerchant(data);

    const newCode = await this.codeRepo.createOtpForMerchantEmail(
      'email',
      newMerchant.id,
    );
    await this.emailService.sendEmailConfirmationCode(
      newMerchant.businessEmail,
      newMerchant.directorFirstName,
      newCode.code,
    );

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleBusinessInfoRegistration(data: merchantBusinessInfoDto) {
    await this.dtoValidator.validateDto(data, merchantBusinessInfoDto);
    await this.onboardingHelper.checkMerchantStep(
      data.businessEmail,
      data.regStep,
    );
    data.regStep = 'completed';
    const merchant = await this.merchantRepo.createMerchant(data);

    const token = await this.authHelper.generateMerchantToken(
      merchant.id,
      merchant.businessEmail,
    );

    return {
      message: 'Onboarding Completed Successfully',
      merchant,
      access_token: token,
    };
  }
}
