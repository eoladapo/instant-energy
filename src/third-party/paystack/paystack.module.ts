import { Inject, Module, Type } from '@nestjs/common';
import { PaystackService } from './paystack.service';
import { BullModule } from '@nestjs/bull';
import { PaystackWebhookService } from './webhook_service/paystack-webhook.service';
import { VirtualAccountProcessor } from './virtual-account.processor';
import { VirtualAccountService } from './virtual-account.service';
import { WebhookHandlerRegistry } from './webhook_service/WebhookHandlerRegistry';
import { ChargeSuccessfulHandler } from './webhook_service/eventhandlers/charge-success.handler';
import { WebhookHandler } from './webhook_service/interface/webhook-handler.interface';
import { PaystackController } from './paystack.controller';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import { UserbalancehandlerService } from 'src/features/user/userbalance.service';
import { PrismaPaymentRepository } from 'src/prisma-repositories/payment.repo';
import { PrismaRepaymentRepository } from 'src/prisma-repositories/repayment.repo';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';
import { TransactionHelper } from 'src/helpers/transaction.helper';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { PrismaCardsRepository } from 'src/prisma-repositories/cards.repo';
import { RepaymentHelper } from 'src/helpers/repayment.helper';

@Module({
  imports: [
    BullModule.registerQueue({
      name: 'virtual-account',
      redis: {
        host: 'localhost',
        port: 6379,
      },
    }),
  ],
  providers: [
    PaystackService,
    PaystackWebhookService,
    VirtualAccountProcessor,
    VirtualAccountService,
    WebhookHandlerRegistry,
    ChargeSuccessfulHandler,
    RepaymentHelper,
    {
      provide: 'CHARGE_HANDLER',
      useExisting: ChargeSuccessfulHandler,
    },
  ],
  controllers: [PaystackController],
  exports: [PaystackService, VirtualAccountService],
})
export class PaystackModule {
  constructor(
    private readonly handlerRegistry: WebhookHandlerRegistry,
    private readonly assetRequestRepo: PrismaAssetRequestRepository,
    private readonly userBalanceHandler: UserbalancehandlerService,
    private readonly paymentRepo: PrismaPaymentRepository,
    private readonly repaymentRepo: PrismaRepaymentRepository,
    private readonly assetLoanRepo: PrismaAssetLoanRepository,
    private readonly transactionHelper: TransactionHelper,
    private readonly userRepo: PrismaUserRepository,
    private readonly cardRepo: PrismaCardsRepository,
    private readonly repaymentHelper: RepaymentHelper,
  ) {
    this.handlerRegistry.registerHandler(
      'charge.success',
      new ChargeSuccessfulHandler(
        assetRequestRepo,
        userBalanceHandler,
        paymentRepo,
        repaymentRepo,
        assetLoanRepo,
        transactionHelper,
        userRepo,
        cardRepo,
        repaymentHelper,
      ),
    );
  }
}
