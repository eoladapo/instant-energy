import { MiddlewareConsumer, Module, NestModule } from '@nestjs/common';
import { AppService } from './app.service';
import { AuthModule } from './features/auth/auth.module';
import { PrismaModule } from 'prisma/prisma.module';
import { OtpModule } from './features/otp/otp.module';
import { EmailModule } from './features/email/email.module';
import { OnboardingModule } from './features/onboarding/onboarding.module';
import { RepositoryModule } from './prisma-repositories/repository.module';
import { MailerModule } from '@nestjs-modules/mailer';
import { HandlebarsAdapter } from '@nestjs-modules/mailer/dist/adapters/handlebars.adapter';
import { MerchantModule } from './features/merchant/merchant.module';
import { AdminModule } from './features/admin/admin.module';
import { UserModule } from './features/user/user.module';
import { AssetRequestModule } from './features/asset-request/asset-request.module';
import { ProductModule } from './features/product/product.module';
import { MonitoringModule } from './features/monitoring/monitoring.module';
import { BillPaymentsModule } from './features/bill-payments/bill-payments.module';
import { PaymentsModule } from './features/payments/payments.module';
import { AssetLoansModule } from './features/asset-loans/asset-loans.module';
import { CloudinaryModule } from './third-party/cloudinary/cloudinary.module';
import { RevokedTokenMiddleware } from './common/middleware/access-token.middleware';
import { EnergyProfileModule } from './features/energy-profile/energy-profile.module';
import { AppController } from './app.controller';
import { HelperModule } from './helpers/helper.module';
import { PagaModule } from './third-party/paga/paga.module';
import { PaystackModule } from './third-party/paystack/paystack.module';
import { SparkMeterModule } from './third-party/spark-meter/spark-meter.module';
import { UserBalanceModule } from './features/user/userbalance.module';
import { PusherModule } from './third-party/pusher/pusher.module';
import { FirebaseModule } from './third-party/firebase/firebase.module';
import { ExploreModule } from './features/explore/explore.module';
import { NotificationsModule } from './features/notifications/notifications.module';
import { ActivityLogModule } from './features/activity-log/activity-log.module';

@Module({
  imports: [
    AuthModule,
    PrismaModule,
    OtpModule,
    EmailModule,
    OnboardingModule,
    RepositoryModule,
    MailerModule.forRoot({
      transport: {
        host: 'smtp-relay.brevo.com',
        port: 465,
        secure: true,
        auth: {
          user: process.env.MAIL_USERNAME,
          pass: process.env.MAIL_PASSWORD,
        },
      },
      defaults: {
        from: process.env.MAIL_FROM_NAME,
      },
      template: {
        dir: process.cwd() + '/src/email-templates',
        adapter: new HandlebarsAdapter(),
        options: {
          strict: true,
        },
      },
    }),
    MerchantModule,
    AdminModule,
    UserModule,
    AssetRequestModule,
    ProductModule,
    MonitoringModule,
    BillPaymentsModule,
    PaymentsModule,
    AssetLoansModule,
    CloudinaryModule,
    EnergyProfileModule,
    HelperModule,
    PagaModule,
    PaystackModule,
    SparkMeterModule,
    UserBalanceModule,
    PusherModule,
    FirebaseModule,
    ExploreModule,
    NotificationsModule,
    ActivityLogModule,
  ],
  providers: [AppService],
  controllers: [AppController],
})
export class AppModule implements NestModule {
  configure(consumer: MiddlewareConsumer) {
    consumer
      .apply(RevokedTokenMiddleware)
      .exclude(
        '/v1',
        '/v1/upload/single',
        '/v1/paystack/webhook',
        '/v1/paystack/resolve-account',
        '/v1/paystack/get-banks',
        '/v1/upload/multiple',
        '/v1/auth/user/signin',
        '/v1/auth/admin/signin',
        '/v1/auth/merchant/signin',
        '/v1/otp/user/verify',
        '/v1/otp/admin/verify',
        '/v1/otp/user/resend',
        '/v1/otp/admin/resend',
        '/v1/otp/merchant/verify',
        '/v1/otp/merchant/resend',
        'v1/onboarding/user',
        '/v1/onboarding/merchant',
        '/v1/bill-payments/get-billers',
        '/v1/asset-loans/untapped/get-all',
        '/v1/admin/password-reset/code',
        '/v1/admin/password-reset/change',
        '/v1/activity-log/get/:type',
        '/v1/setup',
        '/v1/admin/create',
        '/v1/user/reset-pin-code',
        '/v1/user/reset-pin',
      )
      .forRoutes('*');
  }
}
