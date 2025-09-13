"use client";

import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { ProtectedRoute } from "@/components/auth/protected-route";
import { useAuth } from "@/lib/hooks/use-auth";

export default function DashboardPage() {
  const { user, signOut, hasRole } = useAuth();

  return (
    <ProtectedRoute>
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
              <span className="text-sm text-muted-foreground">
                Welcome, {user?.email}
              </span>
              <Button variant="outline" onClick={signOut}>
                Sign Out
              </Button>
            </nav>
          </div>
        </header>

        {/* Main Content */}
        <main className="container py-8">
          <div className="space-y-8">
            <div>
              <h1 className="text-3xl font-bold">Dashboard</h1>
              <p className="text-muted-foreground">
                Welcome to your VSpark dashboard
              </p>
            </div>

            {/* User Roles */}
            <Card>
              <CardHeader>
                <CardTitle>Your Roles</CardTitle>
                <CardDescription>
                  Roles you selected during signup
                </CardDescription>
              </CardHeader>
              <CardContent>
                <div className="flex flex-wrap gap-2">
                  {hasRole("idea_owner") && (
                    <Badge variant="default">💡 Idea Owner</Badge>
                  )}
                  {hasRole("builder") && (
                    <Badge variant="secondary">👷 Builder</Badge>
                  )}
                  {hasRole("investor") && (
                    <Badge variant="outline">💰 Investor</Badge>
                  )}
                </div>
              </CardContent>
            </Card>

            {/* Quick Actions */}
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              {hasRole("idea_owner") && (
                <Card className="cursor-pointer hover:shadow-md transition-shadow">
                  <CardHeader>
                    <CardTitle className="flex items-center space-x-2">
                      <span>💡</span>
                      <span>Post an Idea</span>
                    </CardTitle>
                    <CardDescription>
                      Share your innovative ideas with the community
                    </CardDescription>
                  </CardHeader>
                  <CardContent>
                    <Button className="w-full">Create New Idea</Button>
                  </CardContent>
                </Card>
              )}

              {hasRole("builder") && (
                <Card className="cursor-pointer hover:shadow-md transition-shadow">
                  <CardHeader>
                    <CardTitle className="flex items-center space-x-2">
                      <span>🔍</span>
                      <span>Find Ideas</span>
                    </CardTitle>
                    <CardDescription>
                      Discover exciting projects to join
                    </CardDescription>
                  </CardHeader>
                  <CardContent>
                    <Button className="w-full" variant="outline">Browse Ideas</Button>
                  </CardContent>
                </Card>
              )}

              {hasRole("investor") && (
                <Card className="cursor-pointer hover:shadow-md transition-shadow">
                  <CardHeader>
                    <CardTitle className="flex items-center space-x-2">
                      <span>💰</span>
                      <span>Investment Opportunities</span>
                    </CardTitle>
                    <CardDescription>
                      Find promising startups to invest in
                    </CardDescription>
                  </CardHeader>
                  <CardContent>
                    <Button className="w-full" variant="outline">View Opportunities</Button>
                  </CardContent>
                </Card>
              )}
            </div>

            {/* Recent Activity */}
            <Card>
              <CardHeader>
                <CardTitle>Recent Activity</CardTitle>
                <CardDescription>
                  Your latest interactions on VSpark
                </CardDescription>
              </CardHeader>
              <CardContent>
                <div className="text-center py-8 text-muted-foreground">
                  <p>No recent activity yet.</p>
                  <p className="text-sm">Start by posting an idea or exploring the community!</p>
                </div>
              </CardContent>
            </Card>
          </div>
        </main>
      </div>
    </ProtectedRoute>
  );
}
