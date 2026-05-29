import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class editCustomerDetailsDto {
  @ApiProperty()
  firstname: string;

  @ApiProperty()
  lastname: string;

  @ApiProperty()
  phone: string;

  constructor(data: Partial<editCustomerDetailsDto>) {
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
