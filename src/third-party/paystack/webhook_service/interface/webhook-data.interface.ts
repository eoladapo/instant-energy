// webhook-data.interface.ts
export interface WebhookData<T = Record<string, unknown>> {
  event: string;
  data: T;
}
