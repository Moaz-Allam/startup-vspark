-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Create custom types
CREATE TYPE user_role AS ENUM ('idea_owner', 'builder', 'investor', 'moderator', 'admin');
CREATE TYPE idea_level AS ENUM ('concept', 'mvp', 'growth', 'scaling');
CREATE TYPE visibility_type AS ENUM ('public', 'gated', 'private');
CREATE TYPE application_status AS ENUM ('pending', 'accepted', 'rejected');
CREATE TYPE subscription_status AS ENUM ('active', 'inactive', 'cancelled', 'expired');
CREATE TYPE kyc_status AS ENUM ('pending', 'approved', 'rejected', 'not_required');

-- Users table
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    password_hash TEXT,
    email_verified BOOLEAN DEFAULT false,
    phone_verified BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ,
    last_login TIMESTAMPTZ,
    login_count INTEGER DEFAULT 0
);

-- Profiles table
CREATE TABLE profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    full_name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    title VARCHAR(255),
    location VARCHAR(255),
    country_code VARCHAR(2),
    language VARCHAR(10) DEFAULT 'en',
    bio TEXT,
    elevator_pitch TEXT,
    motivation TEXT,
    skills TEXT[],
    expertise TEXT[],
    experience JSONB,
    education JSONB,
    portfolio_links TEXT[],
    looking_for TEXT[],
    availability VARCHAR(50),
    reputation_score INTEGER DEFAULT 0,
    star_rating DECIMAL(2,1) DEFAULT 0,
    profile_complete BOOLEAN DEFAULT false,
    is_public BOOLEAN DEFAULT true,
    verified_email BOOLEAN DEFAULT false,
    verified_phone BOOLEAN DEFAULT false,
    verified_identity BOOLEAN DEFAULT false,
    verified_video BOOLEAN DEFAULT false,
    verified_investor BOOLEAN DEFAULT false,
    kyc_status kyc_status,
    kyc_documents JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- User roles table
CREATE TABLE user_roles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    role user_role NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, role)
);

-- Ideas table
CREATE TABLE ideas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    one_liner TEXT NOT NULL,
    bullet_1 TEXT,
    bullet_2 TEXT,
    bullet_3 TEXT,
    description TEXT,
    idea_level idea_level,
    industry VARCHAR(100),
    tags TEXT[],
    desired_roles TEXT[],
    visibility visibility_type DEFAULT 'public',
    nda_required BOOLEAN DEFAULT true,
    status VARCHAR(20) DEFAULT 'active',
    is_featured BOOLEAN DEFAULT false,
    featured_until TIMESTAMPTZ,
    featured_border_color VARCHAR(20),
    view_count INTEGER DEFAULT 0,
    application_count INTEGER DEFAULT 0,
    team_formed BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

-- Idea attachments table
CREATE TABLE idea_attachments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idea_id UUID REFERENCES ideas(id) ON DELETE CASCADE,
    file_url TEXT NOT NULL,
    file_name VARCHAR(255),
    file_type VARCHAR(50),
    file_size INTEGER,
    upload_date TIMESTAMPTZ DEFAULT NOW()
);

-- Idea drafts table
CREATE TABLE idea_drafts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    draft_data JSONB NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Applications table
CREATE TABLE applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idea_id UUID REFERENCES ideas(id) ON DELETE CASCADE,
    applicant_id UUID REFERENCES users(id) ON DELETE CASCADE,
    role_applying_for VARCHAR(100) NOT NULL,
    status application_status DEFAULT 'pending',
    message TEXT,
    owner_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    decided_at TIMESTAMPTZ,
    UNIQUE(idea_id, applicant_id)
);

-- NDA consents table
CREATE TABLE nda_consents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idea_id UUID REFERENCES ideas(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    ip_address INET,
    user_agent TEXT,
    consent_text TEXT,
    consented_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(idea_id, user_id)
);

