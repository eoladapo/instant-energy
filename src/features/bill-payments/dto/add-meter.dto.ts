import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class addMeterDto {
  @ApiProperty()
  @IsNotEmpty()
  biller_id: string;

  @ApiProperty()
  @IsNotEmpty()
  meter_number: string;

  @ApiProperty()
  @IsNotEmpty()
  service_code: string;

  @ApiProperty()
  @IsNotEmpty()
  type: string;

  @ApiProperty()
  @IsNotEmpty()
  distributor: string;

  @ApiProperty()
  @IsNotEmpty()
  nickname: string;

  @ApiProperty()
  @IsNotEmpty()
  address: string;

  @ApiProperty()
  @IsNotEmpty()
  name: string;

  constructor(data: Partial<addMeterDto>) {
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
