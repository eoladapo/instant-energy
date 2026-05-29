import {
  Injectable,
  NestMiddleware,
  UnauthorizedException,
} from '@nestjs/common';
import { Request, Response, NextFunction } from 'express';
import { PrismaService } from 'prisma/prisma.service';
import { PrismaAdminTokenRepository } from 'src/prisma-repositories/admintokens.repo';
import { PrismaMerchantTokenRepository } from 'src/prisma-repositories/merchantTokens.repo';
import { PrismaUserTokenRepository } from 'src/prisma-repositories/usertokens.repo';

@Injectable()
export class RevokedTokenMiddleware implements NestMiddleware {
  constructor(
    private readonly adminTokenRepo: PrismaAdminTokenRepository,
    private readonly userTokenRepo: PrismaUserTokenRepository,
    private readonly merchantTokenRepo: PrismaMerchantTokenRepository,
  ) {}

  async use(req: Request, res: Response, next: NextFunction) {
    try {
      const accessToken = req.headers.authorization.split(' ')[1];
      const adminToken = await this.adminTokenRepo.findAdminAccessToken(
        accessToken,
      );
      const userToken = await this.userTokenRepo.findUserAccessToken(
        accessToken,
      );
      const merchantToken =
        await this.merchantTokenRepo.findMerchantAccessToken(accessToken);
      const token = adminToken ?? userToken ?? merchantToken;

      if (!token || token.revoked) throw new UnauthorizedException();
      next();
    } catch (error) {
      throw new UnauthorizedException();
    }
  }
}
