import { ApiProperty } from '@nestjs/swagger';
import {
  IsNotEmpty,
  IsNumber,
  IsPositive,
  validateSync,
} from 'class-validator';

export class rechargeMeterDto {
  @ApiProperty()
  @IsNotEmpty()
  @IsPositive()
  @IsNumber()
  amount: number;

  @ApiProperty()
  @IsNotEmpty()
  meter_number: string;

  @ApiProperty()
  is_scheduled: boolean;

  @ApiProperty()
  schedule_freq: string;

  @ApiProperty()
  schedule_start: Date;

  @ApiProperty()
  schedule_end: Date;

  @ApiProperty()
  @IsNotEmpty()
  @IsPositive()
  @IsNumber()
  service_charge: number;

  constructor(data: Partial<rechargeMeterDto>) {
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
