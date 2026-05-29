import { ApiProperty } from '@nestjs/swagger';
import {
  IsEmail,
  IsEnum,
  IsNotEmpty,
  Length,
  validateSync,
} from 'class-validator';
import { codeType } from '@prisma/client';

export class recommendedProductDto {
  @ApiProperty()
  @IsNotEmpty()
  energy_profile_id: number;

  constructor(data: Partial<recommendedProductDto>) {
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
