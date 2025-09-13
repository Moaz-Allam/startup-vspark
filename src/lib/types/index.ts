// User and Profile Types
export interface User {
  id: string;
  email: string;
  phone?: string;
  email_verified: boolean;
  phone_verified: boolean;
  created_at: string;
  updated_at: string;
  last_login?: string;
  login_count: number;
}

export interface Profile {
  id: string;
  user_id: string;
  full_name: string;
  avatar_url?: string;
  title?: string;
  location?: string;
  country_code?: string;
  language: string;
  bio?: string;
  elevator_pitch?: string;
  motivation?: string;
  skills: string[];
  expertise: string[];
    experience: Record<string, unknown>;
    education: Record<string, unknown>;
  portfolio_links: string[];
  looking_for: string[];
  availability?: string;
  reputation_score: number;
  star_rating: number;
  profile_complete: boolean;
  is_public: boolean;
  verified_email: boolean;
  verified_phone: boolean;
  verified_identity: boolean;
  verified_video: boolean;
  verified_investor: boolean;
  kyc_status?: string;
    kyc_documents?: Record<string, unknown>;
  created_at: string;
  updated_at: string;
}

export interface UserRole {
  id: string;
  user_id: string;
  role: 'idea_owner' | 'builder' | 'investor' | 'moderator' | 'admin';
  created_at: string;
}

// Idea Types
export interface Idea {
  id: string;
  owner_id: string;
  title: string;
  one_liner: string;
  bullet_1?: string;
  bullet_2?: string;
  bullet_3?: string;
  description?: string;
  idea_level?: 'concept' | 'mvp' | 'growth' | 'scaling';
  industry?: string;
  tags: string[];
  desired_roles: string[];
  visibility: 'public' | 'gated' | 'private';
  nda_required: boolean;
  status: 'active' | 'inactive' | 'completed';
  is_featured: boolean;
  featured_until?: string;
  featured_border_color?: string;
  view_count: number;
  application_count: number;
  team_formed: boolean;
  created_at: string;
  updated_at: string;
  deleted_at?: string;
}

export interface IdeaAttachment {
  id: string;
  idea_id: string;
  file_url: string;
  file_name?: string;
  file_type?: string;
  file_size?: number;
  upload_date: string;
}

export interface IdeaDraft {
  id: string;
  user_id: string;
    draft_data: Record<string, unknown>;
  created_at: string;
  updated_at: string;
}

// Application Types
export interface Application {
  id: string;
  idea_id: string;
  applicant_id: string;
  role_applying_for: string;
  status: 'pending' | 'accepted' | 'rejected';
  message?: string;
  owner_notes?: string;
  created_at: string;
  updated_at: string;
  decided_at?: string;
}

// NDA Types
export interface NDAConsent {
  id: string;
  idea_id: string;
  user_id: string;
  ip_address?: string;
  user_agent?: string;
  consent_text?: string;
  consented_at: string;
}

// Message Types
export interface Message {
  id: string;
  thread_id: string;
  sender_id: string;
  content?: string;
  is_read: boolean;
  read_at?: string;
  created_at: string;
  updated_at: string;
  deleted_at?: string;
}

export interface MessageThread {
  id: string;
  idea_id?: string;
  participant_ids: string[];
  last_message_at?: string;
  is_unlimited: boolean;
  created_at: string;
}

export interface MessageAttachment {
  id: string;
  message_id: string;
  file_url: string;
  file_name?: string;
  file_type?: string;
  file_size?: number;
}

// Notification Types
export interface Notification {
  id: string;
  user_id: string;
  type: string;
  title?: string;
  content?: string;
    data?: Record<string, unknown>;
  is_read: boolean;
  read_at?: string;
  created_at: string;
}

// API Response Types
export interface ApiResponse<T> {
  data: T;
  message?: string;
  success: boolean;
}

export interface PaginatedResponse<T> {
  data: T[];
  pagination: {
    page: number;
    limit: number;
    total: number;
    has_more: boolean;
  };
}

// Form Types
export interface SignUpForm {
  email: string;
  password: string;
  phone?: string;
  full_name: string;
  roles: string[];
}

export interface SignInForm {
  email: string;
  password: string;
}

export interface IdeaForm {
  title: string;
  one_liner: string;
  bullet_1?: string;
  bullet_2?: string;
  bullet_3?: string;
  description?: string;
  idea_level?: string;
  industry?: string;
  tags: string[];
  desired_roles: string[];
  visibility: 'public' | 'gated' | 'private';
  nda_required: boolean;
}

// UI State Types
export interface FilterState {
  idea_level?: string;
  industry?: string;
  tags?: string[];
  sort?: 'newest' | 'popular' | 'trending';
  search?: string;
}

export interface AuthState {
  user: import('@supabase/supabase-js').User | null;
  profile: Profile | null;
  roles: UserRole[];
  isAuthenticated: boolean;
  isLoading: boolean;
}

// Component Props Types
export interface IdeaCardProps {
  idea: Idea;
  onSave?: () => void;
  featured?: boolean;
}

export interface NDAModalProps {
  ideaId: string;
  onAccept: () => void;
}

export interface MessageQuotaAlertProps {
  used: number;
  limit: number;
}

export interface VerificationBadgeProps {
  type: 'email' | 'phone' | 'identity' | 'video' | 'investor';
  verified: boolean;
}
