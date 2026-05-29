import { InjectQueue } from '@nestjs/bull';
import { Injectable } from '@nestjs/common';
import { Queue } from 'bull';
import { PrismaService } from 'prisma/prisma.service';

@Injectable()
export class FirebaseService {
  constructor(
    @InjectQueue('firebase')
    private firebaseQueue: Queue,
    private prisma: PrismaService,
  ) {}

  async queuedFirebase(data: any): Promise<{ jobId: number | string }> {
    const job = await this.firebaseQueue.add(data);
    console.log(`Job with id ${job.id} added to the firebase queue`);
    return { jobId: job.id };
  }

  async sendNotification(
    title: string,
    content: string,
    userIds: number[],
    fcmTokens: string[],
    type: string,
    extraPayload: any,
  ): Promise<void> {
    await this.queuedFirebase({
      title,
      content,
      userIds,
      fcmTokens,
      type,
      extraPayload,
    });
  }
}
