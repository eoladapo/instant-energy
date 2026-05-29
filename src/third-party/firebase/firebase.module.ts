import { Module } from '@nestjs/common';
import { FirebaseService } from './firebase.service';
import { FirebaseController } from './firebase.controller';
import { UserModule } from 'src/features/user/user.module';
import { BullModule } from '@nestjs/bull';

@Module({
  imports: [
    UserModule,
    BullModule.registerQueue({
      name: 'firebase',
      redis: {
        host: 'localhost',
        port: 6379,
      },
    }),
  ],
  controllers: [FirebaseController],
  providers: [FirebaseService],
  exports: [FirebaseService],
})
export class FirebaseModule {}
