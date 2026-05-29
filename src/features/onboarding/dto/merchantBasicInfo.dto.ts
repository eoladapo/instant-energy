import { ApiProperty } from '@nestjs/swagger';
import { merchantRegStep, userRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class merchantBasicInfoDto {
  @ApiProperty()
  @IsNotEmpty()
  directorFirstName: string;

  @ApiProperty()
  @IsNotEmpty()
  directorLastName: string;

  @IsNotEmpty()
  @ApiProperty()
  businessEmail: string;

  @ApiProperty()
  @IsNotEmpty()
  directorPhoneNumber: string;

  @ApiProperty()
  @IsNotEmpty()
  password: string;

  @ApiProperty()
  @IsNotEmpty()
  regStep: merchantRegStep;

  constructor(data: Partial<merchantBasicInfoDto>) {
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
