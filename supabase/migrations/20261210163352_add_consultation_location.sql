/*
# Add consultation location

1. Modified table
- consultation_requests gains city and country text columns for the visitor's location.
- Existing requests remain unchanged; historical locations may be unknown.
2. Validation
- New and updated requests must contain nonblank city and country values.
- Checks are not validated against historical requests so existing data is preserved.
3. Security
- Existing row-level security and insert-only public access policies remain unchanged.
- Explicit insert privileges cover the new columns for anonymous and authenticated visitors.
*/
ALTER TABLE public.consultation_requests ADD COLUMN IF NOT EXISTS city text;
ALTER TABLE public.consultation_requests ADD COLUMN IF NOT EXISTS country text;
DO $$ BEGIN
IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'consultation_location_required' AND conrelid = 'public.consultation_requests'::regclass) THEN
ALTER TABLE public.consultation_requests ADD CONSTRAINT consultation_location_required CHECK (city IS NOT NULL AND length(btrim(city)) > 0 AND country IS NOT NULL AND length(btrim(country)) > 0) NOT VALID;
END IF;
END $$;
GRANT INSERT (city, country) ON public.consultation_requests TO anon, authenticated;