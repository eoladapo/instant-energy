import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  UseGuards,
} from '@nestjs/common';
import { EnergyProfileService } from './energy-profile.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { createEnergyProfileDto } from './dto/createEnergyProfile.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { GetCurrentUser } from 'src/common/decorators';
import { UserGuard } from 'src/common/guards';
import { createApplianceDto } from './dto/createAppliance.dto';

@ApiTags('Energy Profile')
@Controller({
  path: 'energy-profile',
  version: '1',
})
export class EnergyProfileController {
  constructor(
    private readonly energyProfileService: EnergyProfileService,
    private dtoValidator: DtoValidator,
  ) {}

  @Post('create')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Create a Energy profile' })
  @ApiBody({ type: createEnergyProfileDto })
  @UseGuards(UserGuard)
  async createEnergyProfile(
    @Body() data: any,
    @GetCurrentUser('sub') userId: number,
  ) {
    await this.dtoValidator.validateDto(data, createEnergyProfileDto);

    return await this.energyProfileService.createEnergyProfile(data, userId);
  }

  @Get('user/get')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get User Energy profile' })
  async getUserEnergyProfile(@GetCurrentUser('sub') userId: number) {
    return await this.energyProfileService.getUserEnergyProfile(userId);
  }

  @Get('user/get/:id')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get User Energy profile' })
  async getSingleEnergyProfile(@Param('id') profileId: number) {
    return await this.energyProfileService.getSingleEnergyProfile(profileId);
  }

  @Get('get/appliances')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get All Appliances' })
  async getAppliances(@GetCurrentUser('sub') userId: number) {
    return await this.energyProfileService.getApplianceList();
  }

  @Post('appliance/create-or-update')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Add Appliance to Energy profile' })
  @ApiBody({ type: createApplianceDto })
  @UseGuards(UserGuard)
  async addAppliance(@Body() data: any, @GetCurrentUser('sub') userId: number) {
    await this.dtoValidator.validateDto(data, createApplianceDto);

    return await this.energyProfileService.createOrUpdateAppliance(data);
  }

  @Delete('appliance/:applianceId')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Delete Appliance From Energy profile' })
  @UseGuards(UserGuard)
  async deleteApplianceAndUpdateProfile(
    @Param('applianceId') applianceId: number,
  ) {
    return this.energyProfileService.deleteApplianceAndUpdateProfile(
      Number(applianceId),
    );
  }
}
