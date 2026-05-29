import {
  BadRequestException,
  Body,
  Controller,
  Get,
  Headers,
  HttpCode,
  HttpStatus,
  Post,
  Req,
  UseGuards,
} from '@nestjs/common';
import { UserAuthService } from './userauth.service';
import { MerchantAuthService } from './merchantauth.service';
import { AdminAuthService } from './adminauth.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { loginUserDto } from './dto/loginUser.dto';
import { GetCurrentUser } from 'src/common/decorators';
import { AdminGuard, MerchantGuard, UserGuard } from 'src/common/guards';
import { loginAdminDto } from './dto/loginAdmin.dto';
import { loginMerchantDto } from './dto/loginMerchant.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { Request } from 'express';

@ApiTags('Auth')
@Controller({
  path: 'auth',
  version: '1',
})
export class AuthController {
  constructor(
    private dtoValidator: DtoValidator,
    private readonly userAuthService: UserAuthService,
    private readonly merchantAuthService: MerchantAuthService,
    private readonly adminAuthService: AdminAuthService,
  ) {}

  @Post('user/signin')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Login a user' })
  @ApiBody({ type: loginUserDto })
  async signinUser(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, loginUserDto);
    return await this.userAuthService.signinUser(headers, data);
  }

  @UseGuards(UserGuard)
  @Get('user/signout')
  @HttpCode(HttpStatus.OK)
  async signoutUser(
    @GetCurrentUser('sub') userId: number,
    @Req() req: Request,
  ) {
    const accessToken = req.headers.authorization.split(' ')[1];

    return await this.userAuthService.signoutUser(accessToken);
  }

  @Post('admin/signin')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Login Admin' })
  @ApiBody({ type: loginAdminDto })
  async signinAdmin(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, loginAdminDto);
    return await this.adminAuthService.signinAdmin(headers, data);
  }

  @UseGuards(AdminGuard)
  @Get('admin/signout')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Logout Admin' })
  async signoutAdmin(@Req() req: Request) {
    const accessToken = req.headers.authorization.split(' ')[1];

    return await this.adminAuthService.signoutAdmin(accessToken);
  }

  @Post('merchant/signin')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Login Merchant' })
  @ApiBody({ type: loginMerchantDto })
  async signinMerchant(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, loginMerchantDto);
    return await this.merchantAuthService.signinMerchant(headers, data);
  }

  @UseGuards(MerchantGuard)
  @Get('merchant/signout')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Logout Merchant' })
  async signoutMerchant(@Req() req: Request) {
    const accessToken = req.headers.authorization.split(' ')[1];

    return await this.merchantAuthService.signoutMerchant(accessToken);
  }
}
