import { AuthGuard } from '@nestjs/passport';

export class MerchantGuard extends AuthGuard('merchant-jwt') {
  constructor() {
    super();
  }
}
