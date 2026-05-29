import { IsIn, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { kycStatus } from '@prisma/client';

export class merchantActionDto {
  @ApiProperty()
  @IsNotEmpty()
  id: number;

  @ApiProperty({ enum: ['activate', 'deactivate'] })
  @IsNotEmpty()
  @IsIn(['activate', 'deactivate'])
  action: string;

  constructor(data: Partial<merchantActionDto>) {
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