-- Message threads table
CREATE TABLE message_threads (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idea_id UUID REFERENCES ideas(id) ON DELETE SET NULL,
    participant_ids UUID[],
    last_message_at TIMESTAMPTZ,
    is_unlimited BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Messages table
CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    thread_id UUID NOT NULL,
    sender_id UUID REFERENCES users(id) ON DELETE CASCADE,
    content TEXT,
    is_read BOOLEAN DEFAULT false,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

-- Message attachments table
CREATE TABLE message_attachments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message_id UUID REFERENCES messages(id) ON DELETE CASCADE,
    file_url TEXT NOT NULL,
    file_name VARCHAR(255),
    file_type VARCHAR(50),
    file_size INTEGER
);

-- Notifications table
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL,
    title VARCHAR(255),
    content TEXT,
    data JSONB,
    is_read BOOLEAN DEFAULT false,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Subscriptions table
CREATE TABLE subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    plan_type VARCHAR(50) NOT NULL,
    status subscription_status DEFAULT 'active',
    started_at TIMESTAMPTZ DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    features JSONB
);

-- Featured boosts table
CREATE TABLE featured_boosts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idea_id UUID REFERENCES ideas(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    boost_type VARCHAR(50),
    amount_paid DECIMAL(10,2),
    started_at TIMESTAMPTZ DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    status VARCHAR(20) DEFAULT 'active'
);

-- Wallet transactions table (UI only)
CREATE TABLE wallet_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    type VARCHAR(50),
    amount DECIMAL(10,2),
    status VARCHAR(20),
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Investor holds table (UI only)
CREATE TABLE investor_holds (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    investor_id UUID REFERENCES users(id) ON DELETE CASCADE,
    idea_id UUID REFERENCES ideas(id) ON DELETE CASCADE,
    amount DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'active',
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Flags and reports table
CREATE TABLE flags_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reporter_id UUID REFERENCES users(id) ON DELETE CASCADE,
    content_type VARCHAR(50),
    content_id UUID,
    reason VARCHAR(100),
    description TEXT,
    status VARCHAR(20) DEFAULT 'pending',
    moderator_id UUID REFERENCES users(id) ON DELETE SET NULL,
    moderator_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    resolved_at TIMESTAMPTZ
);

-- Admin audit logs table
CREATE TABLE admin_audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    admin_id UUID REFERENCES users(id) ON DELETE SET NULL,
    action VARCHAR(100),
    target_type VARCHAR(50),
    target_id UUID,
    details JSONB,
    ip_address INET,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Saved items table
CREATE TABLE saved_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    item_type VARCHAR(50),
    item_id UUID,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, item_type, item_id)
);

-- Connections table
CREATE TABLE connections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    requester_id UUID REFERENCES users(id) ON DELETE CASCADE,
    recipient_id UUID REFERENCES users(id) ON DELETE CASCADE,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    accepted_at TIMESTAMPTZ,
    UNIQUE(requester_id, recipient_id)
);

-- Message quotas table
CREATE TABLE message_quotas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    quota_type VARCHAR(50),
    used INTEGER DEFAULT 0,
    limit INTEGER DEFAULT 20,
    reset_at TIMESTAMPTZ
);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_created_at ON users(created_at);

CREATE INDEX idx_profiles_user_id ON profiles(user_id);
CREATE INDEX idx_profiles_location ON profiles(location);
CREATE INDEX idx_profiles_country_code ON profiles(country_code);
CREATE INDEX idx_profiles_reputation_score ON profiles(reputation_score);
CREATE INDEX idx_profiles_profile_complete ON profiles(profile_complete);

CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role ON user_roles(role);

CREATE INDEX idx_ideas_owner_id ON ideas(owner_id);
CREATE INDEX idx_ideas_status ON ideas(status);
CREATE INDEX idx_ideas_visibility ON ideas(visibility);
CREATE INDEX idx_ideas_idea_level ON ideas(idea_level);
CREATE INDEX idx_ideas_industry ON ideas(industry);
CREATE INDEX idx_ideas_is_featured ON ideas(is_featured);
CREATE INDEX idx_ideas_created_at ON ideas(created_at);
CREATE INDEX idx_ideas_tags_gin ON ideas USING GIN(tags);

CREATE INDEX idx_idea_attachments_idea_id ON idea_attachments(idea_id);

