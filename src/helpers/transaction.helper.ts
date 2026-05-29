import { Injectable } from '@nestjs/common';

@Injectable()
export class TransactionHelper {
  async generateUniqueReference(length: number): Promise<string> {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    const prefix = 'IE_';
    let result = prefix;

    for (let i = 0; i < length - prefix.length; i++) {
      result += characters.charAt(
        Math.floor(Math.random() * characters.length),
      );
    }

    return result;
  }
}
