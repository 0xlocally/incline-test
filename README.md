# Incline

Lead generation tool for commercial insurance brokers in Texas.

## Tech Stack

- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **Database**: Supabase (PostgreSQL)
- **AI**: Anthropic Claude API

## Getting Started

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```
3. Copy `.env.example` to `.env.local` and fill in your credentials:
   ```bash
   cp .env.example .env.local
   ```
4. Set up Supabase:
   - Create a new project at [supabase.com](https://supabase.com)
   - Run the migration in `supabase/migrations/001_initial_schema.sql`
   - Copy your project URL and anon key to `.env.local`
5. Run the development server:
   ```bash
   npm run dev
   ```

## Project Structure

```
src/
├── app/                 # Next.js App Router pages
├── lib/
│   └── supabase/        # Supabase client configuration
└── types/               # TypeScript type definitions
supabase/
└── migrations/          # Database migrations
```

## Database Schema

### `leads`
Stores business filings collected from Texas Secretary of State and other sources.

### `scores`
Stores AI-generated scores for prioritizing leads based on:
- Overall score
- Revenue potential
- Risk complexity
- Accessibility

## License

Private
