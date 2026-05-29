import { ApiProperty } from '@nestjs/swagger';
import {
  AdditionalInfoStatus,
  CreditCheckStatus,
  PaymentPlan,
} from '@prisma/client';
import { IsNotEmpty, validateSync } from 'class-validator';

export class leasePaymentDto {
  @ApiProperty()
  @IsNotEmpty()
  address: string;

  @ApiProperty()
  @IsNotEmpty()
  request_id: number;

  constructor(data: Partial<leasePaymentDto>) {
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
