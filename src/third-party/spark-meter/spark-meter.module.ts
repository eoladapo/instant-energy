import { Module } from '@nestjs/common';
import { SparkMeterService } from './spark-meter.service';

@Module({
  providers: [SparkMeterService],
})
export class SparkMeterModule {}
