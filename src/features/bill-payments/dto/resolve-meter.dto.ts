import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, validateSync } from 'class-validator';

export class resolveMeterDto {
  @ApiProperty()
  @IsNotEmpty()
  biller_id: string;

  @ApiProperty()
  @IsNotEmpty()
  meter_number: string;

  @ApiProperty()
  @IsNotEmpty()
  service_code: string;

  constructor(data: Partial<resolveMeterDto>) {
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
