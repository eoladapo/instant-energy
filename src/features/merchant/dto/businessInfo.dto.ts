import { ApiProperty } from '@nestjs/swagger';
import { kycStep, merchantRegStep, userRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class businessInfoDto {
  @ApiProperty()
  @IsNotEmpty()
  kycStep: kycStep;

  @ApiProperty()
  @IsNotEmpty()
  businessRegNo: string;

  @ApiProperty()
  @IsNotEmpty()
  date_of_incorporation: string;

  @ApiProperty()
  @IsNotEmpty()
  directorFullName: string;

  @ApiProperty()
  @IsNotEmpty()
  directorIdFile: string;

  constructor(data: Partial<businessInfoDto>) {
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
