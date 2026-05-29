import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class newMerchantDto {
  @ApiProperty()
  @IsNotEmpty()
  businessName: string;

  @ApiProperty()
  @IsNotEmpty()
  businessEmail: string;

  @ApiProperty()
  @IsNotEmpty()
  directorPhoneNumber: string;

  @ApiProperty()
  @IsNotEmpty()
  address: string;

  @ApiProperty()
  @IsNotEmpty()
  city: string;

  @ApiProperty()
  @IsNotEmpty()
  state: string;

  @ApiProperty()
  @IsNotEmpty()
  merchantLogo: string;

  password: string;

  constructor(data: Partial<newMerchantDto>) {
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
