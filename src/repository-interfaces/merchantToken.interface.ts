import { MerchantAccessToken } from '@prisma/client';

export interface MerchanttokensInterface {
  storeMerchantAccessToken(
    merchantId: number,
    accessToken: string,
  ): Promise<MerchantAccessToken>;

  findMerchantAccessToken(accessToken: string): Promise<MerchantAccessToken>;

  revokeMerchantAccessToken(accessToken: string): Promise<MerchantAccessToken>;
}
