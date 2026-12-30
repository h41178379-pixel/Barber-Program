// Supabase UMD client configuration (Bulletproof for Vercel & Browser)
const SUPABASE_URL = "https://boqqafnnolqgxgpiaakf.supabase.co";
const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_FAVhiC7xygKQTc5j0t6vmA_4Xkk9dq_";

let supabaseClient = null;

try {
    if (window.supabase && typeof window.supabase.createClient === 'function') {
        supabaseClient = window.supabase.createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY, {
            auth: { persistSession: true, autoRefreshToken: true },
            db: { schema: 'public' }
        });
    } else {
        console.warn('Supabase UMD script not found on window.supabase.');
    }
} catch (err) {
    console.error('Supabase initialization error:', err);
}

window.supabaseInstance = supabaseClient;
