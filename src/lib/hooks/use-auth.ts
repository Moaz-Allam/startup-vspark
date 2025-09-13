import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { useAuthStore } from '@/lib/stores/auth';
import { useUIStore } from '@/lib/stores/ui';
import { auth } from '@/lib/supabase/utils';

export function useAuth() {
  const { user, profile, roles, isAuthenticated, isLoading, setUser, setLoading, signOut } = useAuthStore();
  const { addNotification } = useUIStore();
  const router = useRouter();

  // Check authentication status on mount
  useEffect(() => {
    const checkAuth = async () => {
      setLoading(true);
      try {
        const { user, error } = await auth.getCurrentUser();
        if (user && !error) {
          setUser(user);
          // TODO: Fetch profile and roles
        }
    } catch (error) {
      console.error('Auth check failed:', error);
    } finally {
        setLoading(false);
      }
    };

    checkAuth();
  }, [setUser, setLoading]);

  const signIn = async (email: string, password: string) => {
    setLoading(true);
    try {
      const { data, error } = await auth.signIn(email, password);
      
      if (error) {
        addNotification({
          type: "error",
          title: "Sign in failed",
          message: error.message,
        });
        return { success: false, error: error.message };
      }

      if (data.user) {
        setUser(data.user);
        addNotification({
          type: "success",
          title: "Welcome back!",
          message: "You have successfully signed in.",
        });
        return { success: true };
      }
    } catch {
      const errorMessage = "An unexpected error occurred. Please try again.";
      addNotification({
        type: "error",
        title: "Sign in failed",
        message: errorMessage,
      });
      return { success: false, error: errorMessage };
    } finally {
      setLoading(false);
    }
  };

  const signUp = async (email: string, password: string, metadata: Record<string, unknown>) => {
    setLoading(true);
    try {
      const { data, error } = await auth.signUp(email, password, metadata);
      
      if (error) {
        addNotification({
          type: "error",
          title: "Sign up failed",
          message: error.message,
        });
        return { success: false, error: error.message };
      }

      if (data.user) {
        setUser(data.user);
        addNotification({
          type: "success",
          title: "Account created!",
          message: "Please check your email to verify your account.",
        });
        return { success: true };
      }
    } catch {
      const errorMessage = "An unexpected error occurred. Please try again.";
      addNotification({
        type: "error",
        title: "Sign up failed",
        message: errorMessage,
      });
      return { success: false, error: errorMessage };
    } finally {
      setLoading(false);
    }
  };

  const handleSignOut = async () => {
    setLoading(true);
    try {
      const { error } = await auth.signOut();
      
      if (error) {
        addNotification({
          type: "error",
          title: "Sign out failed",
          message: error.message,
        });
        return;
      }

      signOut();
      addNotification({
        type: "info",
        title: "Signed out",
        message: "You have been successfully signed out.",
      });
      
      router.push('/auth/signin');
    } catch {
      addNotification({
        type: "error",
        title: "Sign out failed",
        message: "An unexpected error occurred.",
      });
    } finally {
      setLoading(false);
    }
  };

  const requireAuth = (redirectTo = '/auth/signin') => {
    if (!isAuthenticated && !isLoading) {
      router.push(redirectTo);
      return false;
    }
    return isAuthenticated;
  };

  const requireRole = (requiredRoles: string[], redirectTo = '/') => {
    if (!isAuthenticated) {
      router.push('/auth/signin');
      return false;
    }

    const hasRequiredRole = requiredRoles.some(role => 
      roles.some(userRole => userRole.role === role)
    );

    if (!hasRequiredRole) {
      addNotification({
        type: "error",
        title: "Access denied",
        message: "You don't have permission to access this page.",
      });
      router.push(redirectTo);
      return false;
    }

    return true;
  };

  return {
    // State
    user,
    profile,
    roles,
    isAuthenticated,
    isLoading,
    
    // Actions
    signIn,
    signUp,
    signOut: handleSignOut,
    requireAuth,
    requireRole,
    
    // Utilities
    hasRole: (role: string) => roles.some(userRole => userRole.role === role),
    hasAnyRole: (roleList: string[]) => roleList.some(role => 
      roles.some(userRole => userRole.role === role)
    ),
  };
}
