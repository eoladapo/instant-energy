import { Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { CreateContactDto } from './create-contact.dto';

@Injectable()
export class AppService {
  constructor(private readonly prisma: PrismaService) {}

  async submitContact(createContactDto: CreateContactDto) {
    // return this.prisma.contact.create({
    //   data: createContactDto,
    // });

    return {
      message: 'Contact Message Received  Successfully',
    };
  }

  async getHello() {
    return {
      message: 'Welcome to Instant Energy V1',
    };
  }

  async getSetup() {
    return {
      data: {
        loan_type: 'lease-to-own',
        minimum_repayment_term: 6,
        loan_interest: 10,
        financier_interest_rate: 16,
        first_payment_percent: 10,
      },
    };
  }
}
