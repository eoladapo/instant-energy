import { BadRequestException, Injectable } from '@nestjs/common';
import { kycStep, merchantRegStep, userRegStep } from '@prisma/client';
import { PrismaMerchantRepository } from 'src/prisma-repositories/merchant.repo';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';

@Injectable()
export class OnboardingHelper {
  constructor(
    private userRepo: PrismaUserRepository,
    private merchantRepo: PrismaMerchantRepository,
  ) {}

  async checkUserStep(
    email: string,
    incomingStep: userRegStep,
  ): Promise<userRegStep | undefined> {
    const user = await this.userRepo.findUserByAny(email);

    if (user) {
      const currentStep = user.regStep;

      if (currentStep === userRegStep.completed) {
        // User has already completed the onboarding
        throw new BadRequestException({
          message: 'User has already completed the onboarding',
        });
      }

      // Convert enum values to array and get the index of each step
      const steps = Object.values(userRegStep);
      const currentStepIndex = steps.indexOf(currentStep);
      const incomingStepIndex = steps.indexOf(incomingStep);

      if (incomingStepIndex < currentStepIndex) {
        // User is trying to go back to a previous step
        throw new BadRequestException({
          message: 'This Step has been completed, proceed to next',
          data: {
            currentStep,
          },
        });
      }

      if (incomingStepIndex > currentStepIndex + 1) {
        // User is trying to skip steps
        throw new BadRequestException({
          message: 'Invalid step. Please follow the onboarding sequence.',
          data: {
            currentStep,
          },
        });
      }

      // If all checks pass, return the next step
      return incomingStep === userRegStep.completed
        ? currentStep
        : steps[currentStepIndex + 1];
    }
  }

  async checkMerchantStep(
    email: string,
    incomingStep: merchantRegStep,
  ): Promise<merchantRegStep | undefined> {
    const merchant = await this.merchantRepo.findMerchantByAny(email);

    if (merchant) {
      const currentStep = merchant.regStep;

      if (currentStep === merchantRegStep.completed) {
        // User has already completed the onboarding
        throw new BadRequestException({
          message: 'Merchant has already completed the onboarding',
        });
      }

      // Convert enum values to array and get the index of each step
      const steps = Object.values(merchantRegStep);
      const currentStepIndex = steps.indexOf(currentStep);
      const incomingStepIndex = steps.indexOf(incomingStep);

      if (incomingStepIndex < currentStepIndex) {
        // User is trying to go back to a previous step
        throw new BadRequestException({
          message: 'This Step has been completed, proceed to next',
          data: {
            currentStep,
          },
        });
      }

      if (incomingStepIndex > currentStepIndex + 1) {
        // User is trying to skip steps
        throw new BadRequestException({
          message: 'Invalid step. Please follow the onboarding sequence.',
          data: {
            currentStep,
          },
        });
      }

      // If all checks pass, return the next step
      return incomingStep === merchantRegStep.completed
        ? currentStep
        : steps[currentStepIndex + 1];
    }
  }

  async checkMerchantKycStep(
    email: string,
    incomingStep: kycStep,
  ): Promise<kycStep | undefined> {
    const merchant = await this.merchantRepo.findMerchantByAny(email);

    if (merchant) {
      const currentStep = merchant.kycStep;

      if (currentStep === merchantRegStep.completed) {
        // User has already completed the onboarding
        throw new BadRequestException({
          message: 'Merchant has already completed the kyc',
        });
      }

      // Convert enum values to array and get the index of each step
      const steps = Object.values(kycStep);
      const currentStepIndex = steps.indexOf(currentStep);
      const incomingStepIndex = steps.indexOf(incomingStep);

      if (incomingStepIndex < currentStepIndex) {
        // User is trying to go back to a previous step
        throw new BadRequestException({
          message: 'This Step has been completed, proceed to next',
          data: {
            currentStep,
          },
        });
      }

      if (incomingStepIndex > currentStepIndex + 1) {
        // User is trying to skip steps
        throw new BadRequestException({
          message: 'Invalid step. Please follow the onboarding sequence.',
          data: {
            currentStep,
          },
        });
      }

      // If all checks pass, return the next step
      return incomingStep === kycStep.completed
        ? currentStep
        : steps[currentStepIndex + 1];
    }
  }
}
