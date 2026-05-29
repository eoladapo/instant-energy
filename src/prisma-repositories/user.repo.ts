import { BadRequestException, Injectable } from '@nestjs/common';
import { Prisma, User } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import * as bcrypt from 'bcrypt';
import { UserInterface } from 'src/repository-interfaces/user.interface';

// Define a new type for the user without sensitive details
export type SafeUser = Omit<User, 'password' | 'security_pin'>;

@Injectable()
export class PrismaUserRepository implements UserInterface {
  constructor(private prisma: PrismaService) {}

  async createUserApp(data: any): Promise<SafeUser> {
    const { email, phone } = data;

    const checkPhone = await this.findUserByAny(phone);
    const checkEmail = await this.findUserByAny(email);

    if (checkEmail == null && checkPhone != null) {
      throw new BadRequestException('Phone Number Already Exist');
    }

    const newUser = await this.prisma.user.upsert({
      where: { email: email },
      update: {
        ...data,
      },
      create: {
        ...data,
      },
    });

    return this.hideSensitiveDetails(newUser);
  }

  async createUser(data: any): Promise<SafeUser> {
    const { email, firstname, lastname, phone, password } = data;

    const newUser = await this.prisma.user.create({
      data: {
        firstname: firstname,
        lastname: lastname,
        fullname: firstname + ' ' + lastname,
        email: email,
        password: await bcrypt.hash(password, 10),
        phone: phone,
      },
    });

    return this.hideSensitiveDetails(newUser);
  }

  async findUserByAny(uniqueId: any): Promise<SafeUser> {
    // Determine the search criteria based on the type of uniqueId
    const searchCriteria: Prisma.UserWhereInput =
      typeof uniqueId === 'number'
        ? { id: uniqueId }
        : {
            OR: [
              { email: String(uniqueId) },
              { phone: String(uniqueId) },
              { uuid: String(uniqueId) },
            ],
          };

    // Find the user based on the search criteria
    const foundUser = await this.prisma.user.findFirst({
      where: searchCriteria,
      include: {
        cards: true,
        payments: true,
      },
    });

    return await this.hideSensitiveDetails(foundUser);
  }

  async updateUser(
    id: number,
    data: Prisma.UserUpdateInput,
  ): Promise<SafeUser> {
    let updatedUser: User;
    // Start a Prisma transaction
    await this.prisma.$transaction(async (transaction) => {
      // Update the user data within the transaction
      updatedUser = await transaction.user.update({
        where: { id },
        data,
      });
    });

    // Transaction was successful, and changes are committed
    return await this.hideSensitiveDetails(updatedUser);
  }

  async getSecurityPin(uniqueId: any) {
    const user = await this.prisma.user.findFirst({
      where: {
        email: uniqueId,
      },
    });

    return user.security_pin;
  }

  async getUserBalance(userId: number): Promise<any | null> {
    const user = await this.prisma.user.findFirst({
      where: {
        id: Number(userId),
      },
    });

    return user.walletBalance;
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.user.count({
      where: whereClause,
    });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<any | []> {
    const findMany = await this.prisma.user.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findMany;
  }
  //Private Functions

  async throwExceptionIfUserNotFound(
    user: User | SafeUser | null,
  ): Promise<void> {
    if (!user) {
      throw new BadRequestException('Account Does Not Exist');
    }
  }

  private async hideSensitiveDetails(user: User): Promise<SafeUser> {
    if (user) {
      // Omit sensitive details
      const { password, security_pin, ...safeUser } = user;
      return safeUser;
    }
  }
}
