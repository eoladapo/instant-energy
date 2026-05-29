import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Query,
  UseGuards,
} from '@nestjs/common';
import { PaymentsService } from './payments.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { PaymentTableService } from './payments-table.service';
import { AdminGuard, MerchantGuard, UserGuard } from 'src/common/guards';
import { dataFetchDto } from './dto/dataFetch.dto';
import { GetCurrentUser } from 'src/common/decorators';
import { createMerchantPaymentDto } from './dto/createMerchantPayment.dto';
import { createAssetPaymentDto } from './dto/createAssetPayment.dto';

@ApiTags('Payments')
@Controller({
  path: 'payments',
  version: '1',
})
export class PaymentsController {
  constructor(
    private readonly paymentsService: PaymentsService,
    private readonly dtoValidator: DtoValidator,
    private readonly paymentTableService: PaymentTableService,
  ) {}

  @Get('get-all')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Payments' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL Payments',
  })
  async getAllPayments(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.paymentTableService.getAllPayments(null, null, data);
  }

  @Get('admin/get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Single Payment ' })
  @ApiBody({
    description: 'GET Asset Loan BY ID',
  })
  async getSinglePayment(@Param('id') id: number) {
    return await this.paymentsService.getPaymentById(Number(id));
  }

  @Get('user/get-list')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get User Request List' })
  async getUserRequests(@GetCurrentUser('sub') userId: number) {
    const list = await this.paymentsService.getUserPayments(userId);

    return list;
  }

  @Get('merchant/get-all')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Payments For Merchant' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET Payments For Merchant',
  })
  async getAllMerchantPayments(
    @Query() data: any,
    @GetCurrentUser('sub') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.paymentTableService.getAllPayments(merchantId, null, data);
  }

  @Get('merchant/get-all/:merchantId')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Payments For Merchant' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET Payments For Merchant',
  })
  async getMerchantPayments(
    @Query() data: any,
    @Param('merchantId') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.paymentTableService.getAllPayments(
      Number(merchantId),
      null,
      data,
    );
  }

  @Get('merchant/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(MerchantGuard)
  @ApiOperation({ summary: 'Get Single Request' })
  async getMerchantRequest(@Param('id') request_id: number) {
    return await this.paymentsService.getPaymentById(Number(request_id));
  }

  @Post('add/:merchantId')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new merchant payment' })
  @ApiBody({
    type: createMerchantPaymentDto,
    description: 'Create Merchant Payment',
  })
  async createMerchant(
    @Body() data: any,
    @Param('merchantId') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, createMerchantPaymentDto);

    return this.paymentsService.createPaymentForMerchant(merchantId, data);
  }

  @Post('asset/add')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new asset payment' })
  @ApiBody({
    type: createAssetPaymentDto,
    description: 'Create Asset Payment',
  })
  async createAsset(@Body() data: any) {
    await this.dtoValidator.validateDto(data, createAssetPaymentDto);
    return this.paymentsService.createAssetRequestPayment(data);
  }
}
