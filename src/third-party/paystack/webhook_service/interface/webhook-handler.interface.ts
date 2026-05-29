// webhook-handler.interface.ts
import { WebhookData } from './webhook-data.interface';

export const EVENT_HANDLER_METADATA = 'EVENT_HANDLER_METADATA';

export abstract class WebhookHandler {
  constructor() {
    console.log('BaseClass constructor');
  }
  abstract handle(data: WebhookData): Promise<void>;
}
