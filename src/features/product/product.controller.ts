import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Patch,
  Post,
  Query,
  UseGuards,
} from '@nestjs/common';
import { ProductService } from './product.service';
import { ApiBody, ApiOperation, ApiQuery, ApiTags } from '@nestjs/swagger';
import { ProductTableService } from './product-table.service';
import { AdminGuard, MerchantGuard, UserGuard } from 'src/common/guards';
import { dataFetchDto } from './dto/dataFetch.dto';
import { GetCurrentUser } from 'src/common/decorators';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { recommendedProductDto } from './dto/recommend.dto';
import { CreateSolarInverterDto } from './dto/createProduct.dto';
import { ChangeProductStatusDto } from './dto/productStatus.dto';
import path from 'path';
import { ToggleProductStatusDto } from './dto/toggleStatus.dto';

@ApiTags('Products')
@Controller({
  path: 'product',
  version: '1',
})
export class ProductController {
  constructor(
    private readonly productService: ProductService,
    private readonly productTableService: ProductTableService,
    private readonly dtoValidator: DtoValidator,
  ) {}

  @Post('create')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Create Solar Asset Product' })
  @ApiBody({ type: CreateSolarInverterDto })
  @UseGuards(MerchantGuard)
  async createAssetProduct(
    @Body() data: any,
    @GetCurrentUser('sub') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, CreateSolarInverterDto);

    const create = await this.productService.createSolarInverter(
      data,
      merchantId,
    );

    return {
      message: 'Procuct Created Successfully',
      data: create,
    };
  }

  @Patch(':id/status')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Approve or Decline Product' })
  @ApiBody({ type: ToggleProductStatusDto })
  async toggleProductStatus(@Param('id') id: number, @Body() data: any) {
    await this.dtoValidator.validateDto(data, ToggleProductStatusDto);

    return await this.productService.toggleProductStatus(
      Number(id),
      data.status,
    );
  }

  @Get('merchant/get-all')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Product For Merchant' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET Products For Merchant',
  })
  async getAllMerchantProducts(
    @Query() data: any,
    @GetCurrentUser('sub') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.productTableService.getAllProducts(merchantId, data);
  }

  @Get('merchant/get-all/:merchantId')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Product For Merchant' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET Products For Merchant',
  })
  async getMerchantProducts(
    @Query() data: any,
    @Param('merchantId') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.productTableService.getAllProducts(Number(merchantId), data);
  }

  @Get('merchant/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(MerchantGuard)
  @ApiOperation({ summary: 'Get Single Product' })
  async getMerchantProduct(@Param('id') product_id: number) {
    return await this.productService.getProductById(Number(product_id));
  }

  @Get('admin/get-all')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get All For Products' })
  @ApiBody({
    type: dataFetchDto,
    description: 'Get All For Products',
  })
  async getAllProducts(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.productTableService.getAllProducts(null, data);
  }

  @Get('get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Get Single Product' })
  async getSingleProduct(@Param('id') product_id: number) {
    return await this.productService.getProductById(Number(product_id));
  }

  @Get('recommend')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get Recommend Products' })
  @ApiQuery({ type: recommendedProductDto })
  async getRecommendedProducts(@Query() data: any) {
    await this.dtoValidator.validateDto(data, recommendedProductDto);

    return await this.productService.getRecommendedSolarInverters(data);
  }

  @Post('change-status')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'change product status' })
  @ApiBody({ type: ChangeProductStatusDto })
  @UseGuards(AdminGuard)
  async changeProductStatus(@Body() data: any) {
    await this.dtoValidator.validateDto(data, ChangeProductStatusDto);

    return await this.productService.changeProductStatus(data);
  }

  // TODO Update product
}
