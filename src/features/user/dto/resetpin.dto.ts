import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, validateSync } from 'class-validator';

export class PinDto {
  @ApiProperty()
  @IsNotEmpty()
  pin: number;

  @ApiProperty()
  @IsNotEmpty()
  email: number;

  constructor(data: Partial<PinDto>) {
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
