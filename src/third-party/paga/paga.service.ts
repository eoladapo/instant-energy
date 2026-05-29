import { Injectable } from '@nestjs/common';
import { AxiosHttpClient } from 'src/helpers/axioshttpclient.helper';
import * as crypto from 'crypto';
import { TransactionHelper } from 'src/helpers/transaction.helper';

@Injectable()
export class PagaService {
  constructor(
    private httpClient: AxiosHttpClient,
    private transactionHelper: TransactionHelper,
  ) {}

  private headers = {
    'Content-Type': 'application/json',
    principal: process.env.PAGA_PRINCIPAL,
    credentials: process.env.PAGA_CREDENTIALS,
    hash: '',
  };

  private async getHashKey(data: string) {
    return crypto
      .createHash('sha512')
      .update(data + process.env.PAGA_HASH_KEY, 'utf-8')
      .digest('hex');
  }

  async fetchBillers(): Promise<any> {
    const reference = await this.transactionHelper.generateUniqueReference(10);
    const hash = await this.getHashKey(reference);
    this.headers = {
      ...this.headers,
      hash: hash,
    };
    const url = process.env.PAGA_GET_MERCHANT_URL;
    const data = {
      referenceNumber: reference,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async fetchBillerServices(merchantId: string) {
    const reference = await this.transactionHelper.generateUniqueReference(10);
    const hash = await this.getHashKey(reference + merchantId);
    this.headers = {
      ...this.headers,
      hash: hash,
    };
    const url = process.env.PAGA_GET_MERCHANT_SERVICES_URL;
    const data = {
      referenceNumber: reference,
      merchantPublicId: merchantId,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }

  async validateCustomer(
    merchantId: string,
    customerServiceNumber: string,
    serviceCode: string,
  ) {
    const reference = await this.transactionHelper.generateUniqueReference(10);
    const hash = await this.getHashKey(
      reference + merchantId + customerServiceNumber + serviceCode,
    );
    this.headers = {
      ...this.headers,
      hash: hash,
    };
    const url = process.env.PAGA_VALIDATE_URL;
    const data = {
      referenceNumber: reference,
      merchantAccount: merchantId,
      merchantReferenceNumber: customerServiceNumber,
      merchantServiceProductCode: serviceCode,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    console.log(response);

    return response;
  }

  async makePayment(
    merchantId: string,
    customerServiceNumber: string,
    serviceCode: string,
    amount: number,
    reference: string,
  ) {
    const hash = await this.getHashKey(
      reference + amount + merchantId + customerServiceNumber,
    );
    this.headers = {
      ...this.headers,
      hash: hash,
    };
    const url = process.env.PAGA_MAKE_PAYMENT_URL;
    const data = {
      referenceNumber: reference,
      merchantAccount: merchantId,
      amount,
      merchantReferenceNumber: customerServiceNumber,
      merchantService: [serviceCode],
      currency: 'NGN',
      locale: 'NG',
    };

    console.log(data);

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    console.log(response);

    return response;
  }

  async checkTransactionStatus(reference: string) {
    const hash = await this.getHashKey(reference);
    this.headers = {
      ...this.headers,
      hash: hash,
    };
    const url = process.env.PAGA_GET_TRANSACTION_URL;
    const data = {
      referenceNumber: reference,
    };

    const response = await this.httpClient.Post(
      url,
      { headers: this.headers },
      data,
    );

    return response;
  }
}
