import { Module } from '@nestjs/common';
import { MerchantService } from './merchant.service';
import { MerchantController } from './merchant.controller';
import { MerchantKycService } from './kyc.service';
import { MerchantTableService } from './merchant-table.service';
import { MerchantNotificationService } from '../notifications/merchant-notification.service';

@Module({
  controllers: [MerchantController],
  providers: [MerchantService, MerchantKycService, MerchantTableService],
})
export class MerchantModule {}
