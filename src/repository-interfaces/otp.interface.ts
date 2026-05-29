import { Code, codeType } from '@prisma/client';

export interface OtpInterface {
  createOtpForUserEmail(type: codeType, userId: number): Promise<Code>;

  createOtpForAdminEmail(type: codeType, adminId: number): Promise<Code>;

  createOtpForMerchantEmail(type: codeType, merchantId: number): Promise<Code>;

  updateOtpForEmail(codeId: number): Promise<Code | null>;

  findAdminOtpWithType(type: codeType, adminId: number): Promise<Code>;

  findUserOtpWithType(type: codeType, userId: number): Promise<Code>;

  findOtp(code: number): Promise<Code | null>;

  approveCode(codeId: number): Promise<void>;
}
