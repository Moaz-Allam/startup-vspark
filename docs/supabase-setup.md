# Supabase Setup Guide for VSpark

This guide will help you set up Supabase for the VSpark project, including database schema, authentication, storage, and all necessary configurations.

## Prerequisites

- Node.js 18+ installed
- Supabase CLI installed (`npm install -g supabase`)
- Git installed
- PostgreSQL (optional, for local development)

## Quick Setup

### Option 1: Automated Setup (Recommended)

Run the setup script:

**For Linux/Mac:**
```bash
chmod +x scripts/setup-supabase.sh
./scripts/setup-supabase.sh
```

**For Windows:**
```cmd
scripts\setup-supabase.bat
```

### Option 2: Manual Setup

Follow the steps below for manual setup.

## Manual Setup Steps

### 1. Install Supabase CLI

```bash
npm install -g supabase
```

### 2. Login to Supabase

```bash
supabase login
```

### 3. Initialize Supabase Project

```bash
supabase init
```

### 4. Start Local Supabase Instance

```bash
supabase start
```

This will start:
- PostgreSQL database on port 54322
- Supabase API on port 54321
- Supabase Studio on port 54323
- Inbucket (email testing) on port 54324

### 5. Apply Database Schema

```bash
supabase db reset
```

This applies the complete database schema from `supabase/schema.sql`.

### 6. Apply Custom Functions

```bash
supabase db push
```

This applies custom PostgreSQL functions from `supabase/functions.sql`.

### 7. Create Storage Buckets

Execute the storage configuration:

```bash
psql "postgresql://postgres:postgres@localhost:54322/postgres" -f supabase/storage.sql
```

### 8. Seed Database

```bash
psql "postgresql://postgres:postgres@localhost:54322/postgres" -f supabase/seed.sql
```

### 9. Configure Environment Variables

Create `.env.local` file with the following content:

```env
# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=http://localhost:54321
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_anon_key_here
SUPABASE_SERVICE_KEY=your_service_key_here

# Authentication
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=your_nextauth_secret_here

# Storage
STORAGE_BUCKET=idea-attachments

# App Configuration
NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_APP_NAME=VSpark

# File Upload Limits
MAX_FILE_SIZE=10485760
ALLOWED_FILE_TYPES=image/jpeg,image/png,image/gif,application/pdf,text/plain

# Rate Limiting
RATE_LIMIT_REQUESTS=100
RATE_LIMIT_WINDOW=60000

# Feature Flags
NEXT_PUBLIC_ENABLE_ANALYTICS=false
NEXT_PUBLIC_ENABLE_CHAT=true
NEXT_PUBLIC_ENABLE_INVESTOR_FEATURES=true
```

Get the actual values from:
```bash
supabase status
```

## Database Schema Overview

### Core Tables

1. **users** - User authentication and basic info
2. **profiles** - Extended user profile information
3. **user_roles** - User role assignments (idea_owner, builder, investor, etc.)
4. **ideas** - Idea posts with metadata
5. **idea_attachments** - File attachments for ideas
6. **idea_drafts** - Draft ideas saved by users
7. **applications** - Applications to join ideas
8. **nda_consents** - NDA consent tracking
9. **message_threads** - Message conversation threads
10. **messages** - Individual messages
11. **message_attachments** - File attachments for messages
12. **notifications** - User notifications
13. **subscriptions** - User subscription plans
14. **featured_boosts** - Featured idea promotions
15. **wallet_transactions** - Mock wallet transactions (UI only)
16. **investor_holds** - Mock investor holds (UI only)
17. **flags_reports** - Content moderation reports
18. **admin_audit_logs** - Admin action logs
19. **saved_items** - User saved items
20. **connections** - User connections/follows
21. **message_quotas** - Message sending quotas

### Key Features

