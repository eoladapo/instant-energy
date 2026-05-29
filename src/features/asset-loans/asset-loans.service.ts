import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaAssetLoanRepository } from 'src/prisma-repositories/assetloan.repo';

@Injectable()
export class AssetLoansService {
  constructor(private assetLoanRepo: PrismaAssetLoanRepository) {}

  async getAssetLoanById(id: number) {
    const asset_loan = await this.assetLoanRepo.findById(Number(id));

    if (!asset_loan) {
      throw new BadRequestException('Asset Loan Id does not exist');
    }

    return {
      data: asset_loan,
      message: 'Asset Loan Fetched Successfully',
    };
  }

  async getAssetLoans(user_id: number) {
    const asset_loans = await this.assetLoanRepo.findAllForUser(user_id);

    return {
      data: asset_loans,
      message: 'Asset Loan Fetched Successfully',
    };
  }
}
