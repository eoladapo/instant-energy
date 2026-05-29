import { ApiProperty } from '@nestjs/swagger';
import { IsBoolean, IsNotEmpty, IsNumber, validateSync } from 'class-validator';

export class toggleUserDto {
  @IsNotEmpty()
  @ApiProperty()
  @IsNumber()
  userId: number;

  @IsNotEmpty()
  @ApiProperty()
  @IsBoolean()
  status: boolean;

  constructor(data: Partial<toggleUserDto>) {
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
