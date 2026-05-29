import { IsArray, IsNotEmpty, validateSync } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class createRoleDto {
  @ApiProperty()
  @IsNotEmpty()
  roleTitle: string;

  constructor(data: Partial<createRoleDto>) {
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
