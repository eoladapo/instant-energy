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
import { MailerService } from '@nestjs-modules/mailer';

@Injectable()
@Processor('email')
export class EmailProcessor {
  constructor(private mailService: MailerService) {} // Inject MailService

  @Process()
  async sendEmailJob(job: Job) {
    console.log(`Processing job ${job.id}...`);
    try {
      const result = await this.mailService.sendMail(job.data);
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
    console.error(`Job ${job.id} failed with error:`, error);
  }
}
