import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Post,
  UploadedFile,
  UploadedFiles,
  UseInterceptors,
} from '@nestjs/common';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { AppService } from './app.service';
import { CloudinaryService } from './third-party/cloudinary/cloudinary.service';
import { FileInterceptor, FilesInterceptor } from '@nestjs/platform-express';
import { DtoValidator } from './helpers/dtoValidator.helper';
import { UploadFileDto } from './common/dto/uploadfile.dto';
import { UploadFilesDto } from './common/dto/uploadfiles.dto';
import { CreateContactDto } from './create-contact.dto';

@ApiTags('Entry')
@Controller({
  path: '',
  version: '1',
})
export class AppController {
  constructor(
    private appService: AppService,
    private cloudinaryService: CloudinaryService,
    private dtoValidator: DtoValidator,
  ) {}

  @Get()
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Instant Energy' })
  async ie() {
    return await this.appService.getHello();
  }

  @Post('upload/single')
  @UseInterceptors(FileInterceptor('file'))
  async uploadSingleFile(
    @UploadedFile() file: Express.Multer.File,
    @Body() data: any,
  ) {
    await this.dtoValidator.validateDto(data, UploadFileDto);
    const folderName = data.folder; // Specify the folder where you want to upload the file
    const fileExtension = file.originalname.split('.').pop(); // Get the file extension

    const result = await this.cloudinaryService.uploadFile(
      file.buffer,
      folderName,
      fileExtension,
    );

    return { message: 'File uploaded successfully', data: result.secure_url };
  }

  @Post('upload/multiple')
  @UseInterceptors(FilesInterceptor('files'))
  async uploadMultipleFiles(
    @UploadedFiles() files: Express.Multer.File[],
    @Body() data: any,
  ) {
    await this.dtoValidator.validateDto(data, UploadFilesDto);
    const folderName = data.folder;

    const uploadPromises = files.map(async (file) => {
      const fileExtension = file.originalname.split('.').pop();
      const result = await this.cloudinaryService.uploadFile(
        file.buffer,
        folderName,
        fileExtension,
      );

      // Extract secure URL from the Cloudinary API response
      return result.secure_url;
    });

    const secureUrls = await Promise.all(uploadPromises);

    return { message: 'Files uploaded successfully', data: secureUrls };
  }

  @Get('setup')
  async getSetupData() {
    return await this.appService.getSetup();
  }

  @Post('contact/submit')
  async submitContact(@Body() createContactDto: CreateContactDto) {
    return this.appService.submitContact(createContactDto);
  }
}
