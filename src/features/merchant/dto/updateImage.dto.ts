import { IsString, validateSync } from 'class-validator';

export class ChangeMerchantImageDto {
  @IsString()
  merchantLogo: string; // URL or path to the new image

  constructor(data: Partial<ChangeMerchantImageDto>) {
    Object.assign(this, data);
  }

  validate(): string | null {
    const errors = validateSync(this);
    if (errors.length > 0) {
      return Object.values(errors[0].constraints)[0];
    }
    return null;
  }
}
