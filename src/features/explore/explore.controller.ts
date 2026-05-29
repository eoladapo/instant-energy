import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Put,
  UseGuards,
} from '@nestjs/common';
import { ExploreService } from './explore.service';
import { AdminGuard, UserGuard } from 'src/common/guards';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { createContentDto } from './dto/createContent.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { GetCurrentUser } from 'src/common/decorators';
import { editContentDto } from './dto/editContent.dto';

@ApiTags('Explore Page')
@Controller({
  path: 'explore',
  version: '1',
})
export class ExploreController {
  constructor(
    private readonly exploreService: ExploreService,
    private readonly dtoValidator: DtoValidator,
  ) {}

  @Post('create')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new content' })
  @ApiBody({
    type: createContentDto,
    description: 'Create new content',
  })
  async createContent(
    @Body() data: any,
    @GetCurrentUser('sub') adminId: number,
  ) {
    await this.dtoValidator.validateDto(data, createContentDto);

    return await this.exploreService.createExploreContent(data, adminId);
  }

  @Put('update/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Update content' })
  @ApiBody({
    type: editContentDto,
    description: 'Update content',
  })
  async updateContent(@Body() data: any, @Param('id') id: number) {
    await this.dtoValidator.validateDto(data, editContentDto);

    return await this.exploreService.editContent(Number(id), data);
  }

  @Get('get/all/:type')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get All Content' })
  async getAllContent(@Param('type') type: string) {
    return await this.exploreService.getExploreContent(type);
  }

  @Get('get/all')
  @UseGuards(UserGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get All Content App' })
  async getAllContentApp() {
    return await this.exploreService.getCategorizedContent();
  }

  @Get('get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Single Content' })
  @ApiBody({
    description: 'Get Single Content',
  })
  async getSingleContent(@Param('id') id: number) {
    return await this.exploreService.getSingleContent(Number(id));
  }

  @Delete('delete/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Delete Content' })
  @ApiBody({
    description: 'Delete Content',
  })
  async deleteContent(@Param('id') id: number) {
    return await this.exploreService.deleteContent(Number(id));
  }
}
