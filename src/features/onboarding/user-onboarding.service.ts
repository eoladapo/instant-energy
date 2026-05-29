import {
  BadRequestException,
  HttpException,
  HttpStatus,
  Injectable,
} from '@nestjs/common';
import { userBasicInfoDto } from './dto/userBasicInfoDto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { userPinDto } from './dto/userPinDto';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { EmailService } from '../email/email.service';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { userRegStep } from '@prisma/client';
import * as bcrypt from 'bcrypt';
import { OnboardingHelper } from 'src/helpers/onboarding.helper';
import { AuthHelper } from 'src/helpers/auth.helper';

@Injectable()
export class UserOnboardingService {
  constructor(
    private dtoValidator: DtoValidator,
    private userRepo: PrismaUserRepository,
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

        case 'security_pin':
          return await this.handleSecurityPinRegistration(data);
          break;

        default:
          throw new BadRequestException('Unrecognized Registration Step');
      }
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }

  private async handleBasicInfoRegistration(data: userBasicInfoDto) {
    await this.dtoValidator.validateDto(data, userBasicInfoDto);

    const findUser = await this.userRepo.findUserByAny(data.phone);

    if (findUser != null) {
      throw new BadRequestException('Phone number already exist');
    }
    await this.onboardingHelper.checkUserStep(data.email, data.regStep);
    data.regStep = 'verify_email';
    const newUser = await this.userRepo.createUserApp(data);

    const newCode = await this.codeRepo.createOtpForUserEmail(
      'email',
      newUser.id,
    );
    await this.emailService.sendEmailConfirmationCode(
      newUser.email,
      newUser.firstname,
      newCode.code,
    );

    return {
      message: 'Information Saved Successfully',
    };
  }

  private async handleSecurityPinRegistration(data: userPinDto) {
    await this.dtoValidator.validateDto(data, userPinDto);
    await this.onboardingHelper.checkUserStep(data.email, data.regStep);
    data.security_pin = await bcrypt.hash(data.security_pin, 10);
    data.regStep = 'completed';
    const user = await this.userRepo.createUserApp(data);
    const token = await this.authHelper.generateUserToken(user.id, user.email);

    return {
      message: 'Onboarding Completed Successfully',
      user,
      access_token: token,
    };
  }
}
