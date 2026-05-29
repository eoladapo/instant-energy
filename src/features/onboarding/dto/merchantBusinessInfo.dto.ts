import { ApiProperty } from '@nestjs/swagger';
import { merchantRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class merchantBusinessInfoDto {
  @IsNotEmpty()
  @ApiProperty()
  businessEmail: string;

  @ApiProperty()
  @IsNotEmpty()
  businessName: string;

  @ApiProperty()
  @IsNotEmpty()
  city: string;

  @IsNotEmpty()
  @ApiProperty()
  state: string;

  @ApiProperty()
  @IsNotEmpty()
  address: string;

  @ApiProperty()
  @IsNotEmpty()
  merchantLogo: string;

  @ApiProperty()
  @IsNotEmpty()
  regStep: merchantRegStep;

  constructor(data: Partial<merchantBusinessInfoDto>) {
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
