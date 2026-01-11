import type { ClassValue } from 'class-variance-authority/types';
import clsx from 'clsx';
import { twMerge } from 'tailwind-merge';

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

export function getInitials(name1: string, name2: string): string {
  /** split name */
  const parts1 = name1.split(' ');
  const parts2 = name2.split(' ');

  /** take first letter */
  const initials = [
    ...parts1.map((part) => part.charAt(0)),
    ...parts2.map((part) => part.charAt(0)),
  ];

  /** initials ready */
  return initials.join('').toUpperCase();
}

export function constuctClientCode(initial: string) {
  const random = generateRandomString(4, alphabet('A-Z', '0-9'));
  return `${initial}${random}`;
}
