import { ApiProperty } from '@nestjs/swagger';
import {
  IsEmail,
  IsEnum,
  IsNotEmpty,
  Length,
  validateSync,
} from 'class-validator';

export class updateAdminDto {
  @ApiProperty({ required: false })
  lastname?: string;

  @ApiProperty({ required: false })
  firstname?: string;

  @ApiProperty({ required: false })
  email?: string;

  @ApiProperty({ required: false })
  profileImage?: string;

  @ApiProperty({ required: false })
  phone?: string;

  password: string;

  constructor(data: Partial<updateAdminDto>) {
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
