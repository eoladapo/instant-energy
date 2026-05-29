import { BadRequestException, Injectable, Logger } from '@nestjs/common';
import * as crypto from 'crypto';
import { exit } from 'process';
import { WebhookHandlerRegistry } from './WebhookHandlerRegistry';

@Injectable()
export class PaystackWebhookService {
  private readonly logger = new Logger(PaystackWebhookService.name);

  constructor(private readonly handlerRegistry: WebhookHandlerRegistry) {}

  async processWebhook(payload: any, signature: string) {
    console.log(payload.event);

    const getSignature = await this.getHash(payload);

    const verify = await this.verifyHash(getSignature, signature);

    // if(verify == false){
    //     throw new BadRequestException('Invalid Signature')
    // }

    const handler = this.handlerRegistry.getHandler(payload.event);

    handler.handle(payload);
  }

  private async verifyHash(generatedHash: string, headerHash: string) {
    if (generatedHash != headerHash) {
      this.logger.warn('Invalid Paystack Signature');

      return false;
    }

    return true;
  }

  private async getHash(payload: any) {
    const secret = process.env.PAYSTACK_SECRET_KEY;
    const hash = crypto
      .createHmac('sha512', secret)
      .update(JSON.stringify(payload))
      .digest('hex');

    return hash;
  }
}
