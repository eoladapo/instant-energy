import { Module } from '@nestjs/common';
import { BillPaymentsService } from './bill-payments.service';
import { BillPaymentsController } from './bill-payments.controller';
import { PagaModule } from 'src/third-party/paga/paga.module';

@Module({
  imports: [PagaModule],
  controllers: [BillPaymentsController],
  providers: [BillPaymentsService],
})
export class BillPaymentsModule {}
