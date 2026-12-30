-- Update data project Nookio, dan ganti HandsOn menjadi Digitale.
-- Jalankan sekali di TablePlus (database lokal dan TiDB Portfolio ONLINE), setelah kodenya di-deploy.
-- Aman kalau dijalankan lebih dari sekali.

SET NAMES utf8mb4;

-- ===== Nookio =====
UPDATE projects SET
    title = 'Nookio',
    slug = 'nookio',
    description = 'Working remotely often means working alone. Friends may be at a café just around the corner, but you don''t know who is out working right now, and asking around in group chats is slow and awkward.',
    about_app = 'Nookio is an iPhone app that shows who is working from nearby cafés, so you can ask to join them. Start a WFC session, choose who can see you, and your exact spot stays hidden until you accept a request.',
    features = '["See who is working nearby on a map, grouped by area","Start a WFC session and choose who can see you","Ask to join friends, public users, or a group with a short note","Exact spot stays hidden until a request is accepted","Group chat to coordinate once you are in","Sign in with Apple"]',
    my_role = 'As an iOS Engineer in a 2-developer team, I built the Supabase-backed session flow where users choose who sees them, and their exact spot stays hidden until a request is accepted.',
    challenges = NULL,
    impact = 'Nookio is live on the App Store. Before launch we ran a TestFlight beta with 29 invited testers, with one build recording 122 app sessions.',
    cover_image = 'projects/ios/nookio/nookio_cover.png',
    primary_link_label = 'APP STORE',
    primary_link_url = 'https://apps.apple.com/id/app/nookio/id6814704710',
    secondary_link_label = 'TESTFLIGHT',
    secondary_link_url = 'https://testflight.apple.com/join/tHstYyXu'
WHERE title = 'Nookio';

DELETE FROM project_images WHERE project_id = (SELECT id FROM projects WHERE title = 'Nookio');
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/nookio/nookio.png', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Nookio';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/nookio/nookio1.png', 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Nookio';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/nookio/nookio2.png', 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Nookio';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/nookio/nookio3.png', 4, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Nookio';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/nookio/nookio4.png', 5, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Nookio';

DELETE FROM project_technology WHERE project_id = (SELECT id FROM projects WHERE title = 'Nookio');
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Swift', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Swift');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'Swift';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'SwiftUI', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'SwiftUI');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'SwiftUI';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'MapKit', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'MapKit');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'MapKit';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'CoreLocation', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'CoreLocation');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'CoreLocation';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Supabase', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Supabase');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'Supabase';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Sign in with Apple', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Sign in with Apple');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'Sign in with Apple';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'EventKit', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'EventKit');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'EventKit';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Lottie', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Lottie');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'Lottie';

-- ===== Digitale =====
UPDATE projects SET
    title = 'Digitale',
    slug = 'digitale',
    description = 'Parents and children often disagree about screen time and online safety. Rules that are set one-sidedly are hard to understand for a child, and easy to forget for everyone.',
    about_app = 'Digitale is a bilingual app for iPad and iPhone (English and Indonesian) that helps parents and children agree on healthy digital habits. Each topic goes through a story, an activity, and a promise the family makes together.',
    features = '["Pick a deal topic, such as digital privacy or media balance","Three guided steps: Story, Activity, and Promise","Schedule deals and follow them in the Deals tab","Separate spaces for parents and each child","Switch between English and Indonesian"]',
    my_role = 'As a Front-End Developer in a 4-developer team, I built the Deals tab, check-in flow, and promise screens with reusable UI components, plus the Indonesian translation.',
    challenges = NULL,
    impact = 'Digitale is live on the App Store and reached 42 organic downloads.',
    cover_image = 'projects/ios/digitale/digitale_cover.webp',
    primary_link_label = 'APP STORE',
    primary_link_url = 'https://apps.apple.com/id/app/digitale/id6835331964',
    secondary_link_label = NULL,
    secondary_link_url = NULL
WHERE title IN ('HandsOn', 'Digitale');

DELETE FROM project_images WHERE project_id = (SELECT id FROM projects WHERE title = 'Digitale');
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/digitale/digitale.webp', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Digitale';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/digitale/digitale1.webp', 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Digitale';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/digitale/digitale2.webp', 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Digitale';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/digitale/digitale3.webp', 4, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Digitale';
INSERT INTO project_images (project_id, image_path, `order`, created_at, updated_at) SELECT id, 'projects/ios/digitale/digitale4.webp', 5, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM projects WHERE title = 'Digitale';

DELETE FROM project_technology WHERE project_id = (SELECT id FROM projects WHERE title = 'Digitale');
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Swift', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Swift');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'Swift';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'SwiftUI', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'SwiftUI');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'SwiftUI';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Localization', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Localization');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'Localization';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Git', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Git');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'Git';
INSERT INTO technologies (name, created_at, updated_at) SELECT 'GitHub', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'GitHub');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'GitHub';

-- Tambahan tech stack Nookio
INSERT INTO technologies (name, created_at, updated_at) SELECT 'REST API', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'REST API');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'REST API' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'MVVM', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'MVVM');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'MVVM' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Async/Await', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Async/Await');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'Async/Await' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'UserNotifications', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'UserNotifications');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'UserNotifications' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'TestFlight', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'TestFlight');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Nookio' AND t.name = 'TestFlight' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);

-- Tambahan tech stack Digitale
INSERT INTO technologies (name, created_at, updated_at) SELECT 'iPadOS', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'iPadOS');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'iPadOS' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'iCloud', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'iCloud');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'iCloud' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Reusable UI Components', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Reusable UI Components');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'Reusable UI Components' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Pull Requests', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Pull Requests');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'Pull Requests' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'App Store', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'App Store');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'Digitale' AND t.name = 'App Store' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);

-- Tambahan tech stack dropTo
INSERT INTO technologies (name, created_at, updated_at) SELECT 'SwiftData', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'SwiftData');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'dropTo' AND t.name = 'SwiftData' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'AVFoundation', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'AVFoundation');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'dropTo' AND t.name = 'AVFoundation' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'AppIntents', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'AppIntents');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'dropTo' AND t.name = 'AppIntents' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'ActivityKit', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'ActivityKit');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'dropTo' AND t.name = 'ActivityKit' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Async/Await', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Async/Await');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'dropTo' AND t.name = 'Async/Await' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);

-- Tambahan tech stack CODELONIZED
INSERT INTO technologies (name, created_at, updated_at) SELECT 'SceneKit', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'SceneKit');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'CODELONIZED' AND t.name = 'SceneKit' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'GameplayKit', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'GameplayKit');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'CODELONIZED' AND t.name = 'GameplayKit' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
INSERT INTO technologies (name, created_at, updated_at) SELECT 'Async/Await', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP FROM (SELECT 1 AS x) AS seed WHERE NOT EXISTS (SELECT 1 FROM technologies WHERE name = 'Async/Await');
INSERT INTO project_technology (project_id, technology_id) SELECT p.id, t.id FROM projects p, technologies t WHERE p.title = 'CODELONIZED' AND t.name = 'Async/Await' AND NOT EXISTS (SELECT 1 FROM project_technology x WHERE x.project_id = p.id AND x.technology_id = t.id);
