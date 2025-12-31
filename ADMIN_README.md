# Code Canvas Studio - Admin Panel & Supabase Integration

This project now includes a full admin panel with Supabase backend integration.

## Features

### Frontend
- Responsive portfolio website
- Dynamic content from Supabase
- About/Author section with social links

### Admin Panel
- Secure authentication
- Dashboard with statistics
- Portfolio management (CRUD operations)
- Contact message management
- Author information management

## Setup Instructions

### 1. Install Dependencies
```bash
npm install
```

### 2. Supabase Setup

1. Create a new project at [supabase.com](https://supabase.com)
2. Go to **SQL Editor** and run the SQL script from `supabase-setup.sql`
3. Go to **Settings > API** and copy:
   - Project URL
   - Anon/Public Key

### 3. Environment Variables

Update the `.env` file with your Supabase credentials:

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 4. Create Admin User

In Supabase Dashboard:
1. Go to **Authentication > Users**
2. Click **Add User**
3. Create an admin account:
   - Email: princesocial04@gmail.com
   - Password: PrinceTrisha123@
   - ✓ Auto Confirm User

### 5. Run the Development Server

```bash
npm run dev
```

## Routes

### Public Routes
- `/` - Main website
- `/admin/login` - Admin login page

### Protected Admin Routes
- `/admin` - Dashboard
- `/admin/portfolio` - Manage portfolio items
- `/admin/contacts` - View and manage contact messages
- `/admin/author` - Update author information

## Database Tables

### Portfolio
- Store portfolio projects with images, descriptions, categories, and tags

### Services
- Manage services offered (if needed for future expansion)

### Contacts
- Contact form submissions with status tracking (new/read/replied)

### Author
- Author/About section information with social media links

## Security

- Row Level Security (RLS) enabled on all tables
- Public read access for portfolio, services, and author
- Public insert access for contacts (contact form)
- Admin operations require authentication
- Protected routes redirect to login if not authenticated

## Technologies Used

- **Frontend**: React, TypeScript, Tailwind CSS, shadcn/ui
- **Backend**: Supabase (PostgreSQL, Authentication, Real-time)
- **Routing**: React Router v6
- **State Management**: TanStack Query
- **Forms**: React Hook Form

## Admin Panel Features

### Dashboard
- Quick statistics overview
- Number of portfolio items, services, contacts
- New message count

### Portfolio Management
- Create, edit, and delete portfolio items
- Upload images via URL
- Add categories and tags
- Link to live projects

### Contact Management
- View all contact submissions
- Mark messages as read/replied
- Delete messages
- Sort by date

### Author Management
- Update personal information
- Add profile photo
- Link social media accounts (LinkedIn, Twitter, GitHub)
- Update bio and professional title

## Future Enhancements

- File upload for images (Supabase Storage)
- Services management page
- Analytics dashboard
- Email notifications for new contacts
- Bulk operations for portfolio items
- Image optimization
