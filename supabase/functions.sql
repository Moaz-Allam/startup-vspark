-- Function to increment view count for ideas
CREATE OR REPLACE FUNCTION increment_view_count(idea_id UUID)
RETURNS VOID AS $$
BEGIN
    UPDATE ideas 
    SET view_count = view_count + 1 
    WHERE id = idea_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to increment application count for ideas
CREATE OR REPLACE FUNCTION increment_application_count(idea_id UUID)
RETURNS VOID AS $$
BEGIN
    UPDATE ideas 
    SET application_count = application_count + 1 
    WHERE id = idea_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to decrement application count for ideas
CREATE OR REPLACE FUNCTION decrement_application_count(idea_id UUID)
RETURNS VOID AS $$
BEGIN
    UPDATE ideas 
    SET application_count = GREATEST(application_count - 1, 0) 
    WHERE id = idea_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to calculate user reputation score
CREATE OR REPLACE FUNCTION calculate_reputation_score(user_id UUID)
RETURNS INTEGER AS $$
DECLARE
    score INTEGER := 0;
    idea_count INTEGER;
    application_count INTEGER;
    accepted_applications INTEGER;
    profile_completeness INTEGER;
BEGIN
    -- Base score for having a profile
    score := 10;
    
    -- Count ideas posted
    SELECT COUNT(*) INTO idea_count
    FROM ideas 
    WHERE owner_id = user_id AND status = 'active';
    score := score + (idea_count * 5);
    
    -- Count applications made
    SELECT COUNT(*) INTO application_count
    FROM applications 
    WHERE applicant_id = user_id;
    score := score + (application_count * 2);
    
    -- Count accepted applications
    SELECT COUNT(*) INTO accepted_applications
    FROM applications 
    WHERE applicant_id = user_id AND status = 'accepted';
    score := score + (accepted_applications * 10);
    
    -- Profile completeness bonus
    SELECT 
        CASE 
            WHEN bio IS NOT NULL AND bio != '' THEN 5 ELSE 0
        END +
        CASE 
            WHEN array_length(skills, 1) > 0 THEN 5 ELSE 0
        END +
        CASE 
            WHEN array_length(expertise, 1) > 0 THEN 5 ELSE 0
        END +
        CASE 
            WHEN location IS NOT NULL AND location != '' THEN 3 ELSE 0
        END +
        CASE 
            WHEN title IS NOT NULL AND title != '' THEN 2 ELSE 0
        END
    INTO profile_completeness
    FROM profiles 
    WHERE profiles.user_id = calculate_reputation_score.user_id;
    
    score := score + profile_completeness;
    
    -- Cap the score at 100
    score := LEAST(score, 100);
    
    RETURN score;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to update user reputation
CREATE OR REPLACE FUNCTION update_user_reputation(user_id UUID)
RETURNS VOID AS $$
DECLARE
    new_score INTEGER;
BEGIN
    new_score := calculate_reputation_score(user_id);
    
    UPDATE profiles 
    SET reputation_score = new_score 
    WHERE profiles.user_id = update_user_reputation.user_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to check message quota
CREATE OR REPLACE FUNCTION check_message_quota(user_id UUID, quota_type VARCHAR DEFAULT 'monthly')
RETURNS BOOLEAN AS $$
DECLARE
    quota_record RECORD;
    user_subscription RECORD;
BEGIN
    -- Get user's quota
    SELECT * INTO quota_record
    FROM message_quotas 
    WHERE message_quotas.user_id = check_message_quota.user_id 
    AND message_quotas.quota_type = check_message_quota.quota_type;
    
    -- If no quota record exists, create one
    IF NOT FOUND THEN
        INSERT INTO message_quotas (user_id, quota_type, used, limit, reset_at)
        VALUES (check_message_quota.user_id, check_message_quota.quota_type, 0, 20, 
                date_trunc('month', NOW()) + INTERVAL '1 month');
        
        SELECT * INTO quota_record
        FROM message_quotas 
        WHERE message_quotas.user_id = check_message_quota.user_id 
        AND message_quotas.quota_type = check_message_quota.quota_type;
    END IF;
    
    -- Check if quota is exceeded
    IF quota_record.used >= quota_record.limit THEN
        -- Check if user has active subscription
        SELECT * INTO user_subscription
        FROM subscriptions 
        WHERE subscriptions.user_id = check_message_quota.user_id 
        AND subscriptions.status = 'active'
        AND (subscriptions.expires_at IS NULL OR subscriptions.expires_at > NOW());
        
        -- If no active subscription, quota is exceeded
        IF NOT FOUND THEN
            RETURN FALSE;
        END IF;
    END IF;
    
    RETURN TRUE;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to increment message quota usage
