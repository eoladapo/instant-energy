import { BadRequestException, Injectable } from '@nestjs/common';
import {
  PrismaMerchantRepository,
  SafeMerchant,
} from 'src/prisma-repositories/merchant.repo';
import { kycActionDto } from './dto/kyc-action.dto';
import { newMerchantDto } from './dto/newMerchant.dto';
import { hash } from 'bcrypt';
import { EmailService } from '../email/email.service';
import { editMerchantDto } from './dto/editMerchant.dto';
import { PrismaService } from 'prisma/prisma.service';
import { UpdatePasswordDto } from './dto/updatePassword.dto';
import * as bcrypt from 'bcrypt';
import { merchantActionDto } from './dto/merchant-action.dto';
import { Merchant } from '@prisma/client';

@Injectable()
export class MerchantService {
  constructor(
    private merchantRepo: PrismaMerchantRepository,
    private emailService: EmailService,
    private prisma: PrismaService,
  ) {}

  async createNewMerchant(data: newMerchantDto) {
    const merchant = await this.merchantRepo.findMerchantByAny(
      data.businessEmail,
    );

    if (merchant != null) {
      throw new BadRequestException('Merchant Already Exist');
    }

    const temp_password = await this.generateTempPassword(10);
    console.log(temp_password);
    const hash_password = await hash(temp_password, 10);
    // Append the hashed password to the data object
    data.password = hash_password;
    const newMerchant = await this.merchantRepo.newMerchant(data);
    await this.emailService.sendAdminActivationEmail(
      data.businessEmail,
      data.businessName,
      temp_password,
    );

    return {
      message: 'Merchant added succcessfully',
      data: newMerchant,
    };
  }

  async updateMerchantDetails(merchantId: number, data: editMerchantDto) {
    //check if user exists

    const findMerchant = await this.merchantRepo.findMerchantByAny(merchantId);
    await this.merchantRepo.throwExceptionIfMerchantNotFound(findMerchant);
    const updatedMerchant = await this.merchantRepo.updateMerchant(
      findMerchant.businessEmail,
      data,
    );
    return {
      message: 'Merchant Details Updated Successfully',
      data: updatedMerchant,
    };
  }

  async updatePassword(
    merchantId: number,
    updatePasswordDto: UpdatePasswordDto,
  ) {
    const merchant = await this.prisma.merchant.findUnique({
      where: { id: merchantId },
    });

    const isMatch = await bcrypt.compare(
      updatePasswordDto.oldPassword,
      merchant.password,
    );
    if (!isMatch) {
      throw new Error('Old password is incorrect');
    }

    const hashedPassword = await bcrypt.hash(updatePasswordDto.newPassword, 10);

    const updatePass = await this.prisma.merchant.update({
      where: { id: merchantId },
      data: { password: hashedPassword },
    });

    return {
      message: 'Merchant Pawordss Updated Successfully',
      data: updatePass,
    };
  }

  async changeMerchantImage(merchantId: number, merchantLogo: string) {
    return this.prisma.merchant.update({
      where: { id: merchantId },
      data: { merchantLogo: merchantLogo },
    });
  }

  async getSingleMerchant(id: number) {
    const merchant = await this.checkIfMerchantExists(id);

    return {
      message: 'Merchant fetched succcessfully',
      data: merchant,
    };
  }

  async approveOrDeclineMerchant(data: kycActionDto) {
    const { id, action } = data;

    //check if merchant exists
    const findMerchant = await this.checkIfMerchantExists(id);

    const merchant = await this.merchantRepo.updateMerchant(
      findMerchant.businessEmail,
      {
        kycStatus: action,
      },
    );
    //await this.adminPushNotification.sendMerchantDeactivatedNotification(id);

    return {
      message: 'Merchant Action succcessful',
      data: merchant,
    };
  }

  async activatOrDeactivateMerchant(data: merchantActionDto) {
    const { id, action } = data;

    let merchant: SafeMerchant;
    //check if merchant exists
    const findMerchant = await this.checkIfMerchantExists(id);

    if (action == 'activate') {
      merchant = await this.merchantRepo.updateMerchant(
        findMerchant.businessEmail,
        {
          status: true,
        },
      );
    } else {
      merchant = await this.merchantRepo.updateMerchant(
        findMerchant.businessEmail,
        {
          status: false,
        },
      );
    }
    //await this.adminPushNotification.sendMerchantDeactivatedNotification(id);

    return {
      message: 'Merchant Action succcessful',
      data: merchant,
    };
  }

  async checkIfMerchantExists(id: number) {
    const merchant = await this.merchantRepo.findMerchantByAny(id);

    if (!merchant) {
      throw new BadRequestException('Merchant Not Found');
    }

    return merchant;
  }

  private async generateTempPassword(length: number): Promise<string> {
    const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let tempPassword = '';
    for (let i = 0; i < length; i++) {
      const randomIndex = Math.floor(Math.random() * characters.length);
      tempPassword += characters.charAt(randomIndex);
    }
    return tempPassword;
  }
}
