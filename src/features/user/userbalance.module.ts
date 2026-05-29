import { Global, Module } from '@nestjs/common';
import { UserService } from './user.service';
import { UserController } from './user.controller';
import { UserbalancehandlerService } from './userbalance.service';

@Global()
@Module({
  providers: [UserbalancehandlerService],
  exports: [UserbalancehandlerService],
})
export class UserBalanceModule {}
