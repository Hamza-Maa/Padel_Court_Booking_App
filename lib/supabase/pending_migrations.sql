-- Add code column to bookings table
ALTER TABLE public.bookings 
ADD COLUMN IF NOT EXISTS code TEXT;

-- Update existing bookings with unique codes
DO $$
DECLARE
  booking_record RECORD;
  generated_code TEXT;
BEGIN
  FOR booking_record IN SELECT id FROM public.bookings WHERE code IS NULL
  LOOP
    generated_code := UPPER(SUBSTRING(MD5(booking_record.id::TEXT || NOW()::TEXT), 1, 9));
    UPDATE public.bookings 
    SET code = generated_code 
    WHERE id = booking_record.id;
  END LOOP;
END $$;

-- Make code NOT NULL and UNIQUE after backfilling
ALTER TABLE public.bookings 
ALTER COLUMN code SET NOT NULL;

ALTER TABLE public.bookings 
ADD CONSTRAINT bookings_code_unique UNIQUE (code);

-- Create index for code column
CREATE INDEX IF NOT EXISTS idx_bookings_code ON public.bookings(code);
