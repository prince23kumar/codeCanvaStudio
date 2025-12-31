import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error('Missing Supabase environment variables');
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

// Database types
export interface Portfolio {
  id: string;
  title: string;
  description: string;
  image_url: string;
  category: string;
  tags: string[];
  project_url?: string;
  created_at: string;
  updated_at: string;
}

export interface Service {
  id: string;
  title: string;
  description: string;
  icon: string;
  features: string[];
  created_at: string;
  updated_at: string;
}

export interface Contact {
  id: string;
  name: string;
  email: string;
  phone?: string;
  message: string;
  created_at: string;
  status: 'new' | 'read' | 'replied';
}

export interface Author {
  id: string;
  name: string;
  title: string;
  bio: string;
  image_url: string;
  email: string;
  linkedin?: string;
  twitter?: string;
  github?: string;
  created_at: string;
  updated_at: string;
}
