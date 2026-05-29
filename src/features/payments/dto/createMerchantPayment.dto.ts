import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class createMerchantPaymentDto {
  @ApiProperty()
  asset_request_id: number;

  @ApiProperty()
  amount_paid: number;

  @ApiProperty()
  balance_amount: number;

  constructor(data: Partial<createMerchantPaymentDto>) {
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
