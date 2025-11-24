import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getWelcomeMessage(): string {
    return 'Welcome to Yusuf\'s sample nestapp';
  }

  getPersonalizedWelcomeMessage(name: string): string {
    return `Welcome to Yusuf's sample nestapp, ${name}!`;
  }
}
