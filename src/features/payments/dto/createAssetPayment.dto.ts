import { ApiProperty } from '@nestjs/swagger';
import { validateSync } from 'class-validator';

export class createAssetPaymentDto {
  @ApiProperty()
  asset_request_id: string;

  @ApiProperty()
  total_amount: number;

  @ApiProperty()
  amount_paid: number;

  constructor(data: Partial<createAssetPaymentDto>) {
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
