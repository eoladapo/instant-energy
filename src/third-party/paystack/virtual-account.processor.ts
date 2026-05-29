// email.processor.ts
import {
  BullQueueProcessor,
  OnQueueActive,
  OnQueueCompleted,
  OnQueueFailed,
  Process,
  Processor,
} from '@nestjs/bull';
import { Job } from 'bull';
import { Injectable } from '@nestjs/common';
import { PaystackService } from './paystack.service';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';

@Processor('virtual-account')
export class VirtualAccountProcessor {
  constructor(
    private paystackService: PaystackService,
    private assetRequestRepo: PrismaAssetRequestRepository,
  ) {} // Inject Providus Virtual Account Service

  @Process()
  async createVirtualAccount(job: Job) {
    console.log(`Processing job ${job.id}...`);
    try {
      const result = await this.paystackService.createCustomer(
        job.data.firstname,
        job.data.lastname,
        job.data.email,
        job.data.asset_request_id,
      );

      const res = result.data;

      console.log(job.data.asset_request_id);

      if (res.data.id) {
        const virtualAccount = await this.paystackService.createVirtualAccount(
          res.data.id,
          job.data.lastname,
          job.data.asset_request_id,
        );

        console.log(virtualAccount);

        if (virtualAccount.data.data) {
          console.log('i dey here');

          await this.assetRequestRepo.updateAssetRequest(
            job.data.asset_request_id,
            {
              payment_bank: virtualAccount.data.data.bank.name,
              payment_account_number: virtualAccount.data.data.account_number,
              payment_account_name: virtualAccount.data.data.account_name,
            },
          );
        }
      }
      //save to  db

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
