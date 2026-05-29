import { Global, Module } from '@nestjs/common';
import { PrismaUserRepository } from './user.repo';
import { PrismaOtpRepository } from './otp.repo';
import { PrismaAdminRepository } from './admin.repo';
import { PrismaMerchantRepository } from './merchant.repo';
import { PrismaAdminTokenRepository } from './admintokens.repo';
import { PrismaMerchantTokenRepository } from './merchantTokens.repo';
import { PrismaUserTokenRepository } from './usertokens.repo';
import { PrismaEnergyProfileRepository } from './energy-profile.repo';
import { PrismaApplianceRepository } from './appliance.repo';
import { PrismaSolarInverterRepository } from './solarinverter.repo';
import { PrismaAssetLoanRepository } from './assetloan.repo';
import { PrismaRepaymentRepository } from './repayment.repo';
import { PrismaAssetRequestRepository } from './assetrequest.repo';
import { PrismaPaymentRepository } from './payment.repo';
import { PrismaCardsRepository } from './cards.repo';
import { PrismaEMeterRepository } from './emeter.repo';
import { PrismaAdminRoleRepository } from './adminrole.repo';

@Global()
@Module({
  providers: [
    PrismaUserRepository,
    PrismaOtpRepository,
    PrismaAdminRepository,
    PrismaMerchantRepository,
    PrismaAdminTokenRepository,
    PrismaMerchantTokenRepository,
    PrismaUserTokenRepository,
    PrismaEnergyProfileRepository,
    PrismaApplianceRepository,
    PrismaSolarInverterRepository,
    PrismaAssetLoanRepository,
    PrismaRepaymentRepository,
    PrismaAssetRequestRepository,
    PrismaPaymentRepository,
    PrismaCardsRepository,
    PrismaEMeterRepository,
    PrismaAdminRoleRepository,
  ],
  exports: [
    PrismaUserRepository,
    PrismaOtpRepository,
    PrismaAdminRepository,
    PrismaMerchantRepository,
    PrismaAdminTokenRepository,
    PrismaMerchantTokenRepository,
    PrismaUserTokenRepository,
    PrismaEnergyProfileRepository,
    PrismaApplianceRepository,
    PrismaSolarInverterRepository,
    PrismaAssetLoanRepository,
    PrismaRepaymentRepository,
    PrismaAssetRequestRepository,
    PrismaPaymentRepository,
    PrismaCardsRepository,
    PrismaEMeterRepository,
    PrismaAdminRoleRepository,
  ],
})
export class RepositoryModule {}
