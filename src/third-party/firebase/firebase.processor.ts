// email.processor.ts
import {
  OnQueueActive,
  OnQueueCompleted,
  OnQueueFailed,
  Process,
  Processor,
} from '@nestjs/bull';
import { Job } from 'bull';
import { Injectable } from '@nestjs/common';
import { FirebaseService } from './firebase.service';
import { UserNotificationService } from 'src/features/notifications/user-notification.service';

@Injectable()
@Processor('firebase')
export class FirebaseProcessor {
  constructor(
    private firebase: FirebaseService,
    private userNotificationService: UserNotificationService,
  ) {} // Inject MailService

  @Process()
  async sendFcmPushJob(job: Job) {
    console.log(`Processing job ${job.id}...`);
    try {
      const result = await this.userNotificationService.sendNotification(
        job.data.title,
        job.data.content,
        job.data.userIds,
        job.data.fcmTokens,
        job.data.type,
        job.data.extraPayload,
      );
      console.log(`Job ${job.id} completed successfully.`);
      return result;
    } catch (error) {
      console.error(`Job ${job.id} failed: ${(error as Error).message}`);
      //console.error(`Job ${job.id} failed: ${error.message}`);
      throw error;
    }
  }

  @OnQueueActive()
  onActive(job: Job) {
    console.log(`Job ${job.id} started`);
  }

  @OnQueueCompleted()
  onComplete(job: Job, result: any) {
    console.log(`Job ${job.id} completed with result:`, result);
  }

  @OnQueueFailed()
  onError(job: Job, error: Error) {
    console.error(`Job ${job.id} failed with error:`, error.message);
  }
}
