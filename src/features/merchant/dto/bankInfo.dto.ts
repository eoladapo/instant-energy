import { ApiProperty } from '@nestjs/swagger';
import { kycStep, merchantRegStep, userRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class bankInfoDto {
  @ApiProperty()
  @IsNotEmpty()
  kycStep: kycStep;

  @ApiProperty()
  @IsNotEmpty()
  country: string;

  @ApiProperty()
  @IsNotEmpty()
  currency: string;

  @ApiProperty()
  @IsNotEmpty()
  businessBankName: string;

  @ApiProperty()
  @IsNotEmpty()
  businessAccountNumber: string;

  @ApiProperty()
  @IsNotEmpty()
  businessAccountName: string;

  constructor(data: Partial<bankInfoDto>) {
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
