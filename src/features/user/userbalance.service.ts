import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';

@Injectable()
export class UserbalancehandlerService {
  constructor(private userRepo: PrismaUserRepository) {}

  async creditUserBalance(data: TransactionData): Promise<void> {
    await this.processTransaction(data, 'credit');
  }

  async debitUserBalance(data: TransactionData): Promise<void> {
    await this.processTransaction(data, 'debit');
  }

  async checkIfUserHasEnoughBalance(
    amount: number,
    userId: number,
  ): Promise<boolean> {
    // Fetch user's balance for the specified currency
    const userBalance = await this.getUserBalance(userId);

    if (userBalance >= amount) {
      return;
    } else {
      throw new BadRequestException('Insufficient Wallet Balance');
    }
  }

  private async getUserBalance(userId: number): Promise<any> {
    return await this.userRepo.getUserBalance(userId);
  }

  private async processTransaction(
    data: TransactionData,
    transactionType: 'credit' | 'debit',
  ): Promise<void> {
    const { userId, amount } = data;

    // Determine the property name based on the currency
    const balanceProperty = 'walletBalance';

    // Use Prisma's increment and decrement methods
    const updateData = {
      [balanceProperty]:
        transactionType === 'credit'
          ? { increment: amount }
          : { decrement: amount },
    };

    // Update the user's balance
    await this.userRepo.updateUser(userId, updateData);
  }
}
