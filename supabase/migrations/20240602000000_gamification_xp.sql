-- Create a function to atomically increment XP
CREATE OR REPLACE FUNCTION award_xp(p_amount INT)
RETURNS VOID AS $$
BEGIN
    UPDATE profiles
    SET total_xp = total_xp + p_amount
    WHERE id = auth.uid();
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
