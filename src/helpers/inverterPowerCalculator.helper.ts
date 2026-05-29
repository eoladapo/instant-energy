import { Injectable } from '@nestjs/common';

@Injectable()
export class InverterCalculator {
  private readonly efficiencyFactor: number;

  constructor(efficiencyFactor: number) {
    this.efficiencyFactor = efficiencyFactor;
  }

  calculateInverterPowerRating(
    totalAddedWatts: number,
    peakPowerDemands: number[] = [],
  ): number {
    const maxPowerDemand = this.calculateMaxPowerDemand(
      totalAddedWatts,
      peakPowerDemands,
    );
    const safePowerDemand = this.applyEfficiencyFactor(maxPowerDemand);
    const inverterPowerRating =
      this.roundToNearestMultipleOf100(safePowerDemand);

    // Convert the result from watts to kilowatts
    const inverterPowerRatingInKilowatts = inverterPowerRating / 1000;

    return inverterPowerRatingInKilowatts;
  }

  private calculateMaxPowerDemand(
    totalAddedWatts: number,
    peakPowerDemands: number[],
  ): number {
    const maxPeakPowerDemand = Math.max(...peakPowerDemands, 0);
    return totalAddedWatts + maxPeakPowerDemand;
  }

  private applyEfficiencyFactor(maxPowerDemand: number): number {
    return maxPowerDemand * this.efficiencyFactor;
  }

  private roundToNearestMultipleOf100(value: number): number {
    return Math.ceil(value / 100) * 100;
  }
}
