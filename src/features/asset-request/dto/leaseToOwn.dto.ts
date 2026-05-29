import { ApiProperty } from '@nestjs/swagger';
import {
  AdditionalInfoStatus,
  CreditCheckStatus,
  PaymentPlan,
} from '@prisma/client';
import { IsNotEmpty, validateSync } from 'class-validator';

export class leaseToOwnDto {
  @ApiProperty()
  @IsNotEmpty()
  payment_plan: PaymentPlan;

  @ApiProperty()
  @IsNotEmpty()
  energy_profile_id: number;

  @ApiProperty()
  @IsNotEmpty()
  total_amount: number;

  @ApiProperty()
  @IsNotEmpty()
  preferred_upfront: number;

  @ApiProperty()
  @IsNotEmpty()
  repayment_tenure: number;

  @ApiProperty()
  @IsNotEmpty()
  product_id: number;

  user_id: number;

  additional_info_status: AdditionalInfoStatus;

  credit_check_status: CreditCheckStatus;

  constructor(data: Partial<leaseToOwnDto>) {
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
