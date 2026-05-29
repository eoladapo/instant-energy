import { ApiProperty } from '@nestjs/swagger';
import { IsArray, IsNotEmpty, IsString, validateSync } from 'class-validator';

export class UploadFilesDto {
  @ApiProperty()
  @IsString()
  @IsNotEmpty()
  folder: string;

  // @ApiProperty()
  // @IsArray({ message: 'At least one file is required' })
  // files: Express.Multer.File[];

  constructor(data: Partial<UploadFilesDto>) {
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
