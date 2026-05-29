import { ApiProperty } from '@nestjs/swagger';
import {
  IsEmail,
  IsEnum,
  IsNotEmpty,
  Length,
  validateSync,
} from 'class-validator';
import { CodeType } from './codeType.enum';
import { codeType } from '@prisma/client';

export class resendUserCodeDto {
  @ApiProperty()
  @IsNotEmpty()
  loginId: string;

  @ApiProperty({ enum: CodeType, enumName: 'CodeType' })
  @IsNotEmpty()
  @IsEnum(CodeType)
  type: codeType;

  constructor(data: Partial<resendUserCodeDto>) {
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
