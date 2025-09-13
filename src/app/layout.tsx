import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({
  subsets: ["latin"],
  variable: "--font-inter",
});

export const metadata: Metadata = {
  title: "VSpark - Connect Ideas with Builders",
  description: "A platform where idea owners, builders, and investors come together to turn ideas into reality. Find your perfect team, get funding, and build the next big thing.",
  keywords: ["startup", "ideas", "builders", "investors", "collaboration", "entrepreneurship"],
  authors: [{ name: "VSpark Team" }],
  creator: "VSpark",
  publisher: "VSpark",
  formatDetection: {
    email: false,
    address: false,
    telephone: false,
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body className={`${inter.variable} font-sans antialiased`}>
        <div className="relative flex min-h-screen flex-col">
          <div className="flex-1">{children}</div>
        </div>
      </body>
    </html>
  );
}
