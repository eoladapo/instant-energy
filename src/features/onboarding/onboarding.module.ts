import { Module } from '@nestjs/common';
import { UserOnboardingService } from './user-onboarding.service';
import { OnboardingController } from './onboarding.controller';
import { MerchantOnboardingService } from './merchant-onboarding.service';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { OnboardingHelper } from 'src/helpers/onboarding.helper';
import { AuthHelper } from 'src/helpers/auth.helper';
import { JwtModule } from '@nestjs/jwt';

@Module({
  imports: [JwtModule.register({})],
  controllers: [OnboardingController],
  providers: [
    UserOnboardingService,
    MerchantOnboardingService,
    DtoValidator,
    OnboardingHelper,
    AuthHelper,
  ],
})
export class OnboardingModule {}
