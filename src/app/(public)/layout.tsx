"use client";

import Header from "./header/page";
import localFont from 'next/font/local';

const marjorie = localFont({
  src: './../../assets/fonts/Marjorie-Regular.woff2',
  variable: '--font-marjorie',
  weight: '400',
});

const marjorieSemiBold = localFont({
  src: './../../assets/fonts/Marjorie-SemiBold.woff2',
  variable: '--font-marjorie-semibold',
  weight: '500',
});

export default function Layout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <section className={`${marjorie.variable} ${marjorieSemiBold.variable}`}>
      <Header />
      {children}
    </section>
  );
}
