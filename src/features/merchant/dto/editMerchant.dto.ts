import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class editMerchantDto {
  @ApiProperty()
  directorFirstName: string;

  @ApiProperty()
  directorLastName: string;

  @ApiProperty()
  directorPhoneNumber: string;

  @ApiProperty()
  businessName: string;

  @ApiProperty()
  businessEmail: string;

  constructor(data: Partial<editMerchantDto>) {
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
