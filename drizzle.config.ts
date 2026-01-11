import type { Config } from 'drizzle-kit';

import { env } from '~/env';

console.log(env.DATABASE_URL, 'DATABASE_URL from env');
export default {
  schema: './src/server/db/schema.ts',
  dialect: 'postgresql',
  dbCredentials: {
    url: env.DATABASE_URL,
  },
  tablesFilter: ['*'],
} satisfies Config;
