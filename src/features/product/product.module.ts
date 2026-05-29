import { Module } from '@nestjs/common';
import { ProductService } from './product.service';
import { ProductController } from './product.controller';
import { ProductTableService } from './product-table.service';

@Module({
  controllers: [ProductController],
  providers: [ProductService, ProductTableService],
})
export class ProductModule {}
