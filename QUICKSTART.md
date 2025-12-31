# Quick Start Guide - Code Canvas Studio with Supabase

## 🚀 Setup Steps

### 1. Update Environment Variables
Open `.env` and add your Supabase credentials:
```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key
```

### 2. Setup Supabase Database
1. Go to your Supabase project: https://app.supabase.com
2. Navigate to **SQL Editor**
3. Copy and paste the entire content from `supabase-setup.sql`
4. Click **Run** to create all tables and policies

### 3. Create Admin User
1. In Supabase Dashboard, go to **Authentication > Users**
2. Click **Add User** → **Create new user**
3. Enter:
   - Email: `princesocial04@gmail.com`
   - Password: `PrinceTrisha123@`
   - ✅ Auto Confirm User
4. Click **Create User**

### 4. Start Development Server
```bash
npm run dev
```

## 📍 Access Points

### Public Website
- **URL**: http://localhost:5173
- **Features**: View portfolio, services, about section, contact form

### Admin Panel
- **Login URL**: http://localhost:5173/admin/login
- **Dashboard URL**: http://localhost:5173/admin
- **Email**: princesocial04@gmail.com
- **Password**: PrinceTrisha123@

## 🎯 Admin Panel Features

Once logged in, you can:
- ✅ **Dashboard**: View statistics
- ✅ **Portfolio**: Add/edit/delete portfolio items
- ✅ **Contacts**: View and manage contact form submissions
- ✅ **Author**: Update your personal information and bio

## 📝 Next Steps

1. **Update Author Info**: Go to `/admin/author` and add your details
2. **Add Portfolio Items**: Go to `/admin/portfolio` and create your projects
3. **Customize Content**: Edit the frontend components in `src/components/`
4. **Check Contacts**: Messages from the contact form appear in `/admin/contacts`

## 🔒 Security Notes

- Never commit your `.env` file (it's already in .gitignore)
- Use strong passwords for admin accounts
- Row Level Security (RLS) is enabled on all tables
- Only authenticated users can modify data

## 🆘 Troubleshooting

**Can't login?**
- Verify you created the user in Supabase Authentication
- Check that your `.env` has the correct credentials
- Make sure you clicked "Auto Confirm User"

**Database errors?**
- Ensure you ran the entire `supabase-setup.sql` script
- Check Supabase logs in the Dashboard

**Missing data?**
- Sample data is inserted by the SQL script
- You can add more through the admin panel

## 📚 Documentation

For detailed information, see [ADMIN_README.md](./ADMIN_README.md)

## 🎨 Customization

- **Styling**: Edit colors in `src/index.css`
- **Components**: Modify files in `src/components/`
- **Admin Panel**: Update pages in `src/pages/Admin*.tsx`

Enjoy building! 🚀
