import { Module } from '@nestjs/common';
import { AuthController } from './auth.controller';
import { UserAuthService } from './userauth.service';
import { MerchantAuthService } from './merchantauth.service';
import { AdminAuthService } from './adminauth.service';
import { AuthHelper } from 'src/helpers/auth.helper';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { JwtModule } from '@nestjs/jwt';
import {
  AdminStrategy,
  MerchantStrategy,
  UserStrategy,
} from 'src/common/strategies';

@Module({
  imports: [JwtModule.register({})],
  controllers: [AuthController],
  providers: [
    UserAuthService,
    MerchantAuthService,
    AdminAuthService,
    AuthHelper,
    DtoValidator,
    UserStrategy,
    MerchantStrategy,
    AdminStrategy,
  ],
})
export class AuthModule {}
