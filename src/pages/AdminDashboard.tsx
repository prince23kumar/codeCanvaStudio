import { useEffect, useState } from 'react';
import { supabase } from '@/lib/supabase';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { cn } from '@/lib/utils';
import { Briefcase, MessageSquare, Settings, TrendingUp } from 'lucide-react';

const AdminDashboard = () => {
  const [stats, setStats] = useState({
    portfolioItems: 0,
    services: 0,
    contacts: 0,
    newContacts: 0,
    clients: 0,
  });

  useEffect(() => {
    fetchStats();
  }, []);

  const fetchStats = async () => {
    try {
      const [portfolioRes, servicesRes, contactsRes, newContactsRes, clientsRes] = await Promise.all([
        supabase.from('portfolio').select('id', { count: 'exact', head: true }),
        supabase.from('services').select('id', { count: 'exact', head: true }),
        supabase.from('contacts').select('id', { count: 'exact', head: true }),
        supabase.from('contacts').select('id', { count: 'exact', head: true }).eq('status', 'new'),
        supabase.from('clients').select('id', { count: 'exact', head: true }),
      ]);

      setStats({
        portfolioItems: portfolioRes.count || 0,
        services: servicesRes.count || 0,
        contacts: contactsRes.count || 0,
        newContacts: newContactsRes.count || 0,
        clients: clientsRes.count || 0,
      });
    } catch (error) {
      console.error('Error fetching stats:', error);
    }
  };

  const statCards = [
    {
      title: 'Portfolio Items',
      value: stats.portfolioItems,
      icon: Briefcase,
      color: 'text-blue-500',
    },
    {
      title: 'Services',
      value: stats.services,
      icon: Settings,
      color: 'text-green-500',
    },
    {
      title: 'Total Contacts',
      value: stats.contacts,
      icon: MessageSquare,
      color: 'text-purple-500',
    },
    {
      title: 'New Messages',
      value: stats.newContacts,
      icon: TrendingUp,
      color: 'text-orange-500',
    },
  ];

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-3xl font-bold">Dashboard</h1>
        <p className="text-muted-foreground mt-2">
          Welcome to your admin panel
        </p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4">
        {statCards.map((stat) => {
          const Icon = stat.icon;
          return (
            <Card key={stat.title}>
              <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
                <CardTitle className="text-sm font-medium">
                  {stat.title}
                </CardTitle>
                <Icon className={cn('h-4 w-4', stat.color)} />
              </CardHeader>
              <CardContent>
                <div className="text-2xl font-bold">{stat.value}</div>
              </CardContent>
            </Card>
          );
        })}
      </div>
    </div>
  );
};

export default AdminDashboard;
