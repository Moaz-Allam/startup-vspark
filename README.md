# VSpark - Connect Ideas with Builders

A modern platform where idea owners, builders, and investors come together to turn ideas into reality. Built with Next.js 14, TypeScript, Tailwind CSS, and shadcn/ui.

## 🚀 Features

- **Idea Sharing**: Post and discover innovative ideas
- **Team Building**: Connect with talented builders and developers
- **Investment Opportunities**: Access funding and investor networks
- **NDA Protection**: Secure idea sharing with consent tracking
- **Real-time Messaging**: Communicate with your team
- **Profile Verification**: Build trust with verified profiles

## 🛠️ Tech Stack

- **Frontend**: Next.js 14 (App Router), TypeScript, Tailwind CSS
- **UI Components**: shadcn/ui with violet theme
- **State Management**: Zustand
- **Backend**: Supabase (PostgreSQL + Auth + Storage)
- **Styling**: Tailwind CSS with custom violet theme
- **Forms**: React Hook Form + Zod validation
- **Icons**: Lucide React

## 📋 Prerequisites

- Node.js 18+
- npm or yarn
- Supabase account (for backend services)

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone <repository-url>
cd vspark
```

### 2. Install dependencies

```bash
npm install
```

### 3. Environment Setup

Copy the environment example file and fill in your values:

```bash
cp env.example .env.local
```

Update `.env.local` with your Supabase credentials:

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url_here
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
SUPABASE_SERVICE_KEY=your_supabase_service_key_here
```

### 4. Run the development server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

## 📁 Project Structure

```
src/
├── app/                    # Next.js App Router pages
├── components/
│   ├── ui/                # shadcn/ui components
│   ├── layout/            # Layout components
│   └── forms/             # Form components
├── lib/
│   ├── hooks/             # Custom React hooks
│   ├── stores/            # Zustand stores
│   ├── types/             # TypeScript type definitions
│   └── utils/             # Utility functions
```

## 🎨 Theme

The project uses a custom violet theme with:
- Primary color: Violet (HSL: 262.1 83.3% 57.8%)
- Dark mode support
- Consistent design system with shadcn/ui

## 📝 Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint
- `npm run type-check` - Run TypeScript type checking

## 🚧 Development Status

**Task 1 Complete**: ✅ Next.js 14 + App Router + Tailwind CSS (Violet Theme) + shadcn/ui

### Next Steps:
- [ ] Initialize Supabase project
- [ ] Implement authentication flows
- [ ] Create database schema
- [ ] Build onboarding wizard
- [ ] Develop dashboard and core features

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Next.js](https://nextjs.org/) for the amazing React framework
- [shadcn/ui](https://ui.shadcn.com/) for the beautiful component library
- [Tailwind CSS](https://tailwindcss.com/) for the utility-first CSS framework
- [Supabase](https://supabase.com/) for the backend-as-a-service platform
