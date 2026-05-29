import { ApiProperty } from '@nestjs/swagger';
import { merchantRegStep, userRegStep } from '@prisma/client';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class regStepDto {
  @ApiProperty()
  @IsNotEmpty()
  regStep: userRegStep | merchantRegStep;

  constructor(data: Partial<regStepDto>) {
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
