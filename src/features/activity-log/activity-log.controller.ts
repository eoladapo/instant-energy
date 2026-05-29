import { Controller, Get, Param } from '@nestjs/common';
import { ActivityLogService } from './activity-log.service';
import { ApiParam, ApiTags } from '@nestjs/swagger';

@ApiTags('Activity Log')
@Controller({
  path: 'activity-log',
  version: '1',
})
export class ActivityLogController {
  constructor(private readonly activityLogService: ActivityLogService) {}

  @Get('get/:type')
  @ApiParam({
    name: 'type',
    required: true,
    description:
      'The type of activity logs to retrieve (e.g., "admin" or "merchant")',
    type: String,
  })
  async getActivityLogs(@Param('type') type: string) {
    // Call the service to get the activity logs based on the type
    const logs = await this.activityLogService.getActivityLogs(type);
    return logs;
  }
}
