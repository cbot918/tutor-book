import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { McpController } from './mcp.controller';
import { AppService } from './app.service';
import { McpService } from './mcp/mcp.service';

@Module({
  imports: [],
  controllers: [AppController, McpController],
  providers: [AppService, McpService],
})
export class AppModule {}
