-- Insert sample users
INSERT INTO users (id, email, phone, email_verified, phone_verified, created_at) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'john.doe@example.com', '+1234567890', true, true, NOW() - INTERVAL '30 days'),
('550e8400-e29b-41d4-a716-446655440002', 'jane.smith@example.com', '+1234567891', true, false, NOW() - INTERVAL '25 days'),
('550e8400-e29b-41d4-a716-446655440003', 'mike.wilson@example.com', '+1234567892', true, true, NOW() - INTERVAL '20 days'),
('550e8400-e29b-41d4-a716-446655440004', 'sarah.johnson@example.com', '+1234567893', true, true, NOW() - INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440005', 'alex.brown@example.com', '+1234567894', true, false, NOW() - INTERVAL '10 days'),
('550e8400-e29b-41d4-a716-446655440006', 'emma.davis@example.com', '+1234567895', true, true, NOW() - INTERVAL '8 days'),
('550e8400-e29b-41d4-a716-446655440007', 'david.miller@example.com', '+1234567896', true, true, NOW() - INTERVAL '5 days'),
('550e8400-e29b-41d4-a716-446655440008', 'lisa.garcia@example.com', '+1234567897', true, false, NOW() - INTERVAL '3 days'),
('550e8400-e29b-41d4-a716-446655440009', 'tom.anderson@example.com', '+1234567898', true, true, NOW() - INTERVAL '2 days'),
('550e8400-e29b-41d4-a716-446655440010', 'anna.taylor@example.com', '+1234567899', true, true, NOW() - INTERVAL '1 day');

-- Insert user roles
INSERT INTO user_roles (user_id, role) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'idea_owner'),
('550e8400-e29b-41d4-a716-446655440001', 'investor'),
('550e8400-e29b-41d4-a716-446655440002', 'builder'),
('550e8400-e29b-41d4-a716-446655440003', 'idea_owner'),
('550e8400-e29b-41d4-a716-446655440003', 'builder'),
('550e8400-e29b-41d4-a716-446655440004', 'investor'),
('550e8400-e29b-41d4-a716-446655440005', 'builder'),
('550e8400-e29b-41d4-a716-446655440006', 'idea_owner'),
('550e8400-e29b-41d4-a716-446655440006', 'builder'),
('550e8400-e29b-41d4-a716-446655440007', 'investor'),
('550e8400-e29b-41d4-a716-446655440008', 'builder'),
('550e8400-e29b-41d4-a716-446655440009', 'idea_owner'),
('550e8400-e29b-41d4-a716-446655440010', 'moderator');

