import { useEffect, useState } from 'react';
import { supabase, Author } from '@/lib/supabase';
import { Github, Linkedin, Twitter, Mail } from 'lucide-react';
import { Button } from './ui/button';

const About = () => {
  const [author, setAuthor] = useState<Author | null>(null);

  useEffect(() => {
    fetchAuthor();
  }, []);

  const fetchAuthor = async () => {
    try {
      const { data, error } = await supabase
        .from('author')
        .select('*')
        .single();

      if (error && error.code !== 'PGRST116') throw error;
      if (data) setAuthor(data);
    } catch (error) {
      console.error('Error fetching author:', error);
    }
  };

  if (!author) return null;

  return (
    <section id="about" className="py-24 bg-muted/50">
      <div className="container mx-auto px-4 max-w-6xl">
        <div className="text-center mb-16">
          <h2 className="text-4xl font-bold mb-4">About the Author</h2>
          <div className="w-20 h-1 bg-primary mx-auto"></div>
        </div>

        <div className="grid md:grid-cols-2 gap-12 items-center">
          <div className="order-2 md:order-1">
            <h3 className="text-3xl font-bold mb-2">{author.name}</h3>
            <p className="text-xl text-primary mb-6">{author.title}</p>
            <p className="text-muted-foreground leading-relaxed mb-8 whitespace-pre-line">
              {author.bio}
            </p>

            <div className="flex gap-4">
              {author.email && (
                <Button variant="outline" size="icon" asChild>
                  <a href={`mailto:${author.email}`} target="_blank" rel="noopener noreferrer">
                    <Mail className="h-5 w-5" />
                  </a>
                </Button>
              )}
              {author.linkedin && (
                <Button variant="outline" size="icon" asChild>
                  <a href={author.linkedin} target="_blank" rel="noopener noreferrer">
                    <Linkedin className="h-5 w-5" />
                  </a>
                </Button>
              )}
              {author.twitter && (
                <Button variant="outline" size="icon" asChild>
                  <a href={author.twitter} target="_blank" rel="noopener noreferrer">
                    <Twitter className="h-5 w-5" />
                  </a>
                </Button>
              )}
              {author.github && (
                <Button variant="outline" size="icon" asChild>
                  <a href={author.github} target="_blank" rel="noopener noreferrer">
                    <Github className="h-5 w-5" />
                  </a>
                </Button>
              )}
            </div>
          </div>

          <div className="order-1 md:order-2">
            <div className="relative">
              <div className="absolute inset-0 bg-primary/20 rounded-2xl blur-3xl"></div>
              <img
                src={author.image_url}
                alt={author.name}
                className="relative rounded-2xl w-full h-auto shadow-2xl"
              />
            </div>
          </div>
        </div>
      </div>
    </section>
  );
};

export default About;
