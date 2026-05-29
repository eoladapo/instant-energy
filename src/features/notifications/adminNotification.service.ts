import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { PusherService } from 'src/third-party/pusher/pusher.service';

@Injectable()
export class AdminPushNotification {
  constructor(
    private prisma: PrismaService, // private pusher: PusherService
  ) {}

  private type = 'admin';

  async saveNotification(title: string, content: string, adminIds: number[]) {
    await this.prisma.notification.createMany({
      data: adminIds.map((adminId) => ({
        adminId,
        title,
        content: content,
      })),
    });
  }

  // async sendAdminCreatedNotification(email: string) {
  //   const allSuperAdmins = await this.prisma.admin.findMany({
  //     where:{
  //       status: true
  //     }
  //   });

  //   const adminIds = allSuperAdmins.map(admin => admin.id);

  //   const title = `New Admin Created`;
  //   const content = `A new account has been created for ${email}`;
  //   const data = {
  //     title,
  //     content,
  //   };

  //   await this.pusher.sendNotification(data, this.type, adminIds);

  //   return {
  //     message: 'Admin creation notification successfully sent to admin',
  //   };
  // }
}
