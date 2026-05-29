import { Module } from '@nestjs/common';
import { AdminService } from './admin.service';
import { AdminController } from './admin.controller';
import { AdminTableService } from './adminTable.service';
import { AdminRoleService } from './adminrole.service';

@Module({
  controllers: [AdminController],
  providers: [AdminService, AdminTableService, AdminRoleService],
  exports: [AdminService],
})
export class AdminModule {}
