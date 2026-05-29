import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { AdminAccessToken } from '@prisma/client';
import { AdmintokensInterface } from 'src/repository-interfaces/admintokens.interface';

@Injectable()
export class PrismaAdminTokenRepository implements AdmintokensInterface {
  constructor(private prisma: PrismaService) {}

  async storeAdminAccessToken(
    adminId: number,
    accessToken: string,
  ): Promise<AdminAccessToken> {
    const access_token = await this.prisma.adminAccessToken.create({
      data: {
        accessToken,
        adminId,
      },
    });

    return access_token;
  }

  async revokeAdminAccessToken(accessToken: string): Promise<AdminAccessToken> {
    const revoked_token = await this.prisma.adminAccessToken.update({
      where: { accessToken },
      data: { revoked: true },
    });

    return revoked_token;
  }

  async findAdminAccessToken(
    accessToken: string,
  ): Promise<AdminAccessToken | null> {
    const adminToken = await this.prisma.adminAccessToken.findUnique({
      where: { accessToken },
    });

    return adminToken;
  }
}
