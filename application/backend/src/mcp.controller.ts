// mcp.controller.ts
import { Controller, Delete, Get, Post, Req, Res } from '@nestjs/common';
import { McpService } from './mcp/mcp.service';
import type { Request, Response } from 'express';

@Controller('mcp')
export class McpController {
  constructor(private readonly mcpService: McpService) {}

  @Post()
  async post(@Req() req: Request, @Res() res: Response) {
    await this.mcpService.handleRequest(req, res);
  }

  @Get()
  async get(@Req() req: Request, @Res() res: Response) {
    await this.mcpService.handleRequest(req, res);
  }

  @Delete()
  async delete(@Req() req: Request, @Res() res: Response) {
    await this.mcpService.handleRequest(req, res);
  }
}
