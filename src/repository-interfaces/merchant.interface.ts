import { Merchant, Prisma } from '@prisma/client';

type SafeMerchant = Omit<Merchant, 'password'>;

export interface MerchantInterface {
  createMerchant(data: any): Promise<SafeMerchant>;

  findMerchantByAny(uniqueId: any): Promise<SafeMerchant>;

  updateMerchant(
    email: string,
    data: Prisma.MerchantUpdateInput,
  ): Promise<SafeMerchant>;
}
