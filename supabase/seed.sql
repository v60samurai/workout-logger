-- Workout Logger Seed Data
-- Common exercises (global, user_id = NULL)

-- ============================================
-- CHEST EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Bench Press', 'chest', 'barbell', FALSE),
('Incline Bench Press', 'chest', 'barbell', FALSE),
('Decline Bench Press', 'chest', 'barbell', FALSE),
('Dumbbell Bench Press', 'chest', 'dumbbell', FALSE),
('Incline Dumbbell Press', 'chest', 'dumbbell', FALSE),
('Dumbbell Fly', 'chest', 'dumbbell', FALSE),
('Cable Crossover', 'chest', 'cable', FALSE),
('Push-up', 'chest', 'bodyweight', FALSE),
('Chest Dip', 'chest', 'bodyweight', FALSE);

-- ============================================
-- BACK EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Deadlift', 'back', 'barbell', FALSE),
('Barbell Row', 'back', 'barbell', FALSE),
('Pull-up', 'back', 'bodyweight', FALSE),
('Chin-up', 'back', 'bodyweight', FALSE),
('Lat Pulldown', 'back', 'cable', FALSE),
('Seated Cable Row', 'back', 'cable', FALSE),
('Dumbbell Row', 'back', 'dumbbell', FALSE),
('T-Bar Row', 'back', 'barbell', FALSE),
('Face Pull', 'back', 'cable', FALSE);

-- ============================================
-- LEG EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Squat', 'legs', 'barbell', FALSE),
('Front Squat', 'legs', 'barbell', FALSE),
('Leg Press', 'legs', 'machine', FALSE),
('Lunges', 'legs', 'dumbbell', FALSE),
('Romanian Deadlift', 'legs', 'barbell', FALSE),
('Leg Curl', 'legs', 'machine', FALSE),
('Leg Extension', 'legs', 'machine', FALSE),
('Calf Raise', 'legs', 'machine', FALSE),
('Bulgarian Split Squat', 'legs', 'dumbbell', FALSE),
('Hip Thrust', 'legs', 'barbell', FALSE);

-- ============================================
-- SHOULDER EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Overhead Press', 'shoulders', 'barbell', FALSE),
('Dumbbell Shoulder Press', 'shoulders', 'dumbbell', FALSE),
('Arnold Press', 'shoulders', 'dumbbell', FALSE),
('Lateral Raise', 'shoulders', 'dumbbell', FALSE),
('Front Raise', 'shoulders', 'dumbbell', FALSE),
('Rear Delt Fly', 'shoulders', 'dumbbell', FALSE),
('Upright Row', 'shoulders', 'barbell', FALSE),
('Shrugs', 'shoulders', 'dumbbell', FALSE);

-- ============================================
-- ARM EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Barbell Curl', 'arms', 'barbell', FALSE),
('Dumbbell Curl', 'arms', 'dumbbell', FALSE),
('Hammer Curl', 'arms', 'dumbbell', FALSE),
('Preacher Curl', 'arms', 'barbell', FALSE),
('Cable Curl', 'arms', 'cable', FALSE),
('Tricep Pushdown', 'arms', 'cable', FALSE),
('Skull Crusher', 'arms', 'barbell', FALSE),
('Overhead Tricep Extension', 'arms', 'dumbbell', FALSE),
('Dips', 'arms', 'bodyweight', FALSE),
('Close-Grip Bench Press', 'arms', 'barbell', FALSE);

-- ============================================
-- CORE EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Plank', 'core', 'bodyweight', FALSE),
('Cable Crunch', 'core', 'cable', FALSE),
('Hanging Leg Raise', 'core', 'bodyweight', FALSE),
('Ab Wheel Rollout', 'core', 'other', FALSE),
('Russian Twist', 'core', 'bodyweight', FALSE),
('Dead Bug', 'core', 'bodyweight', FALSE),
('Mountain Climbers', 'core', 'bodyweight', FALSE);

-- ============================================
-- CARDIO EXERCISES
-- ============================================

INSERT INTO exercises (name, category, equipment, is_custom) VALUES
('Treadmill Run', 'cardio', 'machine', FALSE),
('Stationary Bike', 'cardio', 'machine', FALSE),
('Rowing Machine', 'cardio', 'machine', FALSE),
('Elliptical', 'cardio', 'machine', FALSE),
('Jump Rope', 'cardio', 'other', FALSE),
('Stair Climber', 'cardio', 'machine', FALSE);
