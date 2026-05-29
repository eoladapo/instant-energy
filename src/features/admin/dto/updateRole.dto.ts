import { IsArray, IsBoolean, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class updateRoleDto {
  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  CustomerManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  StaffManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  AssetRequestManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  PaymentManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  AssetManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  MerchantManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  ProductManagement: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  ExplorePageManagement: boolean;

  constructor(data: Partial<updateRoleDto>) {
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
