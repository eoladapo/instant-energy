import { ApiProperty } from '@nestjs/swagger';
import {
  IsEmail,
  IsEnum,
  IsNotEmpty,
  Length,
  validateSync,
} from 'class-validator';
import { CodeType } from './codeType.enum';

export class verifyCodeDto {
  @ApiProperty()
  @IsEmail()
  @IsNotEmpty()
  email: string;

  @ApiProperty()
  @IsNotEmpty()
  code: number;

  @ApiProperty({ enum: CodeType, enumName: 'CodeType' })
  @IsNotEmpty()
  @IsEnum(CodeType)
  type: CodeType;

  constructor(data: Partial<verifyCodeDto>) {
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
