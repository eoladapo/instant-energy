import { Module } from '@nestjs/common';
import { PaymentsService } from './payments.service';
import { PaymentsController } from './payments.controller';
import { PaymentTableService } from './payments-table.service';
import { RepaymentHelper } from 'src/helpers/repayment.helper';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import { UserbalancehandlerService } from '../user/userbalance.service';
import { PrismaRepaymentRepository } from 'src/prisma-repositories/repayment.repo';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';
import { TransactionHelper } from 'src/helpers/transaction.helper';

@Module({
  controllers: [PaymentsController],
  providers: [
    PaymentsService,
    PaymentTableService,
    RepaymentHelper,
    PrismaAssetRequestRepository,
    UserbalancehandlerService,
    PrismaRepaymentRepository,
    PrismaAssetLoanRepository,
    TransactionHelper,
  ],
})
export class PaymentsModule {}