CREATE OR REPLACE FUNCTION increment_message_quota(user_id UUID, quota_type VARCHAR DEFAULT 'monthly')
RETURNS VOID AS $$
BEGIN
    -- Check if quota record exists
    IF NOT EXISTS (
        SELECT 1 FROM message_quotas 
        WHERE message_quotas.user_id = increment_message_quota.user_id 
        AND message_quotas.quota_type = increment_message_quota.quota_type
    ) THEN
        -- Create quota record
        INSERT INTO message_quotas (user_id, quota_type, used, limit, reset_at)
        VALUES (increment_message_quota.user_id, increment_message_quota.quota_type, 1, 20, 
                date_trunc('month', NOW()) + INTERVAL '1 month');
    ELSE
        -- Increment usage
        UPDATE message_quotas 
        SET used = used + 1 
        WHERE message_quotas.user_id = increment_message_quota.user_id 
        AND message_quotas.quota_type = increment_message_quota.quota_type;
    END IF;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to reset monthly quotas
CREATE OR REPLACE FUNCTION reset_monthly_quotas()
RETURNS VOID AS $$
BEGIN
    UPDATE message_quotas 
    SET used = 0, reset_at = date_trunc('month', NOW()) + INTERVAL '1 month'
    WHERE quota_type = 'monthly' 
    AND reset_at <= NOW();
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to get trending ideas
CREATE OR REPLACE FUNCTION get_trending_ideas(limit_count INTEGER DEFAULT 10)
RETURNS TABLE (
    id UUID,
    title VARCHAR,
    one_liner TEXT,
    owner_name VARCHAR,
    view_count INTEGER,
    application_count INTEGER,
    created_at TIMESTAMPTZ,
    trend_score NUMERIC
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        i.id,
        i.title,
        i.one_liner,
        p.full_name as owner_name,
        i.view_count,
        i.application_count,
        i.created_at,
        -- Calculate trend score based on recent activity
        (i.view_count * 0.1 + i.application_count * 0.5 + 
         EXTRACT(EPOCH FROM (NOW() - i.created_at)) / -86400 * 0.1) as trend_score
    FROM ideas i
    JOIN profiles p ON p.user_id = i.owner_id
    WHERE i.status = 'active' 
    AND i.visibility = 'public'
    AND i.created_at > NOW() - INTERVAL '30 days'
    ORDER BY trend_score DESC
    LIMIT limit_count;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to search ideas with full-text search
CREATE OR REPLACE FUNCTION search_ideas(
    search_query TEXT,
    idea_level_filter VARCHAR DEFAULT NULL,
    industry_filter VARCHAR DEFAULT NULL,
    tags_filter TEXT[] DEFAULT NULL,
    limit_count INTEGER DEFAULT 20,
    offset_count INTEGER DEFAULT 0
)
RETURNS TABLE (
    id UUID,
    title VARCHAR,
    one_liner TEXT,
    owner_name VARCHAR,
    idea_level idea_level,
    industry VARCHAR,
    tags TEXT[],
    created_at TIMESTAMPTZ,
    rank REAL
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        i.id,
        i.title,
        i.one_liner,
        p.full_name as owner_name,
        i.idea_level,
        i.industry,
        i.tags,
        i.created_at,
        ts_rank(
            to_tsvector('english', i.title || ' ' || i.one_liner || ' ' || COALESCE(i.description, '') || ' ' || array_to_string(i.tags, ' ')),
            plainto_tsquery('english', search_query)
        ) as rank
    FROM ideas i
    JOIN profiles p ON p.user_id = i.owner_id
    WHERE i.status = 'active'
    AND i.visibility = 'public'
    AND (
        search_query IS NULL OR 
        to_tsvector('english', i.title || ' ' || i.one_liner || ' ' || COALESCE(i.description, '') || ' ' || array_to_string(i.tags, ' '))
        @@ plainto_tsquery('english', search_query)
    )
    AND (idea_level_filter IS NULL OR i.idea_level::VARCHAR = idea_level_filter)
    AND (industry_filter IS NULL OR i.industry = industry_filter)
    AND (tags_filter IS NULL OR i.tags && tags_filter)
    ORDER BY 
        CASE WHEN search_query IS NOT NULL THEN rank ELSE 0 END DESC,
        i.created_at DESC
    LIMIT limit_count
    OFFSET offset_count;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to get user dashboard data
CREATE OR REPLACE FUNCTION get_user_dashboard(user_id UUID)
RETURNS JSON AS $$
DECLARE
    result JSON;
    user_profile RECORD;
    user_ideas INTEGER;
    user_applications INTEGER;
    unread_notifications INTEGER;
    recent_ideas RECORD[];
BEGIN
    -- Get user profile
    SELECT * INTO user_profile
    FROM profiles 
    WHERE profiles.user_id = get_user_dashboard.user_id;
    
    -- Count user's ideas
    SELECT COUNT(*) INTO user_ideas
    FROM ideas 
    WHERE owner_id = get_user_dashboard.user_id AND status = 'active';
    
    -- Count user's applications
    SELECT COUNT(*) INTO user_applications
    FROM applications 
    WHERE applicant_id = get_user_dashboard.user_id;
    
    -- Count unread notifications
    SELECT COUNT(*) INTO unread_notifications
    FROM notifications 
    WHERE notifications.user_id = get_user_dashboard.user_id AND is_read = false;
    
    -- Get recent ideas (user's and from others)
    SELECT ARRAY_AGG(
        json_build_object(
            'id', i.id,
            'title', i.title,
            'one_liner', i.one_liner,
            'owner_name', p.full_name,
            'created_at', i.created_at
        )
    ) INTO recent_ideas
    FROM (
        SELECT * FROM ideas 
        WHERE status = 'active' AND visibility = 'public'
        ORDER BY created_at DESC 
        LIMIT 10
    ) i
    JOIN profiles p ON p.user_id = i.owner_id;
    
    -- Build result JSON
    result := json_build_object(
        'profile', row_to_json(user_profile),
        'stats', json_build_object(
            'ideas_count', user_ideas,
            'applications_count', user_applications,
            'unread_notifications', unread_notifications
        ),
        'recent_ideas', recent_ideas
    );
    
    RETURN result;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Create triggers for automatic updates

-- Trigger to update application count when application is created
CREATE OR REPLACE FUNCTION trigger_increment_application_count()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM increment_application_count(NEW.idea_id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_increment_application_count
    AFTER INSERT ON applications
    FOR EACH ROW
    EXECUTE FUNCTION trigger_increment_application_count();

-- Trigger to update application count when application is deleted
CREATE OR REPLACE FUNCTION trigger_decrement_application_count()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM decrement_application_count(OLD.idea_id);
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_decrement_application_count
    AFTER DELETE ON applications
    FOR EACH ROW
    EXECUTE FUNCTION trigger_decrement_application_count();

-- Trigger to update user reputation when profile is updated
CREATE OR REPLACE FUNCTION trigger_update_user_reputation()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM update_user_reputation(NEW.user_id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_user_reputation
    AFTER UPDATE ON profiles
    FOR EACH ROW
    EXECUTE FUNCTION trigger_update_user_reputation();

-- Trigger to update user reputation when idea is created/updated
CREATE OR REPLACE FUNCTION trigger_update_owner_reputation()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM update_user_reputation(NEW.owner_id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_owner_reputation
    AFTER INSERT OR UPDATE ON ideas
    FOR EACH ROW
    EXECUTE FUNCTION trigger_update_owner_reputation();

-- Trigger to update user reputation when application is created/updated
CREATE OR REPLACE FUNCTION trigger_update_applicant_reputation()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM update_user_reputation(NEW.applicant_id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_applicant_reputation
    AFTER INSERT OR UPDATE ON applications
    FOR EACH ROW
    EXECUTE FUNCTION trigger_update_applicant_reputation();

-- Create a scheduled job to reset monthly quotas (requires pg_cron extension)
-- This would be set up in the Supabase dashboard or via SQL
-- SELECT cron.schedule('reset-monthly-quotas', '0 0 1 * *', 'SELECT reset_monthly_quotas();');
