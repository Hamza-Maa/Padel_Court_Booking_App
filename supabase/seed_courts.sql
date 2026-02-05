-- Seed data for Courts
-- Insert 5 padel courts with complete information

INSERT INTO courts (id, name, description, photo_url, price_per_hour, created_at, updated_at)
VALUES
  (
    'court-001',
    'Center Court',
    'Our premium center court featuring panoramic glass walls and professional lighting. Perfect for competitive matches and tournaments. High-quality synthetic turf ensures optimal ball bounce and player safety.',
    'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=800',
    50.00,
    NOW(),
    NOW()
  ),
  (
    'court-002',
    'Court Blue',
    'Professional indoor court with advanced LED lighting system and climate control. Designed with acoustic panels for reduced noise. Ideal for training sessions and club matches.',
    'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=800',
    45.00,
    NOW(),
    NOW()
  ),
  (
    'court-003',
    'Sunset Court',
    'Outdoor court with stunning sunset views and natural lighting. Features premium turf surface and reinforced glass walls. Great for evening games and social matches.',
    'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=800',
    40.00,
    NOW(),
    NOW()
  ),
  (
    'court-004',
    'Elite Court',
    'State-of-the-art facility with professional-grade equipment and premium amenities. Includes spectator seating and video recording capabilities. Perfect for high-level competitions.',
    'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=800',
    55.00,
    NOW(),
    NOW()
  ),
  (
    'court-005',
    'Family Court',
    'Family-friendly court designed for players of all skill levels. Features softer surface ideal for beginners and children. Includes equipment rental and coaching services available.',
    'https://images.unsplash.com/photo-1617882309308-fce512548c7d?w=800',
    35.00,
    NOW(),
    NOW()
  );

-- Verify the inserted data
SELECT * FROM courts ORDER BY name;
