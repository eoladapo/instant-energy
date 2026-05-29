import { InjectQueue } from '@nestjs/bull';
import { Injectable } from '@nestjs/common';
import { Queue } from 'bull';

@Injectable()
export class VirtualAccountService {
  constructor(
    @InjectQueue('virtual-account')
    private virtualAccountQueue: Queue,
  ) {}

  async queuedVirtualAccount(data: any): Promise<{ jobId: number | string }> {
    const job = await this.virtualAccountQueue.add(data);
    console.log(`Job with id ${job.id} added to the virtual account queue`);
    return { jobId: job.id };
  }

  async createVirtualAccount(
    firstname: string,
    lastname: string,
    email: string,
    asset_request_id: number,
  ): Promise<void> {
    await this.queuedVirtualAccount({
      firstname,
      lastname,
      email,
      asset_request_id,
    });
  }
}
