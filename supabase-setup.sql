-- Supabase Database Setup for Code Canvas Studio
-- Run this SQL in your Supabase SQL Editor

-- IMPORTANT: After running this SQL, create an admin user:
-- Go to Authentication > Users > Add User
-- Email: princesocial04@gmail.com
-- Password: PrinceTrisha123@
-- ✓ Auto Confirm User

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Portfolio Table
CREATE TABLE IF NOT EXISTS portfolio (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    image_url TEXT NOT NULL,
    category TEXT NOT NULL,
    tags TEXT[] DEFAULT '{}',
    project_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Services Table
CREATE TABLE IF NOT EXISTS services (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    icon TEXT NOT NULL,
    features TEXT[] DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Contacts Table
CREATE TABLE IF NOT EXISTS contacts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT,
    message TEXT NOT NULL,
    status TEXT DEFAULT 'new' CHECK (status IN ('new', 'read', 'replied')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Author Table
CREATE TABLE IF NOT EXISTS author (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL,
    title TEXT NOT NULL,
    bio TEXT NOT NULL,
    image_url TEXT NOT NULL,
    email TEXT NOT NULL,
    linkedin TEXT,
    twitter TEXT,
    github TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Clients Table (Trusted By section)
CREATE TABLE IF NOT EXISTS clients (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL,
    logo_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_portfolio_category ON portfolio(category);
CREATE INDEX IF NOT EXISTS idx_portfolio_created_at ON portfolio(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_contacts_status ON contacts(status);
CREATE INDEX IF NOT EXISTS idx_contacts_created_at ON contacts(created_at DESC);

-- Enable Row Level Security (RLS)
ALTER TABLE portfolio ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE contacts ENABLE ROW LEVEL SECURITY;
ALTER TABLE author ENABLE ROW LEVEL SECURITY;
ALTER TABLE clients ENABLE ROW LEVEL SECURITY;

-- Public read access for all tables (for frontend display)
CREATE POLICY "Public read access for portfolio" ON portfolio
    FOR SELECT USING (true);

CREATE POLICY "Public read access for services" ON services
    FOR SELECT USING (true);

CREATE POLICY "Public read access for author" ON author
    FOR SELECT USING (true);

CREATE POLICY "Public read access for clients" ON clients
    FOR SELECT USING (true);

-- Public insert access for contacts (for contact form)
CREATE POLICY "Public insert access for contacts" ON contacts
    FOR INSERT WITH CHECK (true);

-- Admin write access for all tables (requires authentication)
CREATE POLICY "Admin full access for portfolio" ON portfolio
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Admin full access for services" ON services
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Admin full access for contacts" ON contacts
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Admin full access for author" ON author
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Admin full access for clients" ON clients
    FOR ALL USING (auth.role() = 'authenticated');

-- Function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers for updated_at
CREATE TRIGGER update_portfolio_updated_at BEFORE UPDATE ON portfolio
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_services_updated_at BEFORE UPDATE ON services
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_author_updated_at BEFORE UPDATE ON author
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert some sample data (optional)
-- You can remove this section if you prefer to add data through the admin panel

-- Sample Portfolio Item
INSERT INTO portfolio (title, description, image_url, category, tags, project_url)
VALUES (
    'Sample Project',
    'This is a sample project to demonstrate the portfolio functionality.',
    'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800',
    'Web Development',
    ARRAY['React', 'TypeScript', 'Tailwind'],
    'https://example.com'
);

-- Sample Service
INSERT INTO services (title, description, icon, features)
VALUES (
    'Web Development',
    'Full-stack web development services using modern technologies.',
    'Code',
    ARRAY['React', 'Node.js', 'Database Design', 'API Development']
);

-- Sample Author (Add your own information)
INSERT INTO author (name, title, bio, image_url, email, linkedin, github)
VALUES (
    'Your Name',
    'Full Stack Developer',
    'Passionate developer with expertise in modern web technologies. Experienced in building scalable applications and creating beautiful user interfaces.',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800',
    'your.email@example.com',
    'https://linkedin.com/in/yourprofile',
    'https://github.com/yourprofile'
);

-- Sample Clients
INSERT INTO clients (name, logo_url) VALUES
    ('TechCorp', NULL),
    ('DesignHub', NULL),
    ('StartupX', NULL),
    ('InnovateCo', NULL),
    ('BrandWorks', NULL),
    ('DigitalFlow', NULL);
