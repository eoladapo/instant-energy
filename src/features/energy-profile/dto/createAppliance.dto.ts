import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class createApplianceDto {
  @ApiProperty()
  @IsNotEmpty()
  name: string;

  @ApiProperty()
  @IsNotEmpty()
  shortname: string;

  @ApiProperty()
  @IsNotEmpty()
  quantity: number;

  @ApiProperty()
  @IsNotEmpty()
  usage_hours: number;

  @ApiProperty()
  @IsNotEmpty()
  power_rating: number;

  @ApiProperty()
  @IsNotEmpty()
  averagePeakPower: number;

  @ApiProperty()
  @IsNotEmpty()
  energy_profile_id: number;

  constructor(data: Partial<createApplianceDto>) {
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
