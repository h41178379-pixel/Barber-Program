-- ==========================================
-- صالون عمر (Omar Barber Shop) - Supabase Schema
-- ==========================================

-- 1. جدول الحلاقين (Barbers)
CREATE TABLE IF NOT EXISTS public.barbers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 2. جدول إعدادات الصالون (Settings)
CREATE TABLE IF NOT EXISTS public.settings (
    id SERIAL PRIMARY KEY,
    open_time TIME DEFAULT '15:00:00' NOT NULL,
    close_time TIME DEFAULT '00:00:00' NOT NULL,
    slot_duration_minutes INTEGER DEFAULT 30 NOT NULL,
    default_price NUMERIC(10, 2) DEFAULT 3.00 NOT NULL,
    admin_password TEXT DEFAULT 'omar1234' NOT NULL
);

-- 3. جدول الحجوزات (Bookings)
CREATE TABLE IF NOT EXISTS public.bookings (
    id SERIAL PRIMARY KEY,
    barber_id INTEGER REFERENCES public.barbers(id) ON DELETE CASCADE NOT NULL,
    customer_name TEXT NOT NULL,
    customer_phone TEXT NOT NULL,
    booking_date DATE NOT NULL,
    booking_time TIME NOT NULL,
    price NUMERIC(10, 2) DEFAULT 3.00 NOT NULL,
    status TEXT DEFAULT 'confirmed' CHECK (status IN ('confirmed', 'completed', 'cancelled')) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- قيد لمنع الحجز المزدوج لنفس الحلاق والتاريخ والوقت إذا لم يكن الحجز ملغى
CREATE UNIQUE INDEX IF NOT EXISTS unique_active_booking 
ON public.bookings (barber_id, booking_date, booking_time) 
WHERE status != 'cancelled';

-- 4. جدول الأوقات المغلقة بواسطة المدير (Blocked Slots)
CREATE TABLE IF NOT EXISTS public.blocked_slots (
    id SERIAL PRIMARY KEY,
    barber_id INTEGER REFERENCES public.barbers(id) ON DELETE CASCADE NOT NULL,
    block_date DATE NOT NULL,
    block_time TIME NOT NULL,
    reason TEXT DEFAULT 'مغلق من قبل الإدارة',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- قيد فريد للأوقات المغلقة لنفس الحلاق والتاريخ والوقت
CREATE UNIQUE INDEX IF NOT EXISTS unique_blocked_slot 
ON public.blocked_slots (barber_id, block_date, block_time);

-- ==========================================
-- إدخال البيانات الافتراضية (Seed Data)
-- ==========================================

-- إدخال الإعدادات الافتراضية
INSERT INTO public.settings (id, open_time, close_time, slot_duration_minutes, default_price, admin_password)
VALUES (1, '15:00:00', '00:00:00', 30, 3.00, 'omar1234')
ON CONFLICT (id) DO NOTHING;

-- إدخال الحلاقين الافتراضيين (محمد، عمر، علي)
INSERT INTO public.barbers (id, name, is_active)
VALUES 
    (1, 'محمد', TRUE),
    (2, 'عمر', TRUE),
    (3, 'علي', TRUE)
ON CONFLICT (id) DO NOTHING;

-- ==========================================
-- تفعيل أمان الصفوف (Row Level Security - RLS)
-- ==========================================

ALTER TABLE public.barbers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bookings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blocked_slots ENABLE ROW LEVEL SECURITY;

-- سياسات الوصول للعامة (الزبائن) والمدير
CREATE POLICY "Allow public read active barbers" ON public.barbers
    FOR SELECT USING (true);

CREATE POLICY "Allow public read settings" ON public.settings
    FOR SELECT USING (true);

CREATE POLICY "Allow public read bookings" ON public.bookings
    FOR SELECT USING (true);

CREATE POLICY "Allow public insert bookings" ON public.bookings
    FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update bookings" ON public.bookings
    FOR UPDATE USING (true) WITH CHECK (true);

CREATE POLICY "Allow public delete bookings" ON public.bookings
    FOR DELETE USING (true);

CREATE POLICY "Allow public read blocked slots" ON public.blocked_slots
    FOR SELECT USING (true);

-- سياسات التعديل الشاملة عبر المفتاح العام
CREATE POLICY "Allow all operations for barbers" ON public.barbers
    FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Allow all operations for settings" ON public.settings
    FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Allow all operations for bookings" ON public.bookings
    FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Allow all operations for blocked_slots" ON public.blocked_slots
    FOR ALL USING (true) WITH CHECK (true);
