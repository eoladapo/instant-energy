import { Global, Module } from '@nestjs/common';
import { PusherService } from './pusher.service';
import { PusherController } from './pusher.controller';
import { AdminModule } from 'src/features/admin/admin.module';
import { MerchantModule } from 'src/features/merchant/merchant.module';
import { BullModule } from '@nestjs/bull';
import { PusherProcessor } from './pusher.processor';
// import { NotificationsModule } from 'src/features/notifications/notifications.module';

@Global()
@Module({
  imports: [
    BullModule.registerQueue({
      name: 'pusher',
      redis: {
        host: 'localhost',
        port: 6379,
      },
    }),
  ],
  controllers: [PusherController],
  providers: [PusherService, PusherProcessor],
  exports: [PusherService, PusherProcessor],
})
export class PusherModule {}
