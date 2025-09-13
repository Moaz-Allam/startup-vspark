"use client";

import { useState } from "react";
import { Button } from "@/components/ui/button";
// import { auth } from "@/lib/supabase/utils";
import { useUIStore } from "@/lib/stores/ui";

interface SocialAuthProps {
  mode: "signin" | "signup";
  onError?: (error: string) => void;
}

const SOCIAL_PROVIDERS = [
  {
    id: "google",
    name: "Google",
    icon: "🔍",
    color: "bg-white hover:bg-gray-50 text-gray-900 border-gray-300"
  },
  {
    id: "github",
    name: "GitHub",
    icon: "🐙",
    color: "bg-gray-900 hover:bg-gray-800 text-white border-gray-900"
  },
  {
    id: "linkedin",
    name: "LinkedIn",
    icon: "💼",
    color: "bg-blue-600 hover:bg-blue-700 text-white border-blue-600"
  }
];

export function SocialAuth({ mode, onError }: SocialAuthProps) {
  const [isLoading, setIsLoading] = useState<string | null>(null);
  const { addNotification } = useUIStore();

  const handleSocialAuth = async (provider: string) => {
    setIsLoading(provider);
    
    try {
      // For now, we'll simulate social auth
      // In a real app, you would use Supabase's social auth
      addNotification({
        type: "info",
        title: "Social authentication",
        message: `${provider} authentication is not yet implemented. Please use email/password for now.`,
      });
      
      // Simulate delay
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      if (onError) {
        onError(`${provider} authentication is not yet implemented`);
      }
    } catch {
      const errorMessage = `Failed to sign in with ${provider}`;
      addNotification({
        type: "error",
        title: "Authentication failed",
        message: errorMessage,
      });
      
      if (onError) {
        onError(errorMessage);
      }
    } finally {
      setIsLoading(null);
    }
  };

  return (
    <div className="space-y-4">
      <div className="relative">
        <div className="absolute inset-0 flex items-center">
          <span className="w-full border-t" />
        </div>
        <div className="relative flex justify-center text-xs uppercase">
          <span className="bg-background px-2 text-muted-foreground">
            Or continue with
          </span>
        </div>
      </div>
      
      <div className="grid grid-cols-1 gap-3">
        {SOCIAL_PROVIDERS.map((provider) => (
          <Button
            key={provider.id}
            variant="outline"
            className={`w-full ${provider.color}`}
            onClick={() => handleSocialAuth(provider.id)}
            disabled={isLoading !== null}
          >
            {isLoading === provider.id ? (
              <div className="flex items-center space-x-2">
                <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-current"></div>
                <span>Connecting...</span>
              </div>
            ) : (
              <div className="flex items-center space-x-2">
                <span className="text-lg">{provider.icon}</span>
                <span>
                  {mode === "signin" ? "Sign in" : "Sign up"} with {provider.name}
                </span>
              </div>
            )}
          </Button>
        ))}
      </div>
      
      <div className="text-center">
        <p className="text-xs text-muted-foreground">
          By continuing, you agree to our{" "}
          <a href="/terms" className="underline hover:text-primary">
            Terms of Service
          </a>{" "}
          and{" "}
          <a href="/privacy" className="underline hover:text-primary">
            Privacy Policy
          </a>
        </p>
      </div>
    </div>
  );
}
