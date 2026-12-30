// Supabase UMD client configuration (Bulletproof local and remote)
const SUPABASE_URL = 'https://boqqafnnolqgxgpiaakf.supabase.co';
const SUPABASE_PUBLISHABLE_KEY = 'sb_publishable_FAVhiC7xygKQTc5j0t6vmA_4Xkk9dq_';

let supabaseClient = null;
try {
    if (window.supabase && typeof window.supabase.createClient === 'function') {
        supabaseClient = window.supabase.createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);
    } else {
        console.warn('Supabase UMD library not detected on window.supabase. Using offline fallback mode.');
    }
} catch (err) {
    console.error('Error initializing Supabase client:', err);
}

window.supabaseInstance = supabaseClient;
