-- Keep login timestamp RPC callable only by signed-in users.
-- The function body uses auth.uid() to update only the caller's profile.
REVOKE ALL ON FUNCTION public.record_last_login() FROM PUBLIC;
REVOKE ALL ON FUNCTION public.record_last_login() FROM anon;
GRANT EXECUTE ON FUNCTION public.record_last_login() TO authenticated;
