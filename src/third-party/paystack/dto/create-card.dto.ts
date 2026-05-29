// create-card.dto.ts
import { IsNotEmpty, IsOptional } from 'class-validator';

export class CreateCardDto {
  @IsNotEmpty()
  authorization_code: string;

  @IsNotEmpty()
  last4: string;

  @IsOptional()
  type?: string;

  @IsOptional()
  exp_month?: string;

  @IsOptional()
  exp_year?: string;

  @IsNotEmpty()
  bank: string;

  @IsNotEmpty()
  reference: string;
}
