import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { MerchantAccessToken } from '@prisma/client';
import { MerchanttokensInterface } from 'src/repository-interfaces/merchantToken.interface';

@Injectable()
export class PrismaMerchantTokenRepository implements MerchanttokensInterface {
  constructor(private prisma: PrismaService) {}

  async storeMerchantAccessToken(
    merchantId: number,
    accessToken: string,
  ): Promise<MerchantAccessToken> {
    const access_token = await this.prisma.merchantAccessToken.create({
      data: {
        accessToken,
        merchantId,
      },
    });

    return access_token;
  }
  async findMerchantAccessToken(
    accessToken: string,
  ): Promise<MerchantAccessToken | null> {
    const merchantToken = await this.prisma.merchantAccessToken.findUnique({
      where: { accessToken },
    });

    return merchantToken;
  }

  async revokeMerchantAccessToken(
    accessToken: string,
  ): Promise<MerchantAccessToken> {
    const revoked_token = await this.prisma.merchantAccessToken.update({
      where: { accessToken },
      data: { revoked: true },
    });

    return revoked_token;
  }
}
