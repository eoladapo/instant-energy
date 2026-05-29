import { Global, Module } from '@nestjs/common';
import { OtpHelper } from './otp.helper';
import { DtoValidator } from './dtoValidator.helper';
import { AuthHelper } from './auth.helper';
import { OnboardingHelper } from './onboarding.helper';
import { JwtModule } from '@nestjs/jwt';
import { InverterCalculator } from './inverterPowerCalculator.helper';
import { AxiosHttpClient } from './axioshttpclient.helper';
import { TransactionHelper } from './transaction.helper';

@Global()
@Module({
  imports: [JwtModule.register({})],
  providers: [
    OtpHelper,
    DtoValidator,
    AuthHelper,
    OnboardingHelper,
    {
      provide: InverterCalculator,
      useValue: new InverterCalculator(1.1), // Specify the efficiency factor here
    },
    AxiosHttpClient,
    TransactionHelper,
  ],
  exports: [
    OtpHelper,
    DtoValidator,
    AuthHelper,
    OnboardingHelper,
    InverterCalculator,
    AxiosHttpClient,
    TransactionHelper,
  ],
})
export class HelperModule {}
