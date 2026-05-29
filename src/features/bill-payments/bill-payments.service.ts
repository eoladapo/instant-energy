import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaEMeterRepository } from 'src/prisma-repositories/emeter.repo';
import { PagaService } from 'src/third-party/paga/paga.service';
import { UserbalancehandlerService } from '../user/userbalance.service';
import { TransactionHelper } from 'src/helpers/transaction.helper';
import { PrismaPaymentRepository } from 'src/prisma-repositories/payment.repo';

@Injectable()
export class BillPaymentsService {
  constructor(
    private billerService: PagaService,
    private eMeterRepo: PrismaEMeterRepository,
    private userBalanceHandler: UserbalancehandlerService,
    private transactionHelper: TransactionHelper,
    private readonly paymentRepo: PrismaPaymentRepository,
  ) {}

  async getBillers() {
    try {
      const path = require('path');

      const fs = require('fs');

      const filePath = path.join(
        __dirname,
        '../../../../src/common/stubs/billers.json',
      );
      const fileContents = fs.readFileSync(filePath, 'utf-8');
      const billers = JSON.parse(fileContents);

      return {
        message: 'Billers Fetched Successfully',
        data: billers,
      };
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }

  async resolveMeter(data: any) {
    const { meter_number, biller_id, service_code } = data;

    const resolve = await this.billerService.validateCustomer(
      biller_id,
      meter_number,
      service_code,
    );

    if (resolve.data.responseCode == 0) {
      return {
        message: 'Meter Resolved Successfully',
        data: resolve.data,
      };
    }

    throw new BadRequestException('Could not resolve meter');
  }

  async addMeter(data: any, user_id: number) {
    const {
      meter_number,
      biller_id,
      service_code,
      type,
      distributor,
      nickname,
      address,
      name,
    } = data;

    // const findMeter = await this.eMeterRepo.getMeterByNumber(meter_number)

    // if(findMeter) throw new BadRequestException("Meter Already Exist");

    const saveMeter = await this.eMeterRepo.createMeter({
      meter_number,
      biller_id,
      service_code,
      type,
      distributor,
      user: { connect: { id: user_id } },
      nickname,
      address,
      name,
    });

    return {
      message: 'Meter Added Successfully',
      data: saveMeter,
    };
  }

  async getAllUserMeter(user_id: number) {
    const getMeters = await this.eMeterRepo.getMetersByUserId(user_id);

    return {
      message: 'Meter Fetched Successfully',
      data: getMeters,
    };
  }

  async rechargeMeter(data: any, user_id: number) {
    const { meter_number, amount, service_charge } = data;

    const findMeter = await this.eMeterRepo.getMeterByNumber(
      meter_number,
      Number(user_id),
    );

    if (!findMeter) throw new BadRequestException('Meter Does Not Exist');

    const reference = await this.transactionHelper.generateUniqueReference(10);
    //TODO Sort schedule
    const currentDate = new Date();

    const initatePayment = await this.paymentRepo.createPaymentForUser(
      {
        payment_ref: reference,
        amount_paid: amount,
        payment_status: 'pending',
        payment_category: 'bill',
        payment_type: 'debit',
        meter_number,
        // is_scheduled: data.is_scheduled ? data.is_scheduled : false,
        commission: service_charge,
        biller: findMeter.distributor,
        date_paid: currentDate,
      },
      user_id,
    );

    const getToken = await this.billerService.makePayment(
      findMeter.biller_id,
      meter_number,
      findMeter.service_code,
      amount,
      reference,
    );

    if (getToken.data.responseCode == 0) {
      await this.userBalanceHandler.checkIfUserHasEnoughBalance(
        amount,
        user_id,
      );

      await this.userBalanceHandler.debitUserBalance({
        userId: user_id,
        amount: amount,
      });

      const confirmStatus = await this.billerService.checkTransactionStatus(
        reference,
      );

      console.log(confirmStatus);

      const completePayment = await this.paymentRepo.updatePayment(
        initatePayment.id,
        {
          energy_token: getToken.data.additionalProperties.token,
          energy_unit: getToken.data.additionalProperties.units,
          payment_status: 'successful',
        },
      );

      return {
        message: getToken.data.message,
        data: completePayment,
      };
    }

    throw new BadRequestException('Some went wrong, please contact support');
  }
}
