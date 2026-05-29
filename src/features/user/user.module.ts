import { Module } from '@nestjs/common';
import { UserService } from './user.service';
import { UserController } from './user.controller';
import { UserTableService } from './user-table.service';
import { UserNotificationService } from '../notifications/user-notification.service';

@Module({
  controllers: [UserController],
  providers: [UserService, UserTableService],
})
export class UserModule {}
