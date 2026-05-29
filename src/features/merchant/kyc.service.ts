import { BadRequestException, Injectable } from '@nestjs/common';
import { EmailService } from '../email/email.service';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { OnboardingHelper } from 'src/helpers/onboarding.helper';
import { kycStepDto } from './dto/kycstep.dto';
import { merchantBusinessInfoDto } from '../onboarding/dto/merchantBusinessInfo.dto';
import { businessInfoDto } from './dto/businessInfo.dto';
import { bankInfoDto } from './dto/bankInfo.dto';
import { businessFilesDto } from './dto/businessFiles.dto';

@Injectable()
export class MerchantKycService {
  constructor(
    private dtoValidator: DtoValidator,
    private merchantRepo: PrismaMerchantRepository,
    private emailService: EmailService,
    private onboardingHelper: OnboardingHelper,
  ) {}
  async verifyKyc(data: any, email: string) {
    const { kycStep } = data;

    try {
      switch (kycStep) {
        case 'tandc':
          return await this.handleTandC(data, email);
          break;

        case 'business_info':
          return await this.handleBusinessInfo(data, email);
          break;

        case 'bank_info':
          return await this.handleBankInfo(data, email);
          break;

        case 'upload_docs':
          return await this.handleBusinessFiles(data, email);
          break;

        case 'card_info':
          return await this.handleSubsription(data, email);
          break;

        default:
          throw new BadRequestException('Unrecognized Kyc Step');
      }
    } catch (error) {
      console.log(error.message);
      throw new BadRequestException(error.message);
    }
  }

  private async handleTandC(data: kycStepDto, email: string) {
    await this.dtoValidator.validateDto(data, kycStepDto);
    await this.onboardingHelper.checkMerchantKycStep(email, data.kycStep);
    data.kycStep = 'business_info';
    const updateMerchant = await this.merchantRepo.updateMerchant(email, data);

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleBusinessInfo(data: businessInfoDto, email: string) {
    await this.onboardingHelper.checkMerchantKycStep(email, data.kycStep);
    data.kycStep = 'bank_info';
    const updateMerchant = await this.merchantRepo.updateMerchant(email, data);

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleBankInfo(data: bankInfoDto, email: string) {
    await this.onboardingHelper.checkMerchantKycStep(email, data.kycStep);
    data.kycStep = 'upload_docs';
    const updateMerchant = await this.merchantRepo.updateMerchant(email, data);

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleBusinessFiles(data: businessFilesDto, email: string) {
    await this.onboardingHelper.checkMerchantKycStep(email, data.kycStep);
    data.kycStep = 'card_info';
    const updateMerchant = await this.merchantRepo.updateMerchant(email, data);

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleSubsription(data: kycStepDto, email: string) {
    await this.onboardingHelper.checkMerchantKycStep(email, data.kycStep);
    data.kycStep = 'completed';
    data.kycStatus = 'pending';
    data.subscriptionStatus = 'active';

    //Create Subctiption Plan (Due and End Date)
    const updateMerchant = await this.merchantRepo.updateMerchant(email, data);

    return {
      message: 'Information Saved Successfully',
    };
  }
}
