import { Module } from '@nestjs/common';
import { OtpController } from './otp.controller';
import { UserOtpService } from './user-otp.service';
import { MerchantOtpService } from './merchant-otp.service';
import { AdminOtpService } from './admin-otp.service';
import { EmailModule } from '../email/email.module';
import { EmailService } from '../email/email.service';
import { OtpHelper } from 'src/helpers/otp.helper';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';

@Module({
  controllers: [OtpController],
  providers: [
    UserOtpService,
    MerchantOtpService,
    AdminOtpService,
    EmailService,
    OtpHelper,
    DtoValidator,
  ],
})
export class OtpModule {}
