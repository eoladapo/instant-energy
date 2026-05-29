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
import { MerchantService } from './merchant.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { MerchantKycService } from './kyc.service';
import { kycStepDto } from './dto/kycstep.dto';
import { GetCurrentUser } from 'src/common/decorators';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { AdminGuard, MerchantGuard } from 'src/common/guards';
import { dataFetchDto } from './dto/dataFetch.dto';
import { MerchantTableService } from './merchant-table.service';
import { kycActionDto } from './dto/kyc-action.dto';
import { newMerchantDto } from './dto/newMerchant.dto';
import { editMerchantDto } from './dto/editMerchant.dto';
import { ChangeMerchantImageDto } from './dto/updateImage.dto';
import { UpdatePasswordDto } from './dto/updatePassword.dto';
import { merchantActionDto } from './dto/merchant-action.dto';

@ApiTags('Merchant')
@Controller({
  path: 'merchant',
  version: '1',
})
export class MerchantController {
  constructor(
    private readonly merchantService: MerchantService,
    private readonly merchantTableService: MerchantTableService,
    private kycService: MerchantKycService,
    private dtoValidator: DtoValidator,
  ) {}

  @Post('add')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.CREATED)
  @ApiOperation({ summary: 'Create a new merchant' })
  @ApiBody({
    type: newMerchantDto,
    description: 'Create Merchant',
  })
  async createMerchant(@Body() data: any) {
    await this.dtoValidator.validateDto(data, newMerchantDto);

    return this.merchantService.createNewMerchant(data);
  }

  @Post('verify-kyc')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Verify Kyc' })
  @ApiBody({ type: kycStepDto })
  @UseGuards(MerchantGuard)
  async createNewUser(
    @Body() data: any,
    @GetCurrentUser('email') businessEmail: string,
  ) {
    await this.dtoValidator.validateDto(data, kycStepDto);

    return await this.kycService.verifyKyc(data, businessEmail);
  }

  @Get('get-all')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Get all Merchants' })
  async getAllMerchants(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.merchantTableService.getAllMerchants(data);
  }

  @Get('get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get a Single Merchant By Admin' })
  async getSingleMerchantByAdmin(@Param('id') id: number) {
    return this.merchantService.getSingleMerchant(Number(id));
  }

  @Get('get/:id')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get a Single Merchant' })
  async getSingleMerchant(@Param('id') id: number) {
    return await this.merchantService.getSingleMerchant(Number(id));
  }

  @Post('change-logo')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Change Merchant Logo' })
  async changeLogo(
    @Body() data: ChangeMerchantImageDto,
    @GetCurrentUser('sub') id: string,
  ) {
    return await this.merchantService.changeMerchantImage(
      Number(id),
      data.merchantLogo,
    );
  }

  @Post('update-details')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Update Merchant Details' })
  async updateDetails(
    @Body() data: editMerchantDto,
    @GetCurrentUser('sub') id: string,
  ) {
    return await this.merchantService.updateMerchantDetails(Number(id), data);
  }

  @Post('update-password')
  @UseGuards(MerchantGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Update Merchant Password' })
  async updatePassword(
    @Body() data: UpdatePasswordDto,
    @GetCurrentUser('sub') id: string,
  ) {
    return await this.merchantService.updatePassword(Number(id), data);
  }

  @Post('kyc-action')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Approve or Decline a Merchant' })
  @ApiBody({ type: kycActionDto })
  async deactivateMerchant(@Body() data: any) {
    await this.dtoValidator.validateDto(data, kycActionDto);

    return this.merchantService.approveOrDeclineMerchant(data);
  }

  @Post('merchant-action')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Activate or Deactivate a Merchant' })
  @ApiBody({ type: merchantActionDto })
  async merchantAction(@Body() data: any) {
    await this.dtoValidator.validateDto(data, merchantActionDto);

    return this.merchantService.activatOrDeactivateMerchant(data);
  }

  @Get('get/merchant/current')
  @HttpCode(HttpStatus.OK)
  @UseGuards(MerchantGuard)
  @ApiOperation({ summary: 'Current Logged In  Merchant' })
  async getCurrentMerchant(@GetCurrentUser('sub') merchantId: number) {
    return this.merchantService.getSingleMerchant(merchantId);
  }

  @UseGuards(AdminGuard)
  @Post('update-details/:merchantId')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    type: editMerchantDto,
    description: 'Update Merchant',
  })
  async updateAccount(
    @Param('merchantId') merchantId: number,
    @Body() data: any,
  ) {
    await this.dtoValidator.validateDto(data, editMerchantDto);

    return this.merchantService.updateMerchantDetails(merchantId, data);
  }
}
