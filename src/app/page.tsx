"use client";

import { Button } from "@/components/ui/button";
import { Card, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { useAuth } from "@/lib/hooks/use-auth";
import { useEffect } from "react";
import { useRouter } from "next/navigation";

export default function Home() {
  const { isAuthenticated, isLoading } = useAuth();
  const router = useRouter();

  useEffect(() => {
    if (!isLoading && isAuthenticated) {
      router.push("/dashboard");
    }
  }, [isAuthenticated, isLoading, router]);

  if (isLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary"></div>
      </div>
    );
  }

  if (isAuthenticated) {
    return null; // Will redirect to dashboard
  }

  return (
    <div className="min-h-screen bg-background">
      {/* Header */}
      <header className="border-b">
        <div className="container flex h-16 items-center justify-between">
          <div className="flex items-center space-x-2">
            <div className="h-8 w-8 rounded-lg bg-primary flex items-center justify-center">
              <span className="text-primary-foreground font-bold text-lg">V</span>
            </div>
            <span className="text-xl font-bold">VSpark</span>
          </div>
          <nav className="flex items-center space-x-4">
            <Button variant="ghost" asChild>
              <a href="/auth/signin">Sign In</a>
            </Button>
            <Button asChild>
              <a href="/auth/signup">Get Started</a>
            </Button>
          </nav>
        </div>
      </header>

      {/* Hero Section */}
      <main className="container py-16">
        <div className="text-center space-y-8">
          <div className="space-y-4">
            <Badge variant="secondary" className="text-sm">
              🚀 Coming Soon
            </Badge>
            <h1 className="text-4xl md:text-6xl font-bold tracking-tight">
              Connect Ideas with{" "}
              <span className="text-primary">Builders</span>
            </h1>
            <p className="text-xl text-muted-foreground max-w-2xl mx-auto">
              A platform where idea owners, builders, and investors come together to turn ideas into reality. 
              Find your perfect team, get funding, and build the next big thing.
            </p>
          </div>

          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <Button size="lg" className="text-lg px-8" asChild>
              <a href="/auth/signup">Start Building</a>
            </Button>
            <Button size="lg" variant="outline" className="text-lg px-8" asChild>
              <a href="/explore">Explore Ideas</a>
            </Button>
          </div>
        </div>

        {/* Features Grid */}
        <div className="mt-24 grid grid-cols-1 md:grid-cols-3 gap-8">
          <Card className="text-center">
            <CardHeader>
              <div className="h-12 w-12 rounded-lg bg-primary/10 flex items-center justify-center mx-auto mb-4">
                <span className="text-2xl">💡</span>
              </div>
              <CardTitle>Share Your Ideas</CardTitle>
              <CardDescription>
                Post your innovative ideas and find the right team to bring them to life
              </CardDescription>
            </CardHeader>
          </Card>

          <Card className="text-center">
            <CardHeader>
              <div className="h-12 w-12 rounded-lg bg-primary/10 flex items-center justify-center mx-auto mb-4">
                <span className="text-2xl">👥</span>
              </div>
              <CardTitle>Find Your Team</CardTitle>
              <CardDescription>
                Connect with talented builders, developers, and designers who share your vision
              </CardDescription>
            </CardHeader>
          </Card>

          <Card className="text-center">
            <CardHeader>
              <div className="h-12 w-12 rounded-lg bg-primary/10 flex items-center justify-center mx-auto mb-4">
                <span className="text-2xl">💰</span>
              </div>
              <CardTitle>Get Funded</CardTitle>
              <CardDescription>
                Access investors and funding opportunities to scale your startup
              </CardDescription>
            </CardHeader>
          </Card>
        </div>

        {/* Tech Stack Preview */}
        <div className="mt-24 text-center">
          <h2 className="text-3xl font-bold mb-8">Built with Modern Technology</h2>
          <div className="flex flex-wrap justify-center gap-4">
            <Badge variant="outline" className="px-4 py-2">Next.js 14</Badge>
            <Badge variant="outline" className="px-4 py-2">TypeScript</Badge>
            <Badge variant="outline" className="px-4 py-2">Tailwind CSS</Badge>
            <Badge variant="outline" className="px-4 py-2">shadcn/ui</Badge>
            <Badge variant="outline" className="px-4 py-2">Supabase</Badge>
            <Badge variant="outline" className="px-4 py-2">Violet Theme</Badge>
          </div>
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t mt-24">
        <div className="container py-8">
          <div className="text-center text-muted-foreground">
            <p>&copy; 2024 VSpark. All rights reserved.</p>
            <p className="text-sm mt-2">Task 1 Complete: Next.js 14 + App Router + Tailwind CSS (Violet Theme) + shadcn/ui</p>
          </div>
        </div>
      </footer>
    </div>
  );
}
