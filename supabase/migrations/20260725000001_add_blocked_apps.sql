-- Add blocked_apps column to focus_preferences
ALTER TABLE focus_preferences ADD COLUMN blocked_apps text[] DEFAULT '{}';
