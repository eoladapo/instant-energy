import { IsEnum, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export enum CreditCheckStatus {
  APPROVED = 'approved',
  DECLINED = 'declined',
}

export class ToggleCreditCheckStatusDto {
  @ApiProperty({ enum: CreditCheckStatus })
  @IsEnum(CreditCheckStatus)
  @IsNotEmpty()
  status: CreditCheckStatus;

  constructor(data: Partial<ToggleCreditCheckStatusDto>) {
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
