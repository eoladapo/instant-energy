import { IsEnum, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export enum ProductStatus {
  APPROVED = 'approved',
  DECLINED = 'declined',
  ACTIVE = 'active',
  INACTIVE = 'inactive',
}

export class ToggleProductStatusDto {
  @ApiProperty({ enum: ProductStatus })
  @IsEnum(ProductStatus)
  @IsNotEmpty()
  status: ProductStatus;

  constructor(data: Partial<ToggleProductStatusDto>) {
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
