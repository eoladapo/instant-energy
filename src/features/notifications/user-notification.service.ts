import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import * as admin from 'firebase-admin';

@Injectable()
export class UserNotificationService {
  constructor(private prisma: PrismaService) {}

  async sendNotification(
    title: string,
    content: string,
    userIds: number[],
    fcm_tokens: string[],
    type: string,
    extraPayload: any,
  ) {
    const message = {
      notification: {
        title: title,
        body: content,
        imageUrl: process.env.IE_LOGO,
      },
      data: {
        type,
        extraPayload: JSON.stringify(extraPayload),
      },
      tokens: fcm_tokens,
    };

    const response = await admin.messaging().sendEachForMulticast(message);
    const { successCount, failureCount, responses } = response;

    console.log('Successful notifications:', successCount);
    console.log('Failed notifications:', failureCount);
    console.log('Responses:', responses);

    const newNotifications = await this.prisma.notification.createMany({
      data: userIds.map((userId) => ({
        userId: userId,
        title,
        content: content,
      })),
    });
  }
}
