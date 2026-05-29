import { BadRequestException, Injectable } from '@nestjs/common';
import { loginAdminDto } from './dto/loginAdmin.dto';
import { PrismaAdminTokenRepository } from 'src/prisma-repositories/admintokens.repo';
import { PrismaAdminRepository } from 'src/prisma-repositories/admin.repo';
import { AuthHelper } from 'src/helpers/auth.helper';

@Injectable()
export class AdminAuthService {
  constructor(
    private adminTokenRepo: PrismaAdminTokenRepository,
    private adminRepo: PrismaAdminRepository,
    private authHelper: AuthHelper,
  ) {}

  async signinAdmin(headers: any, data: loginAdminDto) {
    const { email, password } = data;

    const normalizeEmail = await this.authHelper.normalize(email);

    const findadmin = await this.adminRepo.findAdminByAny(normalizeEmail);

    if (findadmin == null) {
      throw new BadRequestException('Admin Does Not Exist');
    }
    const admin_password = await this.adminRepo.getPassword(findadmin.email);

    await this.authHelper.comparePasswords({ password, hash: admin_password });
    await this.authHelper.checkStatus(findadmin);
    //await this.deviceRepo.updateFcmForUser(findUser.id, headers.fcmtoken);

    //sign jwt and return user to sign in
    const token = await this.authHelper.generateAdminToken(
      findadmin.id,
      findadmin.email,
    );
    return {
      message: 'Login Successful',
      admin: findadmin,
      access_token: token,
    };
  }

  async signoutAdmin(accessToken: string) {
    await this.adminTokenRepo.revokeAdminAccessToken(accessToken);

    return {
      message: 'signout succcessful',
    };
  }
}