- **Row Level Security (RLS)** - All tables have RLS enabled with appropriate policies
- **Full-text Search** - Ideas are searchable using PostgreSQL's full-text search
- **Custom Functions** - Automated reputation scoring, quota management, trending algorithms
- **Triggers** - Automatic updates for view counts, application counts, reputation scores
- **Indexes** - Optimized for common query patterns

## Storage Buckets

1. **avatars** - User profile pictures (public)
2. **idea-attachments** - Idea-related files (private, NDA-gated)
3. **message-attachments** - Message file attachments (private)
4. **kyc-documents** - KYC verification documents (private)
5. **portfolio-files** - User portfolio files (public)

## Authentication Configuration

### Email Authentication
- Enabled by default
- Email confirmation required
- Password reset functionality

### Social Authentication
- Google (configurable)
- LinkedIn (configurable)
- GitHub (configurable)

### Phone Authentication
- SMS verification (requires Twilio setup)
- OTP-based authentication

## Security Features

### Row Level Security (RLS)
- Users can only access their own data
- Public ideas are viewable by everyone
- Gated ideas require NDA consent
- Private ideas are only viewable by owners

### Data Protection
- Soft deletes for user data
- Audit logging for admin actions
- IP address tracking for NDA consents
- Encrypted file storage

### Rate Limiting
- API rate limits configured
- Message quotas for free users
- Application limits per user

## Custom Functions

### Reputation System
- `calculate_reputation_score(user_id)` - Calculates user reputation
- `update_user_reputation(user_id)` - Updates user reputation score

### Quota Management
- `check_message_quota(user_id)` - Checks if user can send messages
- `increment_message_quota(user_id)` - Increments message usage
- `reset_monthly_quotas()` - Resets monthly quotas

### Search and Discovery
- `search_ideas(query, filters)` - Full-text search with filters
- `get_trending_ideas(limit)` - Gets trending ideas based on activity

### Analytics
- `get_user_dashboard(user_id)` - Gets user dashboard data
- `increment_view_count(idea_id)` - Increments idea view count

## Sample Data

The seed script includes:
- 10 sample users with different roles
- 5 sample ideas across different industries
- 10 sample applications with various statuses
- 5 message threads with conversations
- Sample notifications and connections
- NDA consents for gated ideas

## Development Workflow

### Making Schema Changes

1. Update `supabase/schema.sql`
2. Run `supabase db reset` to apply changes
3. Update TypeScript types in `src/lib/types/index.ts`

### Adding New Functions

1. Add function to `supabase/functions.sql`
2. Run `supabase db push` to apply
3. Update utility functions in `src/lib/supabase/utils.ts`

### Testing

1. Use Supabase Studio for database queries
2. Test API endpoints with the built-in API docs
3. Use the sample data for development

## Production Deployment

### Supabase Cloud

1. Create a new project on [supabase.com](https://supabase.com)
2. Get your project URL and API keys
3. Update environment variables
4. Run migrations:
   ```bash
   supabase db push --db-url "your-production-db-url"
   ```

### Environment Variables for Production

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-production-anon-key
SUPABASE_SERVICE_KEY=your-production-service-key
```

## Troubleshooting

### Common Issues

1. **Port conflicts**: Make sure ports 54321-54324 are available
2. **Database connection**: Check if PostgreSQL is running
3. **RLS policies**: Verify policies are correctly applied
4. **Storage permissions**: Check bucket policies

### Useful Commands

```bash
# Check Supabase status
supabase status

# View logs
supabase logs

# Reset database
supabase db reset

# Stop Supabase
supabase stop

# Start Supabase
supabase start
```

### Getting Help

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Discord](https://discord.supabase.com)
- [GitHub Issues](https://github.com/supabase/supabase/issues)

## Next Steps

After completing the Supabase setup:

1. ✅ Task 2 Complete: Supabase project initialized
2. 🔄 Task 3: Implement authentication flows
3. 🔄 Task 4: Create database schema (already done)
4. 🔄 Task 5: Build onboarding wizard

The foundation is now ready for building the authentication system and user interface components!
