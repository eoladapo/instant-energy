import { Module } from '@nestjs/common';
import { AssetLoansService } from './asset-loans.service';
import { AssetLoansController } from './asset-loans.controller';
import { AssetLoanTableService } from './asset-loans-table.service';
import { UntappedLoansTableService } from './untapped-loans.service';

@Module({
  controllers: [AssetLoansController],
  providers: [
    AssetLoansService,
    AssetLoanTableService,
    UntappedLoansTableService,
  ],
})
export class AssetLoansModule {}
