// cards.repository.ts
import { Injectable } from '@nestjs/common';
import { Card } from '@prisma/client';
import { PrismaService } from 'prisma/prisma.service';
import { CreateCardDto } from 'src/third-party/paystack/dto/create-card.dto';

@Injectable()
export class PrismaCardsRepository {
  constructor(private prisma: PrismaService) {}

  async createCard(
    data: CreateCardDto,
    user_id: number,
    ref: string,
  ): Promise<Card> {
    const {
      authorization_code,
      last4,
      type,
      exp_month,
      exp_year,
      bank,
      reference,
    } = data;
    return this.prisma.card.create({
      data: {
        authorization_code,
        last_four: last4,
        type,
        expiry: exp_month + '-' + exp_year,
        bank,
        reference: ref,
        user: { connect: { id: user_id } },
      },
    });
  }

  async findCardsByUserId(user_id: number): Promise<Card[]> {
    return this.prisma.card.findMany({
      where: { user_id },
    });
  }

  async findCardsByLast4(last4: string): Promise<Card> {
    return this.prisma.card.findFirst({
      where: { last_four: last4 },
    });
  }

  // Implement other methods as needed
}
