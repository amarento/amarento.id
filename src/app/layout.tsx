import { Analytics } from '@vercel/analytics/next';
import type { Metadata } from 'next';

import GoogleAnalytics from '~/components/google-analytics';
import { Toaster } from '~/components/ui/sonner';
import '~/styles/globals.css';

export const metadata: Metadata = {
  title: 'Amarento',
  description: 'WhatsApp RSVP',
  icons: [{ rel: 'icon', url: '/logo-white.svg' }],
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html className="h-full" lang="en" suppressHydrationWarning>
      <head />
      <body>
        <GoogleAnalytics GA_MEASUREMENT_ID="G-LQDVJVPH5D" />
        {children}
        <Toaster
          richColors
          toastOptions={{
            style: {
              borderRadius: '0px',
              fontFamily: 'var(--font-mono)',
            },
          }}
        />
        <Analytics />
      </body>
    </html>
  );
}