-- Insert profiles
INSERT INTO profiles (user_id, full_name, title, location, country_code, bio, skills, expertise, reputation_score, profile_complete, verified_email, verified_phone, verified_identity) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'John Doe', 'Serial Entrepreneur', 'San Francisco, CA', 'US', 'Passionate about building the next generation of fintech solutions. 10+ years in startup ecosystem.', ARRAY['Leadership', 'Strategy', 'Product Management'], ARRAY['Fintech', 'SaaS', 'Mobile Apps'], 95, true, true, true, true),
('550e8400-e29b-41d4-a716-446655440002', 'Jane Smith', 'Full Stack Developer', 'New York, NY', 'US', 'Experienced developer with expertise in React, Node.js, and cloud architecture. Love building scalable applications.', ARRAY['React', 'Node.js', 'AWS', 'TypeScript'], ARRAY['Web Development', 'Cloud Architecture', 'DevOps'], 88, true, true, false, false),
('550e8400-e29b-41d4-a716-446655440003', 'Mike Wilson', 'Product Designer', 'Austin, TX', 'US', 'UI/UX designer focused on creating intuitive user experiences. Specialized in mobile and web design.', ARRAY['Figma', 'Sketch', 'Prototyping', 'User Research'], ARRAY['UI/UX Design', 'Mobile Design', 'Design Systems'], 92, true, true, true, false),
('550e8400-e29b-41d4-a716-446655440004', 'Sarah Johnson', 'Venture Capitalist', 'Boston, MA', 'US', 'Early-stage investor with focus on B2B SaaS and marketplace businesses. Former founder with 2 successful exits.', ARRAY['Investment Analysis', 'Due Diligence', 'Portfolio Management'], ARRAY['B2B SaaS', 'Marketplaces', 'Fintech'], 98, true, true, true, true),
('550e8400-e29b-41d4-a716-446655440005', 'Alex Brown', 'Backend Engineer', 'Seattle, WA', 'US', 'Backend specialist with deep knowledge in distributed systems and database optimization.', ARRAY['Python', 'PostgreSQL', 'Redis', 'Docker'], ARRAY['Backend Development', 'Database Design', 'System Architecture'], 85, true, true, false, false),
('550e8400-e29b-41d4-a716-446655440006', 'Emma Davis', 'Marketing Specialist', 'Los Angeles, CA', 'US', 'Growth marketing expert with proven track record in user acquisition and retention strategies.', ARRAY['Digital Marketing', 'SEO', 'Content Strategy', 'Analytics'], ARRAY['Growth Marketing', 'User Acquisition', 'Brand Strategy'], 90, true, true, true, false),
('550e8400-e29b-41d4-a716-446655440007', 'David Miller', 'Angel Investor', 'Chicago, IL', 'US', 'Angel investor and startup advisor. Focus on consumer tech and marketplace businesses.', ARRAY['Investment Strategy', 'Mentoring', 'Market Analysis'], ARRAY['Consumer Tech', 'Marketplaces', 'E-commerce'], 93, true, true, true, true),
('550e8400-e29b-41d4-a716-446655440008', 'Lisa Garcia', 'Frontend Developer', 'Miami, FL', 'US', 'Frontend developer passionate about creating beautiful and performant user interfaces.', ARRAY['React', 'Vue.js', 'CSS', 'JavaScript'], ARRAY['Frontend Development', 'UI Implementation', 'Performance Optimization'], 87, true, true, false, false),
('550e8400-e29b-41d4-a716-446655440009', 'Tom Anderson', 'Tech Founder', 'Denver, CO', 'US', 'Technical founder with background in AI/ML. Building the future of intelligent automation.', ARRAY['Machine Learning', 'Python', 'TensorFlow', 'Leadership'], ARRAY['AI/ML', 'Automation', 'Data Science'], 94, true, true, true, true),
('550e8400-e29b-41d4-a716-446655440010', 'Anna Taylor', 'Community Manager', 'Portland, OR', 'US', 'Community and operations specialist focused on building engaged user communities.', ARRAY['Community Management', 'Operations', 'Customer Success'], ARRAY['Community Building', 'User Engagement', 'Operations'], 82, true, true, false, false);

