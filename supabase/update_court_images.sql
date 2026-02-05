-- Update court images to use Unsplash URLs (no upload needed)
UPDATE courts
SET photo_url = CASE
  WHEN id = 'court-001' THEN 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=800'
  WHEN id = 'court-002' THEN 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=800'
  WHEN id = 'court-003' THEN 'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=800'
  WHEN id = 'court-004' THEN 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=800'
  WHEN id = 'court-005' THEN 'https://images.unsplash.com/photo-1617882309308-fce512548c7d?w=800'
END
WHERE id IN ('court-001', 'court-002', 'court-003', 'court-004', 'court-005');

-- Verify the update
SELECT id, name, photo_url FROM courts ORDER BY name;
