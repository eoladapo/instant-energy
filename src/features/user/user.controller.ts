import {
  BadRequestException,
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Query,
  UseGuards,
} from '@nestjs/common';
import { UserService } from './user.service';
import { ApiBody, ApiOperation, ApiTags } from '@nestjs/swagger';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { UserTableService } from './user-table.service';
import { AdminGuard, UserGuard } from 'src/common/guards';
import { dataFetchDto } from './dto/dataFetch.dto';
import { GetCurrentUser } from 'src/common/decorators';
import { createUserDto } from './dto/createUser.dto';
import { PinCodeDto } from './dto/resetPinCode.dto';
import { PinDto } from './dto/resetpin.dto';
import { UpdatePinDto } from './dto/updatePin.dto';
import { updateUserDto } from './dto/updateUserDto';
import { toggleUserDto } from './dto/toggleUser.dto';
import { editCustomerDetailsDto } from './dto/editCustomerDetails.dto';

@ApiTags('Users')
@Controller({
  path: 'user',
  version: '1',
})
export class UserController {
  constructor(
    private readonly userService: UserService,
    private dtoValidator: DtoValidator,
    private userTableService: UserTableService,
  ) {}

  @Post('create')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Create User' })
  @ApiBody({
    type: createUserDto,
    description: 'Create User',
  })
  async createUser(@Body() data: any) {
    const dto = new createUserDto(data);
    const Message = dto.validate();
    if (Message) {
      throw new BadRequestException(Message);
    }

    return this.userService.create(data);
  }

  @Get('get-all')
  @HttpCode(HttpStatus.OK)
  @UseGuards(AdminGuard)
  @ApiOperation({ summary: 'Get all Users' })
  async getAllMerchants(@Query() data: any) {
    await this.dtoValidator.validateDto(data, dataFetchDto);
    return this.userTableService.getAllUsers(data);
  }

  @Get('get/:id')
  @UseGuards(AdminGuard)
  @HttpCode(HttpStatus.OK)
  @ApiOperation({ summary: 'Get a Single User By Admin' })
  async getSingleUserByAdmin(@Param('id') id: number) {
    return this.userService.getUserById(Number(id));
  }

  @Get('get/current')
  @HttpCode(HttpStatus.OK)
  @UseGuards(UserGuard)
  @ApiOperation({ summary: 'Current Logged In  User' })
  async getCurrentUser(@GetCurrentUser('sub') userId: number) {
    return this.userService.getUserById(userId);
  }

  @Get('reset-pin-code')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    description: 'Reset Pin Code',
  })
  async resetPinCode(@Body() data: any) {
    await this.dtoValidator.validateDto(data, PinCodeDto);
    return await this.userService.resetPinCode(data);
  }

  @Post('reset-pin')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    type: PinDto,
    description: 'Reset Pin',
  })
  async resetPin(@Body() data: any) {
    await this.dtoValidator.validateDto(data, PinDto);
    return this.userService.resetPin(data);
  }

  @UseGuards(UserGuard)
  @Post('update-pin')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    type: UpdatePinDto,
    description: 'Update Pin',
  })
  async changePin(@GetCurrentUser('sub') userId: number, @Body() data: any) {
    await this.dtoValidator.validateDto(data, UpdatePinDto);

    return this.userService.updatePin(userId, data);
  }

  @UseGuards(UserGuard)
  @Post('update-details')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    type: editCustomerDetailsDto,
    description: 'Update User',
  })
  async updateAccount(
    @GetCurrentUser('sub') userId: number,
    @Body() data: any,
  ) {
    await this.dtoValidator.validateDto(data, editCustomerDetailsDto);

    return this.userService.updateCustomerDetails(userId, data);
  }

  @UseGuards(AdminGuard)
  @Post('toggle')
  @HttpCode(HttpStatus.OK)
  @ApiBody({
    type: toggleUserDto,
    description: 'Activate or Deativate User',
  })
  async toggleUser(@Body() data: any) {
    await this.dtoValidator.validateDto(data, toggleUserDto);

    return this.userService.toggleUser(data);
  }
}
