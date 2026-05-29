import { BadRequestException, Injectable } from '@nestjs/common';
import { AxiosHttpClient } from 'src/helpers/axioshttpclient.helper';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';

@Injectable()
export class PaystackService {
  constructor(
    private httpClient: AxiosHttpClient,
    private assetRequestRepo: PrismaAssetRequestRepository,
  ) {}

  private headers = {
    authorization: 'Bearer ' + process.env.PAYSTACK_SECRET_KEY,
    content_type: 'Content-Type: application/json',
  };

  async createCustomer(
    fristname: string,
    lastname: string,
    email: string,
    asset_request_id: number,
  ) {
    const url = process.env.PAYSTACK_CREATE_CUSTOMER_URL;
    const data = {
      fristname,
      lastname,
      email,
      phone: '234902323422',
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async createVirtualAccount(
    customerId: number,
    lastname: string,
    asset_request_id: number,
  ) {
    const url = process.env.PAYSTACK_DEDICATED_ACCOUNT_URL;
    const data = {
      customer: customerId,
      preferred_bank: 'wema-bank',
      first_name: 'IE',
      last_name: lastname,
      phone: '234902323422',
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async verifyTransaction(reference: string) {
    const url = process.env.PAYSTACK_VERIFY_TRANSACTION_URL;
    const data = {
      reference,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async createPaymentLink(
    email: string,
    amount: string,
    reference: string,
    metadata: {},
  ) {
    const url = process.env.PAYSTACK_INITIALIZE_TRANSACTION_URL;
    const data = {
      email,
      amount,
      reference,
      metadata,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async directDebit(
    email: string,
    amount: string,
    authorization_code: string,
    metadata: {},
  ) {
    const url = process.env.PAYSTACK_DIRECT_DEBIT_URL;
    const data = {
      email,
      amount,
      authorization_code,
      metadata,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async partialDebit(
    email: string,
    amount: string,
    authorization_code: string,
    metadata: {},
  ) {
    const url = process.env.PAYSTACK_PARTIAL_DEBIT_URL;
    const data = {
      email,
      amount,
      authorization_code,
      metadata,
      currency: 'NGN',
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async resolveAccount(bank_code: string, account_number: string) {
    const url = process.env.PAYSTACK_RESOLVE_ACCOUNT_URL;
    const data = {
      bank_code,
      account_number,
    };

    const response = await this.httpClient.Get(url, {
      params: data,
      headers: this.headers,
    });

    if (response.data) {
      return response.data;
    }

    response;
  }

  async getAllBanks() {
    try {
      const path = require('path');

      const fs = require('fs');

      const filePath = path.join(
        __dirname,
        '../../../../src/common/stubs/banks.json',
      );
      const fileContents = fs.readFileSync(filePath, 'utf-8');
      const banks = JSON.parse(fileContents);

      return {
        data: banks.data,
        message: 'Fetched Successfully',
      };
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }
}
