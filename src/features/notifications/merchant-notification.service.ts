import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { PusherService } from 'src/third-party/pusher/pusher.service';

@Injectable()
export class MerchantNotificationService {
  constructor(
    private prisma: PrismaService, // private pusher: PusherService
  ) {}

  async saveNotification(
    title: string,
    content: string,
    merchantIds: number[],
  ) {
    await this.prisma.notification.createMany({
      data: merchantIds.map((merchantId) => ({
        merchantId,
        title,
        content: content,
      })),
    });
  }
}
