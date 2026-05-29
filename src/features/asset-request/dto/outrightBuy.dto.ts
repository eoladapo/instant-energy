import { ApiProperty } from '@nestjs/swagger';
import { PaymentPlan } from '@prisma/client';
import { IsNotEmpty, validateSync } from 'class-validator';

export class outrightBuyDto {
  @ApiProperty()
  @IsNotEmpty()
  payment_plan: PaymentPlan;

  @ApiProperty()
  @IsNotEmpty()
  energy_profile_id: number;

  @ApiProperty()
  @IsNotEmpty()
  installation_address: string;

  @ApiProperty()
  @IsNotEmpty()
  total_amount: number;

  @ApiProperty()
  @IsNotEmpty()
  product_id: number;

  user_id: number;

  payment_account_number: string;

  payment_bank: string;

  constructor(data: Partial<outrightBuyDto>) {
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
