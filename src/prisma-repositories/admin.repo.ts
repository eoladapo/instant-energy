import { BadRequestException, Injectable } from '@nestjs/common';
import { Admin, Merchant, Prisma } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { createAdminDto } from 'src/features/admin/dto/createAdmin.dto';
import { AdminInterface } from 'src/repository-interfaces/admin.interface';

export type SafeAdmin = Omit<Admin, 'password'>;

@Injectable()
export class PrismaAdminRepository implements AdminInterface {
  constructor(private prisma: PrismaService) {}

  async createNewAdmin(data: createAdminDto): Promise<SafeAdmin> {
    const {
      email,
      firstname,
      lastname,
      phone,
      roleId,
      password,
      profileImage,
    } = data;

    const newAdmin = await this.prisma.admin.create({
      data: {
        firstname: firstname,
        lastname: lastname,
        fullname: firstname + ' ' + lastname,
        email: email,
        password: password,
        role: { connect: { id: roleId } },
        profileImage,
        phone: phone,
      },
    });

    return this.hideSensitiveDetails(newAdmin);
  }

  async findAdminByAny(uniqueId: any): Promise<SafeAdmin> {
    // Determine the search criteria based on the type of uniqueId
    const searchCriteria: Prisma.AdminWhereInput =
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
    const foundAdmin = await this.prisma.admin.findFirst({
      where: searchCriteria,
      include: {
        role: true,
      },
    });

    // Check if user is not found, throw an exception
    //await this.throwExceptionIfAdminNotFound(foundAdmin);

    return await this.hideSensitiveDetails(foundAdmin);
  }

  async updateAdmin(
    id: number,
    data: Prisma.AdminUpdateInput,
  ): Promise<SafeAdmin> {
    let updatedAdmin: Admin;
    // Start a Prisma transaction
    await this.prisma.$transaction(async (transaction) => {
      // Update the user data within the transaction
      updatedAdmin = await transaction.admin.update({
        where: { id },
        data,
      });
    });

    // Transaction was successful, and changes are committed
    return await this.hideSensitiveDetails(updatedAdmin);
  }

  async findAll(): Promise<Admin[]> {
    return this.prisma.admin.findMany();
  }

  async getPassword(uniqueId: any) {
    const admin = await this.prisma.admin.findFirst({
      where: {
        email: uniqueId,
      },
    });

    return admin.password;
  }

  async count(args: any): Promise<number> {
    const whereClause = args ? args.where : {}; // Use an empty object if args is null
    const getCount = await this.prisma.admin.count({ where: whereClause });

    return getCount;
  }

  async getAllData(
    args: any,
    perPage: number,
    skip: number,
  ): Promise<Admin[] | []> {
    const findManyAdmins = await this.prisma.admin.findMany({
      ...args,
      take: perPage,
      skip,
    });

    return findManyAdmins;
  }

  //Private Functions

  private async throwExceptionIfAdminNotFound(
    admin: Admin | null,
  ): Promise<void> {
    if (!admin) {
      throw new BadRequestException('Account Does Not Exist');
    }
  }

  private async hideSensitiveDetails(admin: Admin): Promise<SafeAdmin> {
    if (admin) {
      // Omit sensitive details
      const { password, ...safeAdmin } = admin;
      return safeAdmin;
    }
  }
}
