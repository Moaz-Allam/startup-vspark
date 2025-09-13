"use client";

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/lib/hooks/use-auth';

interface ProtectedRouteProps {
  children: React.ReactNode;
  requiredRoles?: string[];
  redirectTo?: string;
  fallback?: React.ReactNode;
}

export function ProtectedRoute({ 
  children, 
  requiredRoles = [], 
  redirectTo = '/auth/signin',
  fallback = <div>Loading...</div>
}: ProtectedRouteProps) {
  const { isAuthenticated, isLoading, requireRole } = useAuth();
  const [isAuthorized, setIsAuthorized] = useState(false);
  const router = useRouter();

  useEffect(() => {
    if (isLoading) return;

    if (!isAuthenticated) {
      router.push(redirectTo);
      return;
    }

    if (requiredRoles.length > 0) {
      const hasRequiredRole = requireRole(requiredRoles, '/');
      setIsAuthorized(hasRequiredRole);
    } else {
      setIsAuthorized(true);
    }
  }, [isAuthenticated, isLoading, requiredRoles, redirectTo, requireRole, router]);

  if (isLoading) {
    return <>{fallback}</>;
  }

  if (!isAuthenticated || !isAuthorized) {
    return null;
  }

  return <>{children}</>;
}
