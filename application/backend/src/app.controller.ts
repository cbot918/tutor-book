import { Controller, Get } from '@nestjs/common';
import { AppService } from './app.service';
import { McpService } from './mcp/mcp.service';
@Controller("/")
export class AppController {
  constructor(
    private readonly appService: AppService,
    private readonly mcpService: McpService
  ) {}

  @Get("/hello")
  getHello(): string {
    return this.appService.getHello();
  }

  // @Get("/mcp")
  // getMcp(): string {
  //   return 'Hello MCP!';
  // }
}
