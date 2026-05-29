import {
  Body,
  Controller,
  Get,
  Headers,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Query,
} from '@nestjs/common';
import { ApiOperation, ApiTags } from '@nestjs/swagger';
import { PaystackService } from './paystack.service';
import { PaystackWebhookService } from './webhook_service/paystack-webhook.service';

@ApiTags('Paystack')
@Controller({
  path: 'paystack',
  version: '1',
})
export class PaystackController {
  constructor(
    private readonly paystackService: PaystackService,
    private readonly paystackWebhookService: PaystackWebhookService,
  ) {}

  @Post('webhook')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Paystack Webhook Service' })
  async webhook(
    @Body() data: any,
    @Headers('x-paystack-signature') signature: string,
  ) {
    return this.paystackWebhookService.processWebhook(data, signature);
  }

  @Get('resolve-account')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Paystack Account Service' })
  async resolveAccount(
    @Query('account_number') account_number: string,
    @Query('bank_code') bank_code: string,
  ) {
    return this.paystackService.resolveAccount(bank_code, account_number);
  }

  @Get('get-banks')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Paystack Account Service' })
  async getBanks() {
    return this.paystackService.getAllBanks();
  }
}
