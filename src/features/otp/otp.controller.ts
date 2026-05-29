import {
  BadRequestException,
  Body,
  Controller,
  Headers,
  HttpCode,
  HttpStatus,
  Post,
} from '@nestjs/common';
import { UserOtpService } from './user-otp.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { verifyCodeDto } from './dto/verifyCode.dto';
import { verifyCodeUserDto } from './dto/verifyCodeUser.dto';
import { MerchantOtpService } from './merchant-otp.service';
import { AdminOtpService } from './admin-otp.service';
import { resendUserCodeDto } from './dto/resendUser.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { resendCodeDto } from './dto/resendCode.dto';
@ApiTags('OTP')
@Controller({
  path: 'otp',
  version: '1',
})
export class OtpController {
  constructor(
    private dtoValidator: DtoValidator,
    private readonly userOtpService: UserOtpService,
    private readonly merchantOtpService: MerchantOtpService,
    private readonly adminOtpService: AdminOtpService,
  ) {}

  @Post('user/verify')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Verify Code For User' })
  @ApiBody({ type: verifyCodeDto })
  async verifyUser(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, verifyCodeUserDto);

    await this.userOtpService.verifyUserCode(headers, data);

    return {
      message: 'OTP Verified Successfully',
    };
  }

  @Post('admin/verify')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Verify Code For User' })
  @ApiBody({ type: verifyCodeDto })
  async verifyAdmin(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, verifyCodeDto);

    await this.adminOtpService.verifyAdminCode(headers, data);

    return {
      message: 'OTP Verified Successfully',
    };
  }

  @Post('user/resend')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Resend Code For User' })
  @ApiBody({ type: resendUserCodeDto })
  async resendUser(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, resendUserCodeDto);

    await this.userOtpService.resendUserCode(data);

    return {
      message: 'OTP Resent Successfully',
    };
  }

  @Post('admin/resend')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Resend Code For Admin' })
  @ApiBody({ type: resendCodeDto })
  async resendAdmin(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, resendCodeDto);

    await this.adminOtpService.resendAdminCode(data);

    return {
      message: 'OTP Resent Successfully',
    };
  }

  @Post('merchant/verify')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Verify Code For Merchant' })
  @ApiBody({ type: verifyCodeDto })
  async verifyMerchant(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, verifyCodeDto);

    await this.merchantOtpService.verifyMerchantCode(headers, data);

    return {
      message: 'OTP Verified Successfully',
    };
  }

  @Post('merchant/resend')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Resend Code For Merchant' })
  @ApiBody({ type: resendCodeDto })
  async resendMerchant(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, resendCodeDto);

    await this.merchantOtpService.resendMerchantCode(data);

    return {
      message: 'OTP Resent Successfully',
    };
  }
}
