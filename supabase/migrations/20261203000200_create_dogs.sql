CREATE TABLE public.dogs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID NOT NULL DEFAULT auth.uid()
        REFERENCES public.profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    breed TEXT,
    birth_date DATE,
    sex TEXT CHECK (sex IN ('male', 'female')),
    weight_kg NUMERIC(6,2) CHECK (weight_kg > 0),
    size TEXT CHECK (
        size IN ('toy', 'small', 'medium', 'large', 'giant')
    ),
    is_sterilised BOOLEAN,
    avatar_url TEXT,
    bio TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_dogs_owner_id
ON public.dogs(owner_id);

ALTER TABLE public.dogs ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON public.dogs FROM anon, authenticated;

GRANT SELECT, INSERT, UPDATE, DELETE
ON public.dogs TO authenticated;

CREATE POLICY "Owners manage their own dogs"
ON public.dogs
FOR ALL
TO authenticated
USING (auth.uid() = owner_id)
WITH CHECK (auth.uid() = owner_id);
