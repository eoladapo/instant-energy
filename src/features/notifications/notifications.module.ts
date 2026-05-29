import { Global, Module } from '@nestjs/common';
import { MerchantNotificationService } from './merchant-notification.service';
import { UserNotificationService } from './user-notification.service';
import { AdminPushNotification } from './adminNotification.service';
import { PusherService } from 'src/third-party/pusher/pusher.service';

@Global()
@Module({
  imports: [],
  providers: [
    MerchantNotificationService,
    UserNotificationService,
    AdminPushNotification,
    PusherService,
  ],
  exports: [
    MerchantNotificationService,
    UserNotificationService,
    AdminPushNotification,
  ],
})
export class NotificationsModule {}
