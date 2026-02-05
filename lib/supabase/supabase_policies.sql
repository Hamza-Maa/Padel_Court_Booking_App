-- RallyUp Padel Court Booking - Row Level Security Policies

-- Enable RLS on all tables
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bookings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.point_transactions ENABLE ROW LEVEL SECURITY;

-- Users table policies
CREATE POLICY "Users can view all users" 
  ON public.users FOR SELECT 
  TO authenticated 
  USING (true);

CREATE POLICY "Users can insert their own profile" 
  ON public.users FOR INSERT 
  TO authenticated 
  WITH CHECK (true);

CREATE POLICY "Users can update their own profile" 
  ON public.users FOR UPDATE 
  TO authenticated 
  USING (auth.uid() = id)
  WITH CHECK (true);

CREATE POLICY "Admins can update any user" 
  ON public.users FOR UPDATE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Users can delete their own profile" 
  ON public.users FOR DELETE 
  TO authenticated 
  USING (auth.uid() = id);

-- Courts table policies
CREATE POLICY "Anyone can view courts" 
  ON public.courts FOR SELECT 
  TO authenticated 
  USING (true);

CREATE POLICY "Admins can insert courts" 
  ON public.courts FOR INSERT 
  TO authenticated 
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Admins can update courts" 
  ON public.courts FOR UPDATE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Admins can delete courts" 
  ON public.courts FOR DELETE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

-- Bookings table policies
CREATE POLICY "Users can view all bookings" 
  ON public.bookings FOR SELECT 
  TO authenticated 
  USING (true);

CREATE POLICY "Users can insert their own bookings" 
  ON public.bookings FOR INSERT 
  TO authenticated 
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own bookings" 
  ON public.bookings FOR UPDATE 
  TO authenticated 
  USING (auth.uid() = user_id);

CREATE POLICY "Admins can update any booking" 
  ON public.bookings FOR UPDATE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Users can delete their own bookings" 
  ON public.bookings FOR DELETE 
  TO authenticated 
  USING (auth.uid() = user_id);

CREATE POLICY "Admins can delete any booking" 
  ON public.bookings FOR DELETE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

-- Point Transactions table policies
CREATE POLICY "Users can view all point transactions" 
  ON public.point_transactions FOR SELECT 
  TO authenticated 
  USING (true);

CREATE POLICY "Users can insert their own point transactions" 
  ON public.point_transactions FOR INSERT 
  TO authenticated 
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Admins can insert any point transaction" 
  ON public.point_transactions FOR INSERT 
  TO authenticated 
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Admins can update point transactions" 
  ON public.point_transactions FOR UPDATE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );

CREATE POLICY "Admins can delete point transactions" 
  ON public.point_transactions FOR DELETE 
  TO authenticated 
  USING (
    EXISTS (
      SELECT 1 FROM public.users 
      WHERE id = auth.uid() AND is_admin = true
    )
  );