-- Insert sample ideas
INSERT INTO ideas (id, owner_id, title, one_liner, bullet_1, bullet_2, bullet_3, description, idea_level, industry, tags, desired_roles, visibility, nda_required, is_featured, view_count, application_count, created_at) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'AI-Powered Personal Finance Assistant', 'An intelligent app that helps users optimize their spending and investment decisions using machine learning.', 'Real-time expense categorization and insights', 'Personalized investment recommendations based on risk profile', 'Automated bill negotiation and subscription management', 'A comprehensive personal finance platform that uses AI to provide personalized financial advice, track spending patterns, and help users make better investment decisions. The app will integrate with bank accounts, credit cards, and investment platforms to provide a complete financial picture.', 'mvp', 'Fintech', ARRAY['AI', 'Personal Finance', 'Machine Learning', 'Mobile App'], ARRAY['Backend Developer', 'Mobile Developer', 'Data Scientist'], 'gated', true, true, 245, 12, NOW() - INTERVAL '20 days'),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'Sustainable Fashion Marketplace', 'A platform connecting eco-conscious consumers with sustainable fashion brands and second-hand clothing.', 'Curated selection of verified sustainable brands', 'AI-powered size and style matching', 'Carbon footprint tracking for each purchase', 'A marketplace focused on sustainable and ethical fashion, featuring verified eco-friendly brands and a robust second-hand clothing section. The platform will include educational content about sustainable fashion and tools to help users make more conscious purchasing decisions.', 'concept', 'E-commerce', ARRAY['Sustainability', 'Fashion', 'Marketplace', 'E-commerce'], ARRAY['Frontend Developer', 'Backend Developer', 'UI/UX Designer'], 'public', false, false, 189, 8, NOW() - INTERVAL '15 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440006', 'Remote Team Collaboration Platform', 'A comprehensive platform for remote teams to collaborate, manage projects, and maintain company culture.', 'Integrated video conferencing with AI-powered meeting summaries', 'Smart project management with automated task assignment', 'Virtual office spaces for casual interactions', 'A next-generation collaboration platform designed specifically for remote teams. Features include advanced video conferencing, intelligent project management, virtual office spaces, and tools to maintain team culture and engagement in a distributed work environment.', 'growth', 'SaaS', ARRAY['Remote Work', 'Collaboration', 'SaaS', 'Productivity'], ARRAY['Full Stack Developer', 'DevOps Engineer', 'Product Manager'], 'gated', true, false, 312, 15, NOW() - INTERVAL '10 days'),
('660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440009', 'Smart Home Energy Optimization', 'An IoT platform that optimizes home energy usage through intelligent device coordination and renewable energy integration.', 'Real-time energy monitoring and optimization', 'Integration with solar panels and battery storage', 'Predictive maintenance for home appliances', 'A comprehensive smart home platform that uses IoT sensors and machine learning to optimize energy consumption. The system coordinates between various home devices, renewable energy sources, and grid electricity to minimize costs and environmental impact while maintaining comfort.', 'mvp', 'IoT', ARRAY['IoT', 'Energy', 'Smart Home', 'Sustainability'], ARRAY['IoT Engineer', 'Backend Developer', 'Data Scientist'], 'public', false, true, 156, 6, NOW() - INTERVAL '8 days'),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'Mental Health Support Network', 'A peer-to-peer platform connecting people with mental health challenges to trained supporters and resources.', 'Matching algorithm for peer support connections', 'Anonymous chat and video support sessions', 'Integration with professional mental health services', 'A supportive community platform that connects individuals facing mental health challenges with trained peer supporters. The platform provides safe, anonymous spaces for sharing experiences and receiving support, while also connecting users with professional mental health resources when needed.', 'concept', 'HealthTech', ARRAY['Mental Health', 'Community', 'Support', 'Healthcare'], ARRAY['Frontend Developer', 'Backend Developer', 'UI/UX Designer'], 'gated', true, false, 278, 11, NOW() - INTERVAL '5 days');

-- Insert sample applications
INSERT INTO applications (idea_id, applicant_id, role_applying_for, status, message, created_at) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440002', 'Backend Developer', 'pending', 'I have extensive experience with financial APIs and machine learning. I would love to contribute to this innovative fintech solution.', NOW() - INTERVAL '18 days'),
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440005', 'Backend Engineer', 'accepted', 'My background in distributed systems and database optimization would be perfect for handling the complex financial data processing requirements.', NOW() - INTERVAL '16 days'),
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440008', 'Frontend Developer', 'pending', 'I am passionate about creating intuitive user interfaces for financial applications. I have experience with React and financial data visualization.', NOW() - INTERVAL '14 days'),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'UI/UX Designer', 'accepted', 'As a designer focused on sustainable practices, I would love to help create an engaging and educational platform for sustainable fashion.', NOW() - INTERVAL '12 days'),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'Full Stack Developer', 'pending', 'I have experience building e-commerce platforms and would be excited to work on a project with such a positive environmental impact.', NOW() - INTERVAL '10 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440005', 'Backend Engineer', 'accepted', 'My experience with scalable backend systems would be valuable for building a robust collaboration platform.', NOW() - INTERVAL '8 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440008', 'Frontend Developer', 'pending', 'I am excited about the opportunity to work on cutting-edge collaboration tools that will shape the future of remote work.', NOW() - INTERVAL '6 days'),
('660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'Full Stack Developer', 'accepted', 'I have experience with IoT integrations and would love to contribute to a project focused on sustainability and energy optimization.', NOW() - INTERVAL '4 days'),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', 'UI/UX Designer', 'pending', 'Designing for mental health applications requires special care and empathy. I would be honored to contribute to this important project.', NOW() - INTERVAL '2 days'),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', 'Frontend Developer', 'accepted', 'I am passionate about using technology to support mental health and would love to help build a platform that makes a real difference in people lives.', NOW() - INTERVAL '1 day');

