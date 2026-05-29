import { Module } from '@nestjs/common';
import { AssetRequestService } from './asset-request.service';
import { AssetRequestController } from './asset-request.controller';
import { PaystackModule } from 'src/third-party/paystack/paystack.module';
import { AssetRequestTableService } from './asset-request-table.service';

@Module({
  imports: [PaystackModule],
  controllers: [AssetRequestController],
  providers: [AssetRequestService, AssetRequestTableService],
})
export class AssetRequestModule {}
