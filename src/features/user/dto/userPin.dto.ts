import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, validateSync } from 'class-validator';

export class userPinDto {
  @ApiProperty()
  @IsNotEmpty()
  pin: number;

  @ApiProperty()
  @IsNotEmpty()
  userId: number;

  constructor(data: Partial<userPinDto>) {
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
