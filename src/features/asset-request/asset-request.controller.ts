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
import { AssetRequestService } from './asset-request.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { outrightBuyDto } from './dto/outrightBuy.dto';
import { AdminGuard, MerchantGuard, UserGuard } from 'src/common/guards';
import { GetCurrentUser } from 'src/common/decorators';
import { leasePaymentDto } from './dto/lease-payment.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { dataFetchDto } from './dto/dataFetch.dto';
import { AssetRequestTableService } from './asset-request-table.service';
import { ToggleCreditCheckStatusDto } from './dto/toggleStatus.dto';

@ApiTags('Asset Request')
@Controller({
  path: 'asset-request',
  version: '1',
})
export class AssetRequestController {
  constructor(
    private readonly assetRequestService: AssetRequestService,
    private readonly assetRequestTableService: AssetRequestTableService,
    private dtoValidator: DtoValidator,
  ) {}

  @Post('create')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Create Asset Request' })
  @ApiBody({ type: outrightBuyDto })
  @UseGuards(UserGuard)
  async createAssetRequest(
    @Body() data: any,
    @GetCurrentUser('sub') userId: number,
  ) {
    const create = await this.assetRequestService.createAssetRequest(
      data,
      userId,
    );

    return {
      message: 'Request Created Successfully',
      data: create,
    };
  }

  @Patch(':id/status')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Approve Credit Check' })
  @ApiBody({ type: ToggleCreditCheckStatusDto })
  async toggleCreditCheckStatus(@Param('id') id: number, @Body() data: any) {
    await this.dtoValidator.validateDto(data, ToggleCreditCheckStatusDto);

    const status = data.status;

    return await this.assetRequestService.toggleCreditCheckStatus(
      Number(id),
      status.toUpperCase(),
    );
  }

  @Get('user/get-list')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get User Request List' })
  async getUserRequests(@GetCurrentUser('sub') userId: number) {
    const list = await this.assetRequestService.getUserRequestList(userId);

    return {
      message: 'List Fetched Successfully',
      data: list,
    };
  }

  @Get('user/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get Single Request' })
  async getUserRequest(@Param('id') request_id: number) {
    const getSingle = await this.assetRequestService.getSingleRequest(
      Number(request_id),
    );

    return {
      message: 'Request Fetched Successfully',
      data: getSingle,
    };
  }

  @Get('admin/get-all')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Asset Request' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL ASSET REQUEST',
  })
  async getAllAssetRequest(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.assetRequestTableService.getAllAssetRequests(null, null, data);
  }

  @Get('admin/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Get Single Request' })
  async getRequest(@Param('id') request_id: number) {
    const getSingle = await this.assetRequestService.getSingleRequestForAdmin(
      Number(request_id),
    );

    return {
      message: 'Request Fetched Successfully',
      data: getSingle,
    };
  }

  @Get('merchant/get-all')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Asset Request' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL ASSET REQUEST',
  })
  async getAllMerchantAssetRequest(
    @Query() data: any,
    @GetCurrentUser('sub') merchantId: number,
  ) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.assetRequestTableService.getAllAssetRequests(
      merchantId,
      null,
      data,
    );
  }

  @Get('merchant/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(MerchantGuard)
  @ApiOperation({ summary: 'Get Single Request' })
  async getMerchantRequest(@Param('id') request_id: number) {
    const getSingle = await this.assetRequestService.getSingleRequestForAdmin(
      Number(request_id),
    );

    return {
      message: 'Request Fetched Successfully',
      data: getSingle,
    };
  }

  @Post('user/lease-payment')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Lease Payment Asset Request' })
  @ApiBody({ type: leasePaymentDto })
  @UseGuards(UserGuard)
  async generatePaymentDetails(
    @Body() data: any,
    @GetCurrentUser('sub') userId: number,
  ) {
    await this.dtoValidator.validateDto(data, leasePaymentDto);

    const generate = await this.assetRequestService.leaseToOwnPayment(
      data,
      userId,
    );

    return {
      message: 'Request Updated Successfully',
      data: generate,
    };
  }

  @Get(':assetRequestId/total-amount')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Get Asset Request Total Amount' })
  async getAssetRequestTotalAmount(
    @Param('assetRequestId') assetRequestId: string,
  ) {
    return this.assetRequestService.getAssetRequestTotalAmount(assetRequestId);
  }
}
