import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Post,
  UseGuards,
} from '@nestjs/common';
import { BillPaymentsService } from './bill-payments.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { UserGuard } from 'src/common/guards';
import { GetCurrentUser } from 'src/common/decorators';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { resolveMeterDto } from './dto/resolve-meter.dto';
import { addMeterDto } from './dto/add-meter.dto';
import { rechargeMeterDto } from './dto/recharge-meter.dto';

@ApiTags('Bill Payments')
@Controller({
  path: 'bill-payments',
  version: '1',
})
export class BillPaymentsController {
  constructor(
    private readonly billPaymentsService: BillPaymentsService,
    private dtoValidator: DtoValidator,
  ) {}

  @Get('get-billers')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get Billers' })
  async getBillers() {
    return await this.billPaymentsService.getBillers();
  }

  @Get('get-meters')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Get Meters' })
  async getUserMeters(@GetCurrentUser('sub') userId: number) {
    return await this.billPaymentsService.getAllUserMeter(userId);
  }

  @Post('resolve-meter')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Resolve Meter' })
  @ApiBody({ type: resolveMeterDto })
  @UseGuards(UserGuard)
  async resolveMeter(@Body() data: any, @GetCurrentUser('sub') userId: number) {
    await this.dtoValidator.validateDto(data, resolveMeterDto);

    return await this.billPaymentsService.resolveMeter(data);
  }

  @Post('add-grid-meter')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Add Grid Meter' })
  @ApiBody({ type: addMeterDto })
  @UseGuards(UserGuard)
  async addNewGridMeter(
    @Body() data: any,
    @GetCurrentUser('sub') userId: number,
  ) {
    await this.dtoValidator.validateDto(data, addMeterDto);

    return await this.billPaymentsService.addMeter(data, userId);
  }

  @Post('recharge-grid-meter')
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Recharge Grid Meter' })
  @ApiBody({ type: rechargeMeterDto })
  @UseGuards(UserGuard)
  async rechargeGridMeter(
    @Body() data: any,
    @GetCurrentUser('sub') userId: number,
  ) {
    await this.dtoValidator.validateDto(data, rechargeMeterDto);

    return await this.billPaymentsService.rechargeMeter(data, userId);
  }
}
