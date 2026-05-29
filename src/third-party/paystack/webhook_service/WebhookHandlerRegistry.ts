import { BadRequestException, Injectable } from '@nestjs/common';
import { WebhookHandler } from './interface/webhook-handler.interface';

@Injectable()
export class WebhookHandlerRegistry {
  private handlers: Map<string, WebhookHandler> = new Map();

  registerHandler(eventType: string, handler: WebhookHandler) {
    this.handlers.set(eventType, handler);
  }

  getHandler(eventType: string): WebhookHandler {
    const handler = this.handlers.get(eventType);
    if (!handler) {
      throw new BadRequestException('Unsupported event type');
    }

    return handler;
  }
}
