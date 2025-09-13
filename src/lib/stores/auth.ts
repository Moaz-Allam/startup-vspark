import { create } from 'zustand';
import { persist } from 'zustand/middleware';
import type { User as SupabaseUser } from '@supabase/supabase-js';
import type { Profile, UserRole, AuthState } from '@/lib/types';

interface AuthStore extends AuthState {
  // Actions
  setUser: (user: SupabaseUser | null) => void;
  setProfile: (profile: Profile | null) => void;
  setRoles: (roles: UserRole[]) => void;
  setLoading: (loading: boolean) => void;
  signOut: () => void;
  updateUser: (updates: Partial<SupabaseUser>) => void;
  updateProfile: (updates: Partial<Profile>) => void;
}

export const useAuthStore = create<AuthStore>()(
  persist(
    (set, get) => ({
      // Initial state
      user: null,
      profile: null,
      roles: [],
      isAuthenticated: false,
      isLoading: false,

      // Actions
      setUser: (user) => set({ 
        user, 
        isAuthenticated: !!user 
      }),
      
      setProfile: (profile) => set({ profile }),
      
      setRoles: (roles) => set({ roles }),
      
      setLoading: (isLoading) => set({ isLoading }),
      
      signOut: () => set({
        user: null,
        profile: null,
        roles: [],
        isAuthenticated: false,
        isLoading: false,
      }),
      
      updateUser: (updates) => {
        const currentUser = get().user;
        if (currentUser) {
          set({ user: { ...currentUser, ...updates } });
        }
      },
      
      updateProfile: (updates) => {
        const currentProfile = get().profile;
        if (currentProfile) {
          set({ profile: { ...currentProfile, ...updates } });
        }
      },
    }),
    {
      name: 'auth-storage',
      partialize: (state) => ({
        user: state.user,
        profile: state.profile,
        roles: state.roles,
        isAuthenticated: state.isAuthenticated,
      }),
    }
  )
);
