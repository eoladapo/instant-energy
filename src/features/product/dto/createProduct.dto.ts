import { ApiProperty } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import {
  IsArray,
  IsBoolean,
  IsNotEmpty,
  IsNumber,
  IsObject,
  IsOptional,
  IsString,
  IsUrl,
  MaxLength,
  Min,
  MinLength,
  ValidateNested,
  validateSync,
} from 'class-validator';

type Image = {
  main: string;
  thumbnails: string[];
};

export class CreateSolarInverterDto {
  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  brand: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  description: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  @MinLength(2)
  @MaxLength(50)
  model: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  powerRating: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @IsOptional()
  inverterCapacityWh: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  durability: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  voltage: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @IsOptional()
  efficiency?: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  outputVoltage: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  maxCurrent: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  batteryVoltage: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  maxSolarPanelPower: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  weight: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  dimensions: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  displayType: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsString()
  communication: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(1)
  warrantyPeriod: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsUrl()
  @IsOptional()
  productFile: string;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  unitPrice: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  installationFee: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  maintenanceFee: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsNumber()
  @Min(0)
  deliveryFee: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  mppt: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  modbusTelemetry: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  loadShedding: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  modbusAccessibility: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  smartMonitoring: boolean;

  @ApiProperty()
  @IsNotEmpty()
  @IsBoolean()
  batteryBackup: boolean;

  @ApiProperty()
  @IsNotEmpty()
  title: string;

  @ApiProperty()
  @IsNotEmpty()
  width: number;

  @ApiProperty()
  @IsNotEmpty()
  length: number;

  @ApiProperty()
  @IsNotEmpty()
  depth: number;

  @ApiProperty()
  @IsNotEmpty()
  @IsObject()
  images: Image;

  constructor(data: Partial<CreateSolarInverterDto>) {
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
