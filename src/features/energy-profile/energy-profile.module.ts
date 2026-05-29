import { Module } from '@nestjs/common';
import { EnergyProfileService } from './energy-profile.service';
import { EnergyProfileController } from './energy-profile.controller';

@Module({
  controllers: [EnergyProfileController],
  providers: [EnergyProfileService],
})
export class EnergyProfileModule {}
