import { Injectable } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { PrismaUserTokenRepository } from 'src/prisma-repositories/usertokens.repo';
import { loginUserDto } from './dto/loginUser.dto';
import { AuthHelper } from 'src/helpers/auth.helper';

@Injectable()
export class UserAuthService {
  constructor(
    private userTokenRepo: PrismaUserTokenRepository,
    private userRepo: PrismaUserRepository,
    private authHelper: AuthHelper,
  ) {}

  async signinUser(headers: any, data: loginUserDto) {
    const { loginId, security_pin } = data;

    const findUser = await this.userRepo.findUserByAny(loginId);
    const user_pin = await this.userRepo.getSecurityPin(findUser.email);

    await this.authHelper.comparePasswords({
      password: security_pin,
      hash: user_pin,
    });
    await this.authHelper.checkStatus(findUser);
    //await this.deviceRepo.updateFcmForUser(findUser.id, headers.fcmtoken);

    //sign jwt and return user to sign in
    const token = await this.authHelper.generateUserToken(
      findUser.id,
      findUser.email,
    );

    return {
      message: 'Login Successful',
      user: findUser,
      access_token: token,
    };
  }

  async signoutUser(accessToken: string) {
    await this.userTokenRepo.revokeUserAccessToken(accessToken);

    return {
      message: 'signout succcessful',
    };
  }
}
