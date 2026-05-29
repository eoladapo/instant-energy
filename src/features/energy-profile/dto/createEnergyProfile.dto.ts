import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, Length, validateSync } from 'class-validator';

export class createEnergyProfileDto {
  @ApiProperty()
  @IsNotEmpty()
  profile_name: string;

  @ApiProperty()
  @IsNotEmpty()
  address: string;

  @ApiProperty()
  user_id: number;

  constructor(data: Partial<createEnergyProfileDto>) {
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
