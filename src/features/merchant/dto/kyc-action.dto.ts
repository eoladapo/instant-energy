import { IsIn, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { kycStatus } from '@prisma/client';

export class kycActionDto {
  @ApiProperty()
  @IsNotEmpty()
  id: number;

  @ApiProperty({ enum: ['verified', 'notverified'] })
  @IsNotEmpty()
  @IsIn(['verified', 'notverified'])
  action: kycStatus;

  constructor(data: Partial<kycActionDto>) {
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
