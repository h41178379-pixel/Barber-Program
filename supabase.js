// استيراد مكتبة Supabase من الـ CDN عبر ES Modules
import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm';

// القيم المعرفة للمشروع (Publishable / Anon Key آمنة للاستخدام في الواجهة الأمامية)
const SUPABASE_URL = 'https://boqqafnnolqgxgpiaakf.supabase.co';
const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_FAVhiC7xygKQTc5j0t6vmA_4Xkk9dq_';

if (!SUPABASE_URL || !SUPABASE_PUBLISHABLE_KEY) {
  console.error('تحذير: متغيرات الاتصال بـ Supabase غير مُعرفة بشكل صحيح.');
}

// إنشاء وإنطاق كائن الاتصال Supabase Client
export const supabase = createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);
