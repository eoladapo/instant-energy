import { InjectQueue } from '@nestjs/bull';
import { Injectable } from '@nestjs/common';
import { Queue } from 'bull';
import { AdminPushNotification } from 'src/features/notifications/adminNotification.service';
import { MerchantNotificationService } from 'src/features/notifications/merchant-notification.service';

const Pusher = require('pusher');

@Injectable()
export class PusherService {
  // private pusher: any;

  // constructor(
  //   @InjectQueue('pusher')
  //   private PusherQueue: Queue,
  //   // private merchantNotification: MerchantNotificationService,
  //   // private adminNotification: AdminPushNotification,
  // ) {
  //   this.pusher = new Pusher({
  //     appId: process.env.PUSHER_APP_ID,
  //     key: process.env.PUSHER_APP_KEY,
  //     secret: process.env.PUSHER_APP_SECRET,
  //     cluster: process.env.PUSHER_APP_CLUSTER,
  //     useTLS: true,
  //   });
  // }

  // async queuedPusher(data: any): Promise<{ jobId: number | string }> {
  //   const job = await this.PusherQueue.add(data);
  //   console.log(`Job with id ${job.id} added to the pusher queue`);
  //   return { jobId: job.id };
  // }

  async sendNotification(
    data: any,
    type: string,
    Ids: number[],
  ): Promise<void> {
    //   await this.queuedPusher({
    //     data,
    //     type,
    //     Ids
    //   });
  }

  async trigger(data: any, type: string, Ids: number[]) {
    // const selectedNotification = type === 'merchant' ? this.merchantNotification : this.merchantNotification;
    // selectedNotification.saveNotification(data.title, data.content, Ids);
    // // Trigger an event on a channel
    // Ids.forEach(id => {
    //     const channel = type === 'admin' ? `ie-notify-admin${id}` : `ie-notify-merchant${id}`;
    //     const event = type === 'admin' ? 'ie-admin' : 'ie-merchant';
    //     this.pusher.trigger(channel, event, data);
    //   });
  }
}
