import {
  Body,
  Controller,
  Get,
  Headers,
  HttpCode,
  HttpStatus,
  Param,
  ParseIntPipe,
  Post,
  Query,
  UnauthorizedException,
  UseGuards,
} from '@nestjs/common';
import { AssetLoansService } from './asset-loans.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { AssetLoanTableService } from './asset-loans-table.service';
import { AdminGuard, UserGuard } from 'src/common/guards';
import { dataFetchDto } from './dto/dataFetch.dto';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { UntappedLoansTableService } from './untapped-loans.service';
import { Sign } from 'crypto';
import { UserController } from '../user/user.controller';
import { GetCurrentUser } from 'src/common/decorators';

@ApiTags('Asset Loans')
@Controller({
  path: 'asset-loans',
  version: '1',
})
export class AssetLoansController {
  constructor(
    private readonly assetLoansService: AssetLoansService,
    private readonly assetLoanTableService: AssetLoanTableService,
    private readonly dtoValidator: DtoValidator,
    private readonly untappedLoansTable: UntappedLoansTableService,
  ) {}

  @Get('get-all')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Asset loans' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL ASSET LOANS',
  })
  async getAllAssetLoans(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.assetLoanTableService.getAllAssetLoans(null, data);
  }

  @Get('user/get-all')
  @UseGuards(UserGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Asset loans' })
  async getUserAssetLoans(@GetCurrentUser('sub') userId: number) {
    return this.assetLoansService.getAssetLoans(userId);
  }

  @Get('get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Single AssetLoan ' })
  @ApiBody({
    description: 'GET Asset Loan BY ID',
  })
  async getAssetLoanById(@Param('id') id: number) {
    return await this.assetLoansService.getAssetLoanById(Number(id));
  }

  @Get('untapped/get-all')
  // @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get Untapped Asset loans' })
  @ApiBody({
    type: dataFetchDto,
    description: 'GET ALL ASSET LOANS',
  })
  async getAllUntappedLoans(
    @Query() data: any,
    @Headers('X-AUTH-SIGNATURE') signature: any,
  ) {
    if (
      signature != null &&
      signature == process.env.UNTAPPED_X_AUTH_SIGNATURE
    ) {
      await this.dtoValidator.validateDto(data, dataFetchDto);
      return this.untappedLoansTable.getAllAssetLoans(data);
    }

    throw new UnauthorizedException('Invalid Signature');
  }

  // @Post('total-amount')
  // @HttpCode(HttpStatus.OK)
  // @UseGuards(AdminGuard)
  // @ApiOperation({ summary: 'Get Asset Request Total Amount' })
  // async getAssetRequestTotalAmount(
  //   @Body('assetRequestId') assetRequestId: string,
  // ) {
  //   return this.assetLoansService.getAssetRequestTotalAmount(assetRequestId);
  // }
}
