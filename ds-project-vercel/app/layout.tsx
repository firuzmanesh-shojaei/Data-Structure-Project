import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'DS Project Hub | مدیریت پروژه ساختمان داده', description: 'داشبورد تیمی پیگیری پروژه ساختمان داده' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="fa" dir="rtl"><body>{children}</body></html>; }
