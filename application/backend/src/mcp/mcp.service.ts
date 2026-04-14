// mcp.service.ts
import { Injectable } from '@nestjs/common';
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StreamableHTTPServerTransport } from '@modelcontextprotocol/sdk/server/streamableHttp.js';
import { CallToolRequestSchema, ListToolsRequestSchema } from '@modelcontextprotocol/sdk/types.js';
import { Response, Request } from 'express';

@Injectable()
export class McpService {
  private buildServer(): Server {
    const server = new Server(
      { name: 'nestjs-mcp-sse-server', version: '1.0.0' },
      { capabilities: { tools: {} } }
    );

    server.setRequestHandler(ListToolsRequestSchema, async () => ({
      tools: [{
        name: 'get_time',
        description: '獲取伺服器當前時間',
        inputSchema: { type: 'object', properties: {} }
      }],
    }));

    server.setRequestHandler(CallToolRequestSchema, async (request) => {
      if (request.params.name === 'get_time') {
        console.log("mcp 測試")
        return {
          content: [{ type: 'text', text: new Date().toISOString() }],
        };
      }
      throw new Error('Tool not found');
    });

    return server;
  }

  async handleRequest(req: Request, res: Response) {
    const transport = new StreamableHTTPServerTransport({
      sessionIdGenerator: undefined, // stateless mode
    });
    const server = this.buildServer();
    await server.connect(transport);
    await transport.handleRequest(req, res, req.body);
    await server.close();
  }
}
