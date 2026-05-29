import {
  BadRequestException,
  ForbiddenException,
  Injectable,
} from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { Admin, Merchant, User } from '@prisma/client';
import * as bcrypt from 'bcrypt';
import { SafeAdmin } from 'src/prisma-repositories/admin.repo';
import { PrismaAdminTokenRepository } from 'src/prisma-repositories/admintokens.repo';
import { SafeMerchant } from 'src/prisma-repositories/merchant.repo';
import { PrismaMerchantTokenRepository } from 'src/prisma-repositories/merchantTokens.repo';
import { SafeUser } from 'src/prisma-repositories/user.repo';
import { PrismaUserTokenRepository } from 'src/prisma-repositories/usertokens.repo';

@Injectable()
export class AuthHelper {
  constructor(
    private jwtService: JwtService,
    private userTokenRepo: PrismaUserTokenRepository,
    private merchantTokenRepo: PrismaMerchantTokenRepository,
    private adminTokenRepo: PrismaAdminTokenRepository,
  ) {}

  async comparePasswords(args: { password: string; hash: string }) {
    const isMatch = await bcrypt.compare(args.password, args.hash);

    if (!isMatch) {
      throw new BadRequestException('Invalid Credentials');
    }
  }

  async generateUserToken(userId: number, email: string) {
    const [at] = await Promise.all([
      this.jwtService.signAsync(
        {
          sub: userId,
          email,
        },
        {
          secret: 'user-secret',
          expiresIn: 60 * 240,
        },
      ),
    ]);

    await this.userTokenRepo.storeUserAccessToken(userId, at);

    return at;
  }

  async generateMerchantToken(merchantId: number, email: string) {
    const [at] = await Promise.all([
      this.jwtService.signAsync(
        {
          sub: merchantId,
          email,
        },
        {
          secret: 'merchant-secret',
          expiresIn: 60 * 240,
        },
      ),
    ]);

    await this.merchantTokenRepo.storeMerchantAccessToken(merchantId, at);

    return at;
  }

  async generateAdminToken(adminId: number, email: string) {
    const [at] = await Promise.all([
      this.jwtService.signAsync(
        {
          sub: adminId,
          email,
        },
        {
          secret: 'admin-secret',
          expiresIn: 60 * 480,
        },
      ),
    ]);

    await this.adminTokenRepo.storeAdminAccessToken(adminId, at);

    return at;
  }

  async checkStatus(data: SafeAdmin | SafeUser | SafeMerchant) {
    if (data.status === false) {
      throw new BadRequestException(
        'Your Account Has been Disabled, Please Contact Support',
      );
    }

    if ('regStep' in data && data.regStep != 'completed') {
      throw new ForbiddenException({
        message: 'Account Registeration Incomplete',
        data: {
          regStep: data.regStep,
        },
      });
    }

    if ('isDeleted' in data && data.isDeleted === true) {
      throw new BadRequestException('Your Account Has been Deleted');
    }
  }

  async normalize(data: string | { email: string }) {
    if (typeof data === 'string') {
      return data.toLowerCase().trim();
    } else if (data?.email) {
      return {
        ...data,
        email: data.email.toLowerCase().trim(),
      };
    }
    return data;
  }
}
