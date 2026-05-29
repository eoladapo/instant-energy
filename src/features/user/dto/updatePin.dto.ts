import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, validateSync } from 'class-validator';

export class UpdatePinDto {
  @ApiProperty()
  @IsNotEmpty()
  newpin: number;

  @ApiProperty()
  @IsNotEmpty()
  oldpin: number;

  constructor(data: Partial<UpdatePinDto>) {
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
