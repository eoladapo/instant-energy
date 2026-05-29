import { Injectable } from '@nestjs/common';
import { PaginateFunction, paginator } from 'prisma/paginator';
import { PrismaSolarInverterRepository } from 'src/prisma-repositories/solarinverter.repo';

@Injectable()
export class ProductTableService {
  constructor(private productRepo: PrismaSolarInverterRepository) {}

  async getAllProducts(merchantId: number | null, data: any) {
    // Extract data from the request payload
    const { search_term, page_number, start_date, end_date, page_size, type } =
      data;
    const pageSize = page_size ?? 10;
    const startDate = new Date(start_date);
    startDate.setHours(0, 0, 0, 0); // set time to 00:00:00.000
    const endDate = new Date(end_date);
    endDate.setHours(23, 59, 59, 999); // set time to 23:59:59.999
    const startDateISOString = startDate.toISOString();
    const endDateISOString = endDate.toISOString();

    // Fetch various statistics about products
    const [
      totalProducts,
      totalActiveProducts,
      totalPendingProducts,
      totalDeclinedProducts,
      products,
    ] = await Promise.all([
      this.countTotalProducts(merchantId, type),
      this.countTotalProducts(merchantId, type, 'active'),
      this.countTotalProducts(merchantId, type, 'pending'),
      this.countTotalProducts(merchantId, type, 'declined'),
      this.fetchAllProducts(
        merchantId,
        type,
        startDateISOString,
        endDateISOString,
        search_term,
        page_number,
        pageSize,
      ),
    ]);

    // Return the data
    return {
      data: products.data,
      meta: products.meta,
      total_products: totalProducts,
      total_active_products: totalActiveProducts,
      total_pending_products: totalPendingProducts,
      total_declined_products: totalDeclinedProducts,
      message: 'Products Fetched Successfully',
    };
  }

  private async countTotalProducts(
    merchantId: number | null,
    type: string | null,
    status?: string,
  ) {
    const where = await this.buildWhereClause(merchantId, type, status);
    return await this.productRepo.count({ where });
  }

  private async fetchAllProducts(
    merchantId: number | null,
    type: string | null,
    startDate: string,
    endDate: string,
    searchTerm: string,
    pageNumber: number,
    pageSize: number,
  ) {
    const where = await this.buildWhereClause(merchantId, type);
    const paginate: PaginateFunction = paginator({ perPage: pageSize });

    console.log(where);
    return await paginate(
      this.productRepo,
      {
        where: {
          ...where,
          AND: [
            { createdAt: { lte: endDate } },
            { createdAt: { gte: startDate } },
          ],
          // OR: [{ brand: { contains: searchTerm?.toString(), mode: 'insensitive' } },
          // { model: { contains: searchTerm?.toString(), mode: 'insensitive' } }
          // ],
        },
        orderBy: { id: 'desc' },
      },
      { page: pageNumber, perPage: pageSize },
    );
  }

  private buildWhereClause(
    merchantId: number | null,
    type: string | null,
    status?: string,
  ) {
    const where: any = {};
    if (merchantId != null) {
      where.merchantId = merchantId;
    }
    if (type != null) {
      where.status = type;
    }
    if (status != null) {
      where.status = status;
    }
    return where;
  }
}
