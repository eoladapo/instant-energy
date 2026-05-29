import { BadRequestException, Injectable } from '@nestjs/common';
import { DtoValidator } from 'src/helpers/dtoValidator.helper';
import { PrismaAssetRequestRepository } from 'src/prisma-repositories/assetrequest.repo';
import { outrightBuyDto } from './dto/outrightBuy.dto';
import { leaseToOwnDto } from './dto/leaseToOwn.dto';
import { VirtualAccountService } from 'src/third-party/paystack/virtual-account.service';
import { PrismaUserRepository } from 'src/prisma-repositories/user.repo';
import { CreditCheckStatus } from '@prisma/client';

@Injectable()
export class AssetRequestService {
  constructor(
    private readonly assetRequestRepo: PrismaAssetRequestRepository,
    private dtoValidator: DtoValidator,
    private virtualAccountService: VirtualAccountService,
    private userRepo: PrismaUserRepository,
  ) {}

  async createAssetRequest(data: any, user_id: number) {
    const { payment_plan } = data;

    data.user_id = user_id;

    switch (payment_plan) {
      case 'outright_buy':
        return await this.handleOutrightBuy(data);
      case 'lease_to_own':
        return await this.handleLeaseToOwn(data);
      default:
        throw new BadRequestException('Unrecognized Payment Plan');
    }
  }

  async getUserRequestList(user_id: number) {
    return await this.assetRequestRepo.findAssetRequestByUserId(user_id);
  }

  async getSingleRequest(id: number) {
    const asset_request = await this.assetRequestRepo.getAssetRequestById(id);

    if (!asset_request) {
      throw new BadRequestException('Asset Request does not exist');
    }

    return asset_request;
  }

  async getSingleRequestForAdmin(id: number) {
    const asset_request = await this.assetRequestRepo.getRequestById(id);

    if (!asset_request) {
      throw new BadRequestException('Asset Request does not exist');
    }

    return asset_request;
  }

  async toggleCreditCheckStatus(id: number, status: CreditCheckStatus) {
    const asset_request = await this.assetRequestRepo.findAssetRequestById(id);

    if (!asset_request) {
      throw new BadRequestException('Asset Request does not exist');
    }

    const creditCheck = await this.assetRequestRepo.updateAssetRequest(id, {
      credit_check_status: status,
    });

    return {
      message: 'Status Updated Successfully',
      data: creditCheck,
    };
  }

  async leaseToOwnPayment(data: any, user_id: number) {
    const { address, request_id } = data;

    const findAssetRequest = await this.assetRequestRepo.findAssetRequestById(
      request_id,
    );

    if (
      findAssetRequest &&
      findAssetRequest.credit_check_status == 'APPROVED' &&
      findAssetRequest.user_id == user_id
    ) {
      const findUser = await this.userRepo.findUserByAny(user_id);

      const updateRequest = await this.assetRequestRepo.updateAssetRequest(
        findAssetRequest.id,
        {
          installation_address: address,
        },
      );
      await this.virtualAccountService.createVirtualAccount(
        findUser.firstname,
        findUser.lastname,
        findUser.email,
        findAssetRequest.id,
      );

      return updateRequest;
    }

    throw new BadRequestException('Request For Payment Not Approved');
  }

  async getAssetRequestTotalAmount(asset_requestId: string) {
    const asset = await this.assetRequestRepo.getAssetRequestTotalAmount(
      asset_requestId,
    );
    if (!asset) {
      throw new BadRequestException('Asset Request does not exist');
    }
    return asset;
  }

  private async handleOutrightBuy(data: outrightBuyDto) {
    await this.dtoValidator.validateDto(data, outrightBuyDto);

    const findUser = await this.userRepo.findUserByAny(data.user_id);

    const createAssetRequest =
      await this.assetRequestRepo.createAssetRequestOutright(data);

    await this.virtualAccountService.createVirtualAccount(
      findUser.firstname,
      findUser.lastname,
      findUser.email,
      createAssetRequest.id,
    );

    //send Automated Email

    return createAssetRequest;
  }

  private async handleLeaseToOwn(data: leaseToOwnDto) {
    await this.dtoValidator.validateDto(data, leaseToOwnDto);

    (data.additional_info_status = 'SENT'),
      (data.credit_check_status = 'PENDING');

    //send Automated Email

    return await this.assetRequestRepo.createAssetRequestLease(data);
  }
}
