import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, IsString, validateSync } from 'class-validator';

export class DashboardDataFetchDto {
  @ApiProperty()
  @IsString()
  @IsNotEmpty()
  start_date: string;

  @ApiProperty()
  @IsString()
  @IsNotEmpty()
  end_date: string;

  constructor(data: Partial<DashboardDataFetchDto>) {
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
