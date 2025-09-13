import { create } from 'zustand';

interface UIState {
  // Sidebar state
  sidebarOpen: boolean;
  setSidebarOpen: (open: boolean) => void;
  toggleSidebar: () => void;

  // Modal states
  modals: {
    ndaModal: { open: boolean; ideaId?: string };
    boostModal: { open: boolean; ideaId?: string };
    applicationModal: { open: boolean; ideaId?: string };
    profileModal: { open: boolean; userId?: string };
  };
  openModal: (modal: keyof UIState['modals'], data?: Record<string, unknown>) => void;
  closeModal: (modal: keyof UIState['modals']) => void;

  // Theme state
  theme: 'light' | 'dark' | 'system';
  setTheme: (theme: 'light' | 'dark' | 'system') => void;

  // Loading states
  loading: {
    global: boolean;
    auth: boolean;
    ideas: boolean;
    messages: boolean;
  };
  setLoading: (key: keyof UIState['loading'], loading: boolean) => void;

  // Notifications
  notifications: Array<{
    id: string;
    type: 'success' | 'error' | 'warning' | 'info';
    title: string;
    message?: string;
    duration?: number;
  }>;
  addNotification: (notification: Omit<UIState['notifications'][0], 'id'>) => void;
  removeNotification: (id: string) => void;
  clearNotifications: () => void;

  // Search and filters
  searchQuery: string;
  setSearchQuery: (query: string) => void;
  
  // Mobile menu
  mobileMenuOpen: boolean;
  setMobileMenuOpen: (open: boolean) => void;
  toggleMobileMenu: () => void;
}

export const useUIStore = create<UIState>((set, get) => ({
  // Initial state
  sidebarOpen: true,
  modals: {
    ndaModal: { open: false },
    boostModal: { open: false },
    applicationModal: { open: false },
    profileModal: { open: false },
  },
  theme: 'system',
  loading: {
    global: false,
    auth: false,
    ideas: false,
    messages: false,
  },
  notifications: [],
  searchQuery: '',
  mobileMenuOpen: false,

  // Actions
  setSidebarOpen: (sidebarOpen) => set({ sidebarOpen }),
  toggleSidebar: () => set((state) => ({ sidebarOpen: !state.sidebarOpen })),

  openModal: (modal, data) => set((state) => ({
    modals: {
      ...state.modals,
      [modal]: { open: true, ...data },
    },
  })),

  closeModal: (modal) => set((state) => ({
    modals: {
      ...state.modals,
      [modal]: { open: false },
    },
  })),

  setTheme: (theme) => {
    set({ theme });
    // Apply theme to document
    if (typeof window !== 'undefined') {
      const root = window.document.documentElement;
      root.classList.remove('light', 'dark');
      
      if (theme === 'system') {
        const systemTheme = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
        root.classList.add(systemTheme);
      } else {
        root.classList.add(theme);
      }
    }
  },

  setLoading: (key, loading) => set((state) => ({
    loading: {
      ...state.loading,
      [key]: loading,
    },
  })),

  addNotification: (notification) => {
    const id = Math.random().toString(36).substr(2, 9);
    const newNotification = { ...notification, id };
    
    set((state) => ({
      notifications: [...state.notifications, newNotification],
    }));

    // Auto remove after duration
    if (notification.duration !== 0) {
      setTimeout(() => {
        get().removeNotification(id);
      }, notification.duration || 5000);
    }
  },

  removeNotification: (id) => set((state) => ({
    notifications: state.notifications.filter((n) => n.id !== id),
  })),

  clearNotifications: () => set({ notifications: [] }),

  setSearchQuery: (searchQuery) => set({ searchQuery }),

  setMobileMenuOpen: (mobileMenuOpen) => set({ mobileMenuOpen }),
  toggleMobileMenu: () => set((state) => ({ mobileMenuOpen: !state.mobileMenuOpen })),
}));
