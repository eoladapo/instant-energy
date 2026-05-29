import { ApiProperty } from '@nestjs/swagger';
import { kycStep, merchantRegStep, userRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class businessFilesDto {
  @ApiProperty()
  @IsNotEmpty()
  kycStep: kycStep;

  @ApiProperty()
  @IsNotEmpty()
  cacDocumentFile: string;

  @ApiProperty()
  @IsNotEmpty()
  utilityBillFile: string;

  @ApiProperty()
  @IsNotEmpty()
  memartFile: string;

  constructor(data: Partial<businessFilesDto>) {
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
