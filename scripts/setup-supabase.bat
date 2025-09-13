@echo off
REM VSpark Supabase Setup Script for Windows
REM This script sets up the Supabase project with all necessary configurations

echo 🚀 Setting up VSpark Supabase project...

REM Check if Supabase CLI is installed
supabase --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Supabase CLI is not installed. Please install it first:
    echo npm install -g supabase
    pause
    exit /b 1
)

echo ✅ Supabase CLI is installed

REM Check if user is logged in to Supabase
supabase projects list >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Please login to Supabase first:
    echo supabase login
    pause
    exit /b 1
)

echo ✅ Supabase CLI is authenticated

REM Initialize Supabase project if not already initialized
if not exist "supabase\config.toml" (
    echo 📁 Initializing Supabase project...
    supabase init
) else (
    echo ✅ Supabase project already initialized
)

REM Start local Supabase instance
echo 🔄 Starting local Supabase instance...
supabase start

echo ✅ Supabase setup complete!
echo.
echo 🎉 Your VSpark project is ready!
echo.
echo 📋 Next steps:
echo 1. Update the SUPABASE_SERVICE_KEY in .env.local with your actual service key
echo 2. Update NEXTAUTH_SECRET with a secure random string
echo 3. Run 'npm run dev' to start the development server
echo 4. Visit http://localhost:3000 to see your app
echo 5. Visit http://localhost:54323 to access Supabase Studio
echo.
echo 🔗 Useful links:
echo - Supabase Studio: http://localhost:54323
echo - API Documentation: http://localhost:54321/docs
echo - Database: postgresql://postgres:postgres@localhost:54322/postgres
echo.
echo 📚 Documentation:
echo - Supabase Docs: https://supabase.com/docs
echo - Next.js Docs: https://nextjs.org/docs
echo - shadcn/ui Docs: https://ui.shadcn.com

pause