CREATE INDEX idx_idea_drafts_user_id ON idea_drafts(user_id);
CREATE INDEX idx_idea_drafts_updated_at ON idea_drafts(updated_at);

CREATE INDEX idx_applications_idea_id ON applications(idea_id);
CREATE INDEX idx_applications_applicant_id ON applications(applicant_id);
CREATE INDEX idx_applications_status ON applications(status);
CREATE INDEX idx_applications_created_at ON applications(created_at);

CREATE INDEX idx_nda_consents_idea_id ON nda_consents(idea_id);
CREATE INDEX idx_nda_consents_user_id ON nda_consents(user_id);

CREATE INDEX idx_message_threads_idea_id ON message_threads(idea_id);
CREATE INDEX idx_message_threads_participant_ids_gin ON message_threads USING GIN(participant_ids);
CREATE INDEX idx_message_threads_last_message_at ON message_threads(last_message_at);

CREATE INDEX idx_messages_thread_id ON messages(thread_id);
CREATE INDEX idx_messages_sender_id ON messages(sender_id);
CREATE INDEX idx_messages_created_at ON messages(created_at);
CREATE INDEX idx_messages_is_read ON messages(is_read);

CREATE INDEX idx_message_attachments_message_id ON message_attachments(message_id);

CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);
CREATE INDEX idx_notifications_type ON notifications(type);

CREATE INDEX idx_subscriptions_user_id ON subscriptions(user_id);
CREATE INDEX idx_subscriptions_status ON subscriptions(status);
CREATE INDEX idx_subscriptions_expires_at ON subscriptions(expires_at);

CREATE INDEX idx_featured_boosts_idea_id ON featured_boosts(idea_id);
CREATE INDEX idx_featured_boosts_status ON featured_boosts(status);
CREATE INDEX idx_featured_boosts_expires_at ON featured_boosts(expires_at);

CREATE INDEX idx_wallet_transactions_user_id ON wallet_transactions(user_id);
CREATE INDEX idx_wallet_transactions_type ON wallet_transactions(type);
CREATE INDEX idx_wallet_transactions_status ON wallet_transactions(status);
CREATE INDEX idx_wallet_transactions_created_at ON wallet_transactions(created_at);

CREATE INDEX idx_investor_holds_investor_id ON investor_holds(investor_id);
CREATE INDEX idx_investor_holds_idea_id ON investor_holds(idea_id);
CREATE INDEX idx_investor_holds_status ON investor_holds(status);
CREATE INDEX idx_investor_holds_expires_at ON investor_holds(expires_at);

CREATE INDEX idx_flags_reports_status ON flags_reports(status);
CREATE INDEX idx_flags_reports_content_type ON flags_reports(content_type);
CREATE INDEX idx_flags_reports_content_id ON flags_reports(content_id);
CREATE INDEX idx_flags_reports_created_at ON flags_reports(created_at);

CREATE INDEX idx_admin_audit_logs_admin_id ON admin_audit_logs(admin_id);
CREATE INDEX idx_admin_audit_logs_action ON admin_audit_logs(action);
CREATE INDEX idx_admin_audit_logs_target_type ON admin_audit_logs(target_type);
CREATE INDEX idx_admin_audit_logs_created_at ON admin_audit_logs(created_at);

CREATE INDEX idx_saved_items_user_id ON saved_items(user_id);
CREATE INDEX idx_saved_items_item_type ON saved_items(item_type);
CREATE INDEX idx_saved_items_item_id ON saved_items(item_id);

CREATE INDEX idx_connections_requester_id ON connections(requester_id);
CREATE INDEX idx_connections_recipient_id ON connections(recipient_id);
CREATE INDEX idx_connections_status ON connections(status);

CREATE INDEX idx_message_quotas_user_id ON message_quotas(user_id);
CREATE INDEX idx_message_quotas_quota_type ON message_quotas(quota_type);
CREATE INDEX idx_message_quotas_reset_at ON message_quotas(reset_at);

-- Create full-text search index for ideas
CREATE INDEX idx_ideas_fulltext ON ideas USING GIN(
    to_tsvector('english', title || ' ' || one_liner || ' ' || COALESCE(description, '') || ' ' || array_to_string(tags, ' '))
);

