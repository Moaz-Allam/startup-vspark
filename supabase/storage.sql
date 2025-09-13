-- Create storage buckets
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types) VALUES
('avatars', 'avatars', true, 5242880, ARRAY['image/jpeg', 'image/png', 'image/gif', 'image/webp']),
('idea-attachments', 'idea-attachments', false, 10485760, ARRAY['image/jpeg', 'image/png', 'image/gif', 'image/webp', 'application/pdf', 'text/plain', 'application/msword', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document']),
('message-attachments', 'message-attachments', false, 10485760, ARRAY['image/jpeg', 'image/png', 'image/gif', 'image/webp', 'application/pdf', 'text/plain', 'application/msword', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document']),
('kyc-documents', 'kyc-documents', false, 10485760, ARRAY['image/jpeg', 'image/png', 'application/pdf']),
('portfolio-files', 'portfolio-files', true, 10485760, ARRAY['image/jpeg', 'image/png', 'image/gif', 'image/webp', 'application/pdf', 'text/plain']);

-- Set up RLS policies for storage buckets

-- Avatars bucket policies
CREATE POLICY "Avatar images are publicly accessible" ON storage.objects FOR SELECT USING (bucket_id = 'avatars');
CREATE POLICY "Users can upload their own avatar" ON storage.objects FOR INSERT WITH CHECK (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can update their own avatar" ON storage.objects FOR UPDATE USING (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can delete their own avatar" ON storage.objects FOR DELETE USING (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);

-- Idea attachments bucket policies
CREATE POLICY "Idea attachments are accessible to idea participants" ON storage.objects FOR SELECT USING (
    bucket_id = 'idea-attachments' AND (
        -- Idea owner can access
        EXISTS (
            SELECT 1 FROM ideas 
            WHERE ideas.id::text = (storage.foldername(name))[1] 
            AND ideas.owner_id = auth.uid()
        ) OR
        -- Users who accepted NDA can access
        EXISTS (
            SELECT 1 FROM ideas 
            JOIN nda_consents ON nda_consents.idea_id = ideas.id
            WHERE ideas.id::text = (storage.foldername(name))[1] 
            AND nda_consents.user_id = auth.uid()
        ) OR
        -- Public ideas are accessible to everyone
        EXISTS (
            SELECT 1 FROM ideas 
            WHERE ideas.id::text = (storage.foldername(name))[1] 
            AND ideas.visibility = 'public'
        )
    )
);
CREATE POLICY "Idea owners can upload attachments" ON storage.objects FOR INSERT WITH CHECK (
    bucket_id = 'idea-attachments' AND 
    EXISTS (
        SELECT 1 FROM ideas 
        WHERE ideas.id::text = (storage.foldername(name))[1] 
        AND ideas.owner_id = auth.uid()
    )
);
CREATE POLICY "Idea owners can update attachments" ON storage.objects FOR UPDATE USING (
    bucket_id = 'idea-attachments' AND 
    EXISTS (
        SELECT 1 FROM ideas 
        WHERE ideas.id::text = (storage.foldername(name))[1] 
        AND ideas.owner_id = auth.uid()
    )
);
CREATE POLICY "Idea owners can delete attachments" ON storage.objects FOR DELETE USING (
    bucket_id = 'idea-attachments' AND 
    EXISTS (
        SELECT 1 FROM ideas 
        WHERE ideas.id::text = (storage.foldername(name))[1] 
        AND ideas.owner_id = auth.uid()
    )
);

-- Message attachments bucket policies
CREATE POLICY "Message attachments are accessible to thread participants" ON storage.objects FOR SELECT USING (
    bucket_id = 'message-attachments' AND 
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id::text = (storage.foldername(name))[1] 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);
CREATE POLICY "Thread participants can upload message attachments" ON storage.objects FOR INSERT WITH CHECK (
    bucket_id = 'message-attachments' AND 
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id::text = (storage.foldername(name))[1] 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);
CREATE POLICY "Thread participants can update message attachments" ON storage.objects FOR UPDATE USING (
    bucket_id = 'message-attachments' AND 
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id::text = (storage.foldername(name))[1] 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);
CREATE POLICY "Thread participants can delete message attachments" ON storage.objects FOR DELETE USING (
    bucket_id = 'message-attachments' AND 
    EXISTS (
        SELECT 1 FROM message_threads 
        WHERE message_threads.id::text = (storage.foldername(name))[1] 
        AND auth.uid() = ANY(message_threads.participant_ids)
    )
);

-- KYC documents bucket policies
CREATE POLICY "Users can view their own KYC documents" ON storage.objects FOR SELECT USING (
    bucket_id = 'kyc-documents' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can upload their own KYC documents" ON storage.objects FOR INSERT WITH CHECK (
    bucket_id = 'kyc-documents' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can update their own KYC documents" ON storage.objects FOR UPDATE USING (
    bucket_id = 'kyc-documents' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can delete their own KYC documents" ON storage.objects FOR DELETE USING (
    bucket_id = 'kyc-documents' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);

-- Portfolio files bucket policies
CREATE POLICY "Portfolio files are publicly accessible" ON storage.objects FOR SELECT USING (bucket_id = 'portfolio-files');
CREATE POLICY "Users can upload their own portfolio files" ON storage.objects FOR INSERT WITH CHECK (
    bucket_id = 'portfolio-files' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can update their own portfolio files" ON storage.objects FOR UPDATE USING (
    bucket_id = 'portfolio-files' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
CREATE POLICY "Users can delete their own portfolio files" ON storage.objects FOR DELETE USING (
    bucket_id = 'portfolio-files' AND 
    auth.uid()::text = (storage.foldername(name))[1]
);
