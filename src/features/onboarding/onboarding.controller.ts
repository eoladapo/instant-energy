import {
  Body,
  Controller,
  Headers,
  HttpCode,
  HttpStatus,
  Post,
} from '@nestjs/common';
import { UserOnboardingService } from './user-onboarding.service';
import { MerchantOnboardingService } from './merchant-onboarding.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { loginUserDto } from '../auth/dto/loginUser.dto';
import { userBasicInfoDto } from './dto/userBasicInfoDto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { merchantBasicInfoDto } from './dto/merchantBasicInfo.dto';
import { regStepDto } from './dto/regStep.dto';

@ApiTags('Onboarding')
@Controller({
  path: 'onboarding',
  version: '1',
})
export class OnboardingController {
  constructor(
    private dtoValidator: DtoValidator,
    private readonly userOnboardingService: UserOnboardingService,
    private readonly merchantOnboardingService: MerchantOnboardingService,
  ) {}

  @Post('user')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Create a user' })
  @ApiBody({ type: userBasicInfoDto })
  async createNewUser(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, regStepDto);

    return await this.userOnboardingService.createNewAccount(data);
  }

  @Post('merchant')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Create a Merchant' })
  @ApiBody({ type: merchantBasicInfoDto })
  async createNewMerchant(@Headers() headers: any, @Body() data: any) {
    await this.dtoValidator.validateDto(data, regStepDto);

    return this.merchantOnboardingService.createNewAccount(data);
  }
}
