import { ApiProperty } from '@nestjs/swagger';
import { IsString, IsNotEmpty, validateSync, IsArray } from 'class-validator';

export class UploadFileDto {
  @ApiProperty()
  @IsString()
  @IsNotEmpty()
  folder: string;

  //   @ApiProperty()
  //   @IsNotEmpty({ message: 'One file is required' })
  //   file: Express.Multer.File;

  constructor(data: Partial<UploadFileDto>) {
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
