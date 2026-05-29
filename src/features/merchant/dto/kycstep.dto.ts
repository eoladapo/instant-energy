import { ApiProperty } from '@nestjs/swagger';
import {
  kycStatus,
  kycStep,
  merchantRegStep,
  subscriptionStatus,
  userRegStep,
} from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class kycStepDto {
  @ApiProperty()
  @IsNotEmpty()
  kycStep: kycStep;

  kycStatus: kycStatus;

  subscriptionStatus: subscriptionStatus;

  constructor(data: Partial<kycStepDto>) {
    Object.assign(this, data);
  }

  validate(): string | null {
    const errors = validateSync(this);
    if (errors.length > 0) {
      return Object.values(errors[0].constraints)[0];
    }
    return null;
  }
}
