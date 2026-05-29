import { BadRequestException, Injectable } from '@nestjs/common';
import { Code, codeType } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { OtpInterface } from 'src/repository-interfaces/otp.interface';

@Injectable()
export class PrismaOtpRepository implements OtpInterface {
  constructor(private prisma: PrismaService) {}

  async createOtpForUserEmail(
    type: codeType,
    userId: number,
  ): Promise<Code | null> {
    const code = await this.generateUniqueCode(4);
    const currentTime = new Date();

    // Check if an OTP with the same type already exists
    const existingOtp = await this.findUserOtpWithType(type, userId);

    let createCode: Code;

    if (existingOtp) {
      // Update the existing OTP if found
      createCode = await this.updateOtpForEmail(existingOtp.id);
    } else {
      // Create a new OTP if no existing OTP found
      createCode = await this.prisma.code.create({
        data: {
          userId,
          type,
          code,
          email_sent_at: currentTime,
        },
      });
    }

    return createCode;
  }

  async createOtpForAdminEmail(
    type: codeType,
    adminId: number,
  ): Promise<Code | null> {
    const code = await this.generateUniqueCode(4);
    const currentTime = new Date();

    // Check if an OTP with the same type already exists
    const existingOtp = await this.findAdminOtpWithType(type, adminId);

    let createCode: Code;

    if (existingOtp) {
      // Update the existing OTP if found
      createCode = await this.updateOtpForEmail(existingOtp.id);
    } else {
      // Create a new OTP if no existing OTP found
      createCode = await this.prisma.code.create({
        data: {
          adminId,
          type,
          code,
          email_sent_at: currentTime,
        },
      });
    }

    return createCode;
  }

  async createOtpForMerchantEmail(
    type: codeType,
    merchantId: number,
  ): Promise<Code | null> {
    const code = await this.generateUniqueCode(4);
    const currentTime = new Date();

    // Check if an OTP with the same type already exists
    const existingOtp = await this.findMerchantOtpWithType(type, merchantId);

    let createCode: Code;

    if (existingOtp) {
      // Update the existing OTP if found
      createCode = await this.updateOtpForEmail(existingOtp.id);
    } else {
      // Create a new OTP if no existing OTP found
      createCode = await this.prisma.code.create({
        data: {
          merchantId,
          type,
          code,
          email_sent_at: currentTime,
        },
      });
    }

    return createCode;
  }

  async updateOtpForEmail(codeId: number): Promise<Code | null> {
    const currentTime = new Date();
    const newCode = await this.generateUniqueCode(4);

    const updateCode = await this.prisma.code.update({
      where: {
        id: codeId,
      },
      data: {
        code: newCode,
        is_used: false,
        email_sent_at: currentTime,
      },
    });

    return updateCode;
  }

  async findUserOtpWithType(type: codeType, userId: number): Promise<Code> {
    const findCode = await this.prisma.code.findFirst({
      where: {
        type,
        userId,
      },
    });

    return findCode;
  }

  async findAdminOtpWithType(type: codeType, adminId: number): Promise<Code> {
    const findCode = await this.prisma.code.findFirst({
      where: {
        type,
        adminId,
      },
    });

    return findCode;
  }
  async findMerchantOtpWithType(
    type: codeType,
    merchantId: number,
  ): Promise<Code> {
    const findCode = await this.prisma.code.findFirst({
      where: {
        type,
        merchantId,
      },
    });

    return findCode;
  }

  async findOtp(code: number): Promise<Code> {
    const findCode = await this.prisma.code.findFirst({
      where: {
        code,
      },
    });

    return findCode;
  }

  async approveCode(codeId: number): Promise<void> {
    const timenow = new Date();

    await this.prisma.code.update({
      where: {
        id: codeId,
      },
      data: {
        is_used: true,
        used_at: timenow,
      },
    });
  }

  //Private Functions

  private async generateUniqueCode(length: number): Promise<number> {
    const min = Math.pow(10, length - 1);
    const max = Math.pow(10, length) - 1;
    let randomNumber: number;
    let isUnique = false;

    while (!isUnique) {
      randomNumber = Math.floor(Math.random() * (max - min + 1)) + min;

      // Check if the generated number is unique
      const checkCode = await this.findOtp(randomNumber);
      if (checkCode === null) {
        isUnique = true;
      }
    }

    return randomNumber;
  }
}
