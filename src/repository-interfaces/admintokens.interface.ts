import { AdminAccessToken } from '@prisma/client';

export interface AdmintokensInterface {
  storeAdminAccessToken(
    adminId: number,
    accessToken: string,
  ): Promise<AdminAccessToken>;

  revokeAdminAccessToken(accessToken: string): Promise<AdminAccessToken>;

  findAdminAccessToken(accessToken: string): Promise<AdminAccessToken>;
}
