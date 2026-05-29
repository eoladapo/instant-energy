import { BadRequestException, Injectable } from '@nestjs/common';
import { AuthHelper } from 'src/helpers/auth.helper';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { PrismaMerchantTokenRepository } from 'src/prisma-repositories/merchantTokens.repo';
import { loginAdminDto } from './dto/loginAdmin.dto';
import { loginMerchantDto } from './dto/loginMerchant.dto';

@Injectable()
export class MerchantAuthService {
  constructor(
    private merchantTokenRepo: PrismaMerchantTokenRepository,
    private merchantRepo: PrismaMerchantRepository,
    private authHelper: AuthHelper,
  ) {}

  async signinMerchant(headers: any, data: loginMerchantDto) {
    const { email, password } = data;
    const normalizeEmail = await this.authHelper.normalize(email);

    const findMerchant = await this.merchantRepo.findMerchantByAny(
      normalizeEmail,
    );
    if (!findMerchant) {
      throw new BadRequestException('Email or Password Incorrect ');
    }
    const merchant_password = await this.merchantRepo.getPassword(
      findMerchant.businessEmail,
    );

    await this.authHelper.comparePasswords({
      password,
      hash: merchant_password,
    });
    await this.authHelper.checkStatus(findMerchant);
    //await this.deviceRepo.updateFcmForUser(findUser.id, headers.fcmtoken);

    //sign jwt and return user to sign in
    const token = await this.authHelper.generateMerchantToken(
      findMerchant.id,
      findMerchant.businessEmail,
    );
    return {
      message: 'Login Successful',
      merhant: findMerchant,
      access_token: token,
    };
  }

  async signoutMerchant(accessToken: string) {
    await this.merchantTokenRepo.revokeMerchantAccessToken(accessToken);

    return {
      message: 'signout succcessful',
    };
  }
}
