import { BadRequestException, Injectable } from '@nestjs/common';
import { Code } from '@prisma/client';
import { differenceInMinutes } from 'date-fns';

@Injectable()
export class OtpHelper {
  async throwExceptionIfCodeNotFound(code: Code | null): Promise<void> {
    if (!code) {
      throw new BadRequestException('Code Does Not Exist');
    }
  }

  async checkValidity(code: Code) {
    const otpTimeString = code.email_sent_at ?? code.sms_sent_at;
    const otpTime = new Date(otpTimeString);
    const timeNow = new Date();
    const duration = differenceInMinutes(timeNow, otpTime);

    if (duration >= 60) {
      throw new BadRequestException('Code Expired, Request For New');
    }
  }

  async compareOtp(otp: number, inputOtp: number): Promise<void> {
    if (otp != inputOtp) {
      throw new BadRequestException('Incorrect Otp Entered');
    }
  }

  async checkIfCodeIsUsed(code: Code) {
    if (code.is_used == true) {
      throw new BadRequestException('Code has been used');
    }
  }
}