-- Insert sample NDA consents
INSERT INTO nda_consents (idea_id, user_id, ip_address, user_agent, consent_text, consented_at) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440002', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '18 days'),
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440005', '192.168.1.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '16 days'),
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440008', '192.168.1.102', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '14 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440005', '192.168.1.103', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '8 days'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440008', '192.168.1.104', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '6 days'),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', '192.168.1.105', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '2 days'),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', '192.168.1.106', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'I agree to keep all information about this idea confidential and not share it with third parties.', NOW() - INTERVAL '1 day');

-- Insert sample message threads
INSERT INTO message_threads (id, idea_id, participant_ids, last_message_at, created_at) VALUES
('770e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440001', ARRAY['550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440005'], NOW() - INTERVAL '2 hours', NOW() - INTERVAL '16 days'),
('770e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', ARRAY['550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002'], NOW() - INTERVAL '1 day', NOW() - INTERVAL '12 days'),
('770e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440003', ARRAY['550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440005'], NOW() - INTERVAL '3 hours', NOW() - INTERVAL '8 days'),
('770e8400-e29b-41d4-a716-446655440004', '660e8400-e29b-41d4-a716-446655440004', ARRAY['550e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440002'], NOW() - INTERVAL '6 hours', NOW() - INTERVAL '4 days'),
('770e8400-e29b-41d4-a716-446655440005', '660e8400-e29b-41d4-a716-446655440005', ARRAY['550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440008'], NOW() - INTERVAL '12 hours', NOW() - INTERVAL '1 day');

