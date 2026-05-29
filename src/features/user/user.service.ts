import { BadRequestException, Injectable } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { createUserDto } from './dto/createUser.dto';
import { PinCodeDto } from './dto/resetPinCode.dto';
import { PrismaOtpRepository } from 'src/prisma-repositories/otp.repo';
import { EmailService } from '../email/email.service';
import * as bcrypt from 'bcrypt';
import { PinDto } from './dto/resetpin.dto';
import { UpdatePinDto } from './dto/updatePin.dto';
import { editCustomerDetailsDto } from './dto/editCustomerDetails.dto';
import { toggleUserDto } from './dto/toggleUser.dto';

@Injectable()
export class UserService {
  constructor(
    private userRepo: PrismaUserRepository,
    private codeRepo: PrismaOtpRepository,
    private emailService: EmailService,
  ) {}

  async create(data: createUserDto) {
    const { email, firstname, lastname, phone } = data;

    await this.checkIfUserExist(email);
    await this.checkIfUserExist(phone);

    const temp_password = await this.generateRandomPassword();
    data.password = temp_password;

    const newUser = await this.userRepo.createUser(data);

    // await this.emailService.sendUserActivationEmail(email, firstname, temp_password);
    // await this.adminPushNotification.sendUserCreatedNotification(email);
    return {
      message: 'Account Created Successfully',
    };
  }

  async updateCustomerDetails(userId: number, data: editCustomerDetailsDto) {
    //check if user exists

    const findUser = await this.userRepo.findUserByAny(userId);
    await this.userRepo.throwExceptionIfUserNotFound(findUser);
    const updatedUser = await this.userRepo.updateUser(findUser.id, data);
    return {
      message: 'Customer Details Updated Successfully',
      data: updatedUser,
    };
  }

  async toggleUser(data: toggleUserDto) {
    const { userId, status } = data;
    //check if user exists
    const findUser = await this.userRepo.findUserByAny(userId);
    await this.userRepo.throwExceptionIfUserNotFound(findUser);
    const toggledUser = await this.userRepo.updateUser(userId, {
      status,
    });

    // await this.adminPushNotification.sendUserDeactivatedNotification(deactivatedUser.email);
    return {
      message: 'User Toggled Successfully',
      data: toggledUser,
    };
  }

  async getUserById(id: number) {
    const user = await this.userRepo.findUserByAny(Number(id));

    if (!user) {
      throw new BadRequestException('User Id does not exist');
    }

    return {
      data: user,
      message: 'User Fetched Successfully',
    };
  }

  async resetPinCode(data: PinCodeDto) {
    const { email } = data;

    const findUser = await this.userRepo.findUserByAny(email);
    await this.userRepo.throwExceptionIfUserNotFound(findUser);
    const code = await this.codeRepo.createOtpForUserEmail('pin', findUser.id);
    await this.emailService.sendPasswordResetCode(
      findUser.email,
      findUser.firstname,
      code.code,
    );

    return {
      message: 'Code sent Successfully',
    };
  }

  async resetPin(data: PinDto) {
    const { pin, email } = data;
    const findUser = await this.userRepo.findUserByAny(email);
    await this.userRepo.throwExceptionIfUserNotFound(findUser);
    const findCode = await this.codeRepo.findUserOtpWithType(
      'pin',
      findUser.id,
    );
    if (findCode == null)
      throw new BadRequestException('Request Authorization Code to change pin');
    if (findCode.is_used == false)
      throw new BadRequestException('Permission Not Authorized');

    const hashedPin = await bcrypt.hash(String(pin), 10);
    await this.userRepo.updateUser(findUser.id, {
      security_pin: hashedPin,
    });

    await this.emailService.sendPinResetSuccess(
      findUser.email,
      findUser.firstname,
    );

    return {
      message: 'Pin Changed Successfully',
    };
  }

  async updatePin(id: number, data: UpdatePinDto) {
    const { oldpin, newpin } = data;

    const findUser = await this.userRepo.findUserByAny(id);

    const getSecurityPin = await this.userRepo.getSecurityPin(findUser.email);

    await this.userRepo.throwExceptionIfUserNotFound(findUser);

    await this.checkIfPinIsCorrect(oldpin, getSecurityPin);

    const hashedPin = await bcrypt.hash(newpin.toString(), 10);

    await this.userRepo.updateUser(findUser.id, {
      security_pin: hashedPin,
    });
    await this.emailService.sendPinResetSuccess(
      findUser.email,
      findUser.firstname,
    );

    return {
      message: 'Pin Changed Successfully',
    };
  }

  async generateRandomPassword(): Promise<string> {
    // Generate a random 8-character password
    const password = Math.random().toString(36).slice(-8);

    // Return the hashed password
    return password;
  }

  async checkIfUserExist(uniqueId: string) {
    const findUser = await this.userRepo.findUserByAny(uniqueId);
    if (findUser) {
      throw new BadRequestException('User Already Exist');
    }
  }

  async checkIfPinIsCorrect(inputPin: number, currentPin: string) {
    const isValidPin = await bcrypt.compare(String(inputPin), currentPin);
    if (!isValidPin) {
      throw new BadRequestException('Invalid current pin');
    }
  }
}
