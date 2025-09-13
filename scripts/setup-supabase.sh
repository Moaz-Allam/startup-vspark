#!/bin/bash

# VSpark Supabase Setup Script
# This script sets up the Supabase project with all necessary configurations

set -e

echo "🚀 Setting up VSpark Supabase project..."

# Check if Supabase CLI is installed
if ! command -v supabase &> /dev/null; then
    echo "❌ Supabase CLI is not installed. Please install it first:"
    echo "npm install -g supabase"
    exit 1
fi

# Check if user is logged in to Supabase
if ! supabase projects list &> /dev/null; then
    echo "❌ Please login to Supabase first:"
    echo "supabase login"
    exit 1
fi

echo "✅ Supabase CLI is installed and authenticated"

# Initialize Supabase project if not already initialized
if [ ! -f "supabase/config.toml" ]; then
    echo "📁 Initializing Supabase project..."
    supabase init
else
    echo "✅ Supabase project already initialized"
fi

# Start local Supabase instance
echo "🔄 Starting local Supabase instance..."
supabase start

# Get the local Supabase URL and keys
echo "📋 Getting local Supabase configuration..."
SUPABASE_URL=$(supabase status | grep "API URL" | awk '{print $3}')
SUPABASE_ANON_KEY=$(supabase status | grep "anon key" | awk '{print $3}')

echo "🔑 Supabase URL: $SUPABASE_URL"
echo "🔑 Supabase Anon Key: $SUPABASE_ANON_KEY"

# Create .env.local file with Supabase configuration
echo "📝 Creating .env.local file..."
cat > .env.local << EOF
# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=$SUPABASE_URL
NEXT_PUBLIC_SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY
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
EOF

echo "✅ .env.local file created"

# Apply database schema
echo "🗄️ Applying database schema..."
supabase db reset

# Apply custom functions
echo "⚙️ Applying custom functions..."
supabase db push

# Create storage buckets
echo "📦 Creating storage buckets..."
psql "$SUPABASE_URL" -c "$(cat supabase/storage.sql)"

# Seed the database
echo "🌱 Seeding database with sample data..."
psql "$SUPABASE_URL" -c "$(cat supabase/seed.sql)"

echo "✅ Supabase setup complete!"
echo ""
echo "🎉 Your VSpark project is ready!"
echo ""
echo "📋 Next steps:"
echo "1. Update the SUPABASE_SERVICE_KEY in .env.local with your actual service key"
echo "2. Update NEXTAUTH_SECRET with a secure random string"
echo "3. Run 'npm run dev' to start the development server"
echo "4. Visit http://localhost:3000 to see your app"
echo "5. Visit http://localhost:54323 to access Supabase Studio"
echo ""
echo "🔗 Useful links:"
echo "- Supabase Studio: http://localhost:54323"
echo "- API Documentation: http://localhost:54321/docs"
echo "- Database: postgresql://postgres:postgres@localhost:54322/postgres"
echo ""
echo "📚 Documentation:"
echo "- Supabase Docs: https://supabase.com/docs"
echo "- Next.js Docs: https://nextjs.org/docs"
echo "- shadcn/ui Docs: https://ui.shadcn.com"