-- Insert sample messages
INSERT INTO messages (thread_id, sender_id, content, is_read, created_at) VALUES
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'Welcome to the team! I am excited to work with you on this AI-powered finance assistant.', true, NOW() - INTERVAL '16 days'),
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440005', 'Thank you! I am looking forward to contributing to the backend architecture. When can we schedule our first technical discussion?', true, NOW() - INTERVAL '15 days'),
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'How about tomorrow at 2 PM? I will send you the meeting link.', true, NOW() - INTERVAL '15 days'),
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440005', 'Perfect! I will prepare some initial thoughts on the database schema and API design.', true, NOW() - INTERVAL '15 days'),
('770e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'Great! I have also prepared some wireframes for the user interface. We can review those as well.', false, NOW() - INTERVAL '2 hours'),
('770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'Welcome aboard! I am thrilled to have you on the design team for our sustainable fashion marketplace.', true, NOW() - INTERVAL '12 days'),
('770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'Thank you! I am excited to work on a project that aligns with my values. I have some ideas for the user experience flow.', true, NOW() - INTERVAL '12 days'),
('770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'I would love to hear your ideas! Let us schedule a design session this week.', true, NOW() - INTERVAL '11 days'),
('770e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'How about Thursday afternoon? I can share my initial mockups and user journey maps.', false, NOW() - INTERVAL '1 day'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440006', 'Welcome to the remote collaboration platform team!', true, NOW() - INTERVAL '8 days'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440005', 'Thank you! I am excited to work on the backend infrastructure for this platform.', true, NOW() - INTERVAL '8 days'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440006', 'We will need to focus on scalability and real-time features. What is your experience with WebSockets?', true, NOW() - INTERVAL '7 days'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440005', 'I have extensive experience with WebSockets and real-time systems. I can handle the backend architecture for real-time collaboration features.', true, NOW() - INTERVAL '7 days'),
('770e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440006', 'Excellent! Let us start with the core messaging and video conferencing infrastructure.', false, NOW() - INTERVAL '3 hours'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440009', 'Welcome to the smart home energy optimization project!', true, NOW() - INTERVAL '4 days'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'Thank you! I am excited to work on IoT integrations and energy optimization algorithms.', true, NOW() - INTERVAL '4 days'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440009', 'We will need to integrate with various IoT protocols and energy management systems. Are you familiar with MQTT and Modbus?', true, NOW() - INTERVAL '3 days'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002', 'Yes, I have worked with both MQTT and Modbus in previous projects. I can handle the IoT device integration layer.', true, NOW() - INTERVAL '3 days'),
('770e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440009', 'Perfect! Let us start with the device discovery and data collection system.', false, NOW() - INTERVAL '6 hours'),
('770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'Welcome to the mental health support network team!', true, NOW() - INTERVAL '1 day'),
('770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', 'Thank you! I am honored to be part of a project that can make a real difference in people lives.', true, NOW() - INTERVAL '1 day'),
('770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'Privacy and security will be our top priorities. We need to ensure all communications are encrypted and anonymous.', true, NOW() - INTERVAL '1 day'),
('770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', 'Absolutely. I will implement end-to-end encryption and ensure no personal data is stored unnecessarily.', true, NOW() - INTERVAL '1 day'),
('770e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 'Great! Let us start with the core messaging system and user matching algorithm.', false, NOW() - INTERVAL '12 hours');

-- Insert sample notifications
INSERT INTO notifications (user_id, type, title, content, is_read, created_at) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'application_received', 'New Application', 'Alex Brown applied to join your AI-Powered Personal Finance Assistant project as Backend Engineer.', true, NOW() - INTERVAL '18 days'),
('550e8400-e29b-41d4-a716-446655440001', 'application_accepted', 'Application Accepted', 'You accepted Alex Brown application for Backend Engineer role in AI-Powered Personal Finance Assistant.', true, NOW() - INTERVAL '16 days'),
('550e8400-e29b-41d4-a716-446655440001', 'message_received', 'New Message', 'Alex Brown sent you a message in AI-Powered Personal Finance Assistant thread.', false, NOW() - INTERVAL '2 hours'),
('550e8400-e29b-41d4-a716-446655440003', 'application_received', 'New Application', 'Jane Smith applied to join your Sustainable Fashion Marketplace project as Full Stack Developer.', true, NOW() - INTERVAL '10 days'),
('550e8400-e29b-41d4-a716-446655440003', 'application_accepted', 'Application Accepted', 'You accepted Mike Wilson application for UI/UX Designer role in Sustainable Fashion Marketplace.', true, NOW() - INTERVAL '12 days'),
('550e8400-e29b-41d4-a716-446655440003', 'message_received', 'New Message', 'Jane Smith sent you a message in Sustainable Fashion Marketplace thread.', false, NOW() - INTERVAL '1 day'),
('550e8400-e29b-41d4-a716-446655440006', 'application_received', 'New Application', 'David Miller applied to join your Remote Team Collaboration Platform project as Backend Engineer.', true, NOW() - INTERVAL '8 days'),
('550e8400-e29b-41d4-a716-446655440006', 'application_accepted', 'Application Accepted', 'You accepted Alex Brown application for Backend Engineer role in Remote Team Collaboration Platform.', true, NOW() - INTERVAL '8 days'),
('550e8400-e29b-41d4-a716-446655440006', 'message_received', 'New Message', 'Alex Brown sent you a message in Remote Team Collaboration Platform thread.', false, NOW() - INTERVAL '3 hours'),
('550e8400-e29b-41d4-a716-446655440009', 'application_received', 'New Application', 'Jane Smith applied to join your Smart Home Energy Optimization project as Full Stack Developer.', true, NOW() - INTERVAL '4 days'),
('550e8400-e29b-41d4-a716-446655440009', 'application_accepted', 'Application Accepted', 'You accepted Jane Smith application for Full Stack Developer role in Smart Home Energy Optimization.', true, NOW() - INTERVAL '4 days'),
('550e8400-e29b-41d4-a716-446655440009', 'message_received', 'New Message', 'Jane Smith sent you a message in Smart Home Energy Optimization thread.', false, NOW() - INTERVAL '6 hours'),
('550e8400-e29b-41d4-a716-446655440001', 'application_received', 'New Application', 'Lisa Garcia applied to join your Mental Health Support Network project as Frontend Developer.', true, NOW() - INTERVAL '2 days'),
('550e8400-e29b-41d4-a716-446655440001', 'application_accepted', 'Application Accepted', 'You accepted Lisa Garcia application for Frontend Developer role in Mental Health Support Network.', true, NOW() - INTERVAL '1 day'),
('550e8400-e29b-41d4-a716-446655440001', 'message_received', 'New Message', 'Lisa Garcia sent you a message in Mental Health Support Network thread.', false, NOW() - INTERVAL '12 hours');

-- Insert sample saved items
INSERT INTO saved_items (user_id, item_type, item_id, created_at) VALUES
('550e8400-e29b-41d4-a716-446655440002', 'idea', '660e8400-e29b-41d4-a716-446655440002', NOW() - INTERVAL '10 days'),
('550e8400-e29b-41d4-a716-446655440002', 'idea', '660e8400-e29b-41d4-a716-446655440004', NOW() - INTERVAL '5 days'),
('550e8400-e29b-41d4-a716-446655440003', 'idea', '660e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '8 days'),
('550e8400-e29b-41d4-a716-446655440003', 'idea', '660e8400-e29b-41d4-a716-446655440005', NOW() - INTERVAL '3 days'),
('550e8400-e29b-41d4-a716-446655440004', 'idea', '660e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440004', 'idea', '660e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '7 days'),
('550e8400-e29b-41d4-a716-446655440005', 'idea', '660e8400-e29b-41d4-a716-446655440002', NOW() - INTERVAL '12 days'),
('550e8400-e29b-41d4-a716-446655440005', 'idea', '660e8400-e29b-41d4-a716-446655440004', NOW() - INTERVAL '6 days'),
('550e8400-e29b-41d4-a716-446655440007', 'idea', '660e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '18 days'),
('550e8400-e29b-41d4-a716-446655440007', 'idea', '660e8400-e29b-41d4-a716-446655440003', NOW() - INTERVAL '9 days'),
('550e8400-e29b-41d4-a716-446655440008', 'idea', '660e8400-e29b-41d4-a716-446655440001', NOW() - INTERVAL '14 days'),
('550e8400-e29b-41d4-a716-446655440008', 'idea', '660e8400-e29b-41d4-a716-446655440005', NOW() - INTERVAL '2 days');

-- Insert sample connections
INSERT INTO connections (requester_id, recipient_id, status, created_at, accepted_at) VALUES
('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'accepted', NOW() - INTERVAL '20 days', NOW() - INTERVAL '19 days'),
('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440005', 'accepted', NOW() - INTERVAL '15 days', NOW() - INTERVAL '14 days'),
('550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440006', 'accepted', NOW() - INTERVAL '12 days', NOW() - INTERVAL '11 days'),
('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 'accepted', NOW() - INTERVAL '25 days', NOW() - INTERVAL '24 days'),
('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440007', 'accepted', NOW() - INTERVAL '18 days', NOW() - INTERVAL '17 days'),
('550e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', 'accepted', NOW() - INTERVAL '10 days', NOW() - INTERVAL '9 days'),
('550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440009', 'accepted', NOW() - INTERVAL '8 days', NOW() - INTERVAL '7 days'),
('550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440001', 'accepted', NOW() - INTERVAL '22 days', NOW() - INTERVAL '21 days'),
('550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440002', 'pending', NOW() - INTERVAL '5 days', NULL),
('550e8400-e29b-41d4-a716-446655440009', '550e8400-e29b-41d4-a716-446655440003', 'pending', NOW() - INTERVAL '3 days', NULL);

-- Insert sample message quotas
INSERT INTO message_quotas (user_id, quota_type, used, limit, reset_at) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'monthly', 15, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440002', 'monthly', 8, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440003', 'monthly', 12, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440004', 'monthly', 5, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440005', 'monthly', 18, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440006', 'monthly', 10, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440007', 'monthly', 3, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440008', 'monthly', 14, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440009', 'monthly', 7, 20, NOW() + INTERVAL '15 days'),
('550e8400-e29b-41d4-a716-446655440010', 'monthly', 0, 20, NOW() + INTERVAL '15 days');