-- Create updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_ideas_updated_at BEFORE UPDATE ON ideas FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_idea_drafts_updated_at BEFORE UPDATE ON idea_drafts FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_applications_updated_at BEFORE UPDATE ON applications FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_messages_updated_at BEFORE UPDATE ON messages FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Enable Row Level Security (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_roles ENABLE ROW LEVEL SECURITY;
ALTER TABLE ideas ENABLE ROW LEVEL SECURITY;
ALTER TABLE idea_attachments ENABLE ROW LEVEL SECURITY;
ALTER TABLE idea_drafts ENABLE ROW LEVEL SECURITY;
ALTER TABLE applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE nda_consents ENABLE ROW LEVEL SECURITY;
ALTER TABLE message_threads ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE message_attachments ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE subscriptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE featured_boosts ENABLE ROW LEVEL SECURITY;
ALTER TABLE wallet_transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE investor_holds ENABLE ROW LEVEL SECURITY;
ALTER TABLE flags_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_audit_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE saved_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE connections ENABLE ROW LEVEL SECURITY;
ALTER TABLE message_quotas ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
-- Users can view their own data
CREATE POLICY "Users can view own profile" ON users FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON users FOR UPDATE USING (auth.uid() = id);

-- Profiles are public by default
CREATE POLICY "Public profiles are viewable by everyone" ON profiles FOR SELECT USING (is_public = true);
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE USING (auth.uid() = user_id);

-- Ideas policies
CREATE POLICY "Public ideas are viewable by everyone" ON ideas FOR SELECT USING (visibility = 'public');
CREATE POLICY "Gated ideas viewable with NDA" ON ideas FOR SELECT USING (
    visibility = 'gated' AND 
    EXISTS (
        SELECT 1 FROM nda_consents 
        WHERE nda_consents.idea_id = ideas.id 
        AND nda_consents.user_id = auth.uid()
    )
);
CREATE POLICY "Private ideas viewable by owner" ON ideas FOR SELECT USING (owner_id = auth.uid());
CREATE POLICY "Users can create ideas" ON ideas FOR INSERT WITH CHECK (auth.uid() = owner_id);
CREATE POLICY "Users can update own ideas" ON ideas FOR UPDATE USING (owner_id = auth.uid());

-- Applications policies
CREATE POLICY "Users can view own applications" ON applications FOR SELECT USING (applicant_id = auth.uid());
CREATE POLICY "Idea owners can view applications to their ideas" ON applications FOR SELECT USING (
    EXISTS (SELECT 1 FROM ideas WHERE ideas.id = applications.idea_id AND ideas.owner_id = auth.uid())
);
CREATE POLICY "Users can create applications" ON applications FOR INSERT WITH CHECK (auth.uid() = applicant_id);
CREATE POLICY "Idea owners can update applications to their ideas" ON applications FOR UPDATE USING (
    EXISTS (SELECT 1 FROM ideas WHERE ideas.id = applications.idea_id AND ideas.owner_id = auth.uid())
);

-- NDA consents policies
CREATE POLICY "Users can view own NDA consents" ON nda_consents FOR SELECT USING (user_id = auth.uid());
CREATE POLICY "Users can create NDA consents" ON nda_consents FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Messages policies
CREATE POLICY "Users can view messages in their threads" ON messages FOR SELECT USING (
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id = messages.thread_id 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);
CREATE POLICY "Users can create messages in their threads" ON messages FOR INSERT WITH CHECK (
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id = messages.thread_id 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);

-- Notifications policies
CREATE POLICY "Users can view own notifications" ON notifications FOR SELECT USING (user_id = auth.uid());
CREATE POLICY "Users can update own notifications" ON notifications FOR UPDATE USING (user_id = auth.uid());

-- Saved items policies
CREATE POLICY "Users can view own saved items" ON saved_items FOR SELECT USING (user_id = auth.uid());
CREATE POLICY "Users can create saved items" ON saved_items FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can delete own saved items" ON saved_items FOR DELETE USING (user_id = auth.uid());
