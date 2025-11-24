import { Controller, Get, Param } from '@nestjs/common';
import { AppService } from './app.service';

@Controller()
export class AppController {
  constructor(private readonly appService: AppService) {}

  @Get()
  getWelcomeMessage(): string {
    return this.appService.getWelcomeMessage();
  }

  @Get(':name')
  getPersonalizedWelcomeMessage(@Param('name') name: string): string {
    return this.appService.getPersonalizedWelcomeMessage(name);
  }
}
