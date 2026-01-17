-- Workout Logger Initial Schema
-- Migration: 001_initial_schema.sql

-- ============================================
-- TABLES
-- ============================================

-- 1. Profiles (extends Supabase auth.users)
CREATE TABLE profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    username TEXT UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Exercises (master list of exercises)
CREATE TABLE exercises (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    category TEXT NOT NULL CHECK (category IN ('chest', 'back', 'legs', 'shoulders', 'arms', 'core', 'cardio')),
    equipment TEXT CHECK (equipment IN ('barbell', 'dumbbell', 'cable', 'machine', 'bodyweight', 'kettlebell', 'bands', 'other')),
    is_custom BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Workout Sessions
CREATE TABLE workout_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    name TEXT,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. Workout Entries (individual sets logged)
CREATE TABLE workout_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES workout_sessions(id) ON DELETE CASCADE,
    exercise_id UUID NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT,
    set_number INTEGER NOT NULL CHECK (set_number > 0),
    reps INTEGER CHECK (reps > 0),
    weight DECIMAL(6,2) CHECK (weight >= 0),
    duration_seconds INTEGER CHECK (duration_seconds > 0),
    distance_meters INTEGER CHECK (distance_meters > 0),
    rpe INTEGER CHECK (rpe >= 1 AND rpe <= 10),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 5. Workout Templates
CREATE TABLE workout_templates (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. Template Exercises (exercises in a template)
CREATE TABLE template_exercises (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    template_id UUID NOT NULL REFERENCES workout_templates(id) ON DELETE CASCADE,
    exercise_id UUID NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT,
    order_index INTEGER NOT NULL DEFAULT 0,
    target_sets INTEGER CHECK (target_sets > 0),
    target_reps TEXT,
    target_weight DECIMAL(6,2) CHECK (target_weight >= 0),
    notes TEXT
);

-- ============================================
-- INDEXES
-- ============================================

-- Workout sessions: optimize queries by user and date
CREATE INDEX idx_workout_sessions_user_date ON workout_sessions(user_id, started_at DESC);

-- Workout entries: optimize queries by session and exercise
CREATE INDEX idx_workout_entries_session ON workout_entries(session_id);
CREATE INDEX idx_workout_entries_exercise ON workout_entries(exercise_id);
CREATE INDEX idx_workout_entries_session_exercise ON workout_entries(session_id, exercise_id);

-- Exercises: optimize queries by user and category
CREATE INDEX idx_exercises_user ON exercises(user_id);
CREATE INDEX idx_exercises_category ON exercises(category);
CREATE INDEX idx_exercises_user_category ON exercises(user_id, category);

-- Templates: optimize queries by user
CREATE INDEX idx_workout_templates_user ON workout_templates(user_id);

-- Template exercises: optimize queries by template
CREATE INDEX idx_template_exercises_template ON template_exercises(template_id);

-- ============================================
-- FUNCTIONS
-- ============================================

-- Function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to create profile on user signup
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO profiles (id)
    VALUES (NEW.id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ============================================
-- TRIGGERS
-- ============================================

-- Auto-update updated_at for profiles
CREATE TRIGGER update_profiles_updated_at
    BEFORE UPDATE ON profiles
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Auto-update updated_at for workout_templates
CREATE TRIGGER update_workout_templates_updated_at
    BEFORE UPDATE ON workout_templates
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Auto-create profile on user signup
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION handle_new_user();

-- ============================================
-- ROW LEVEL SECURITY
-- ============================================

-- Enable RLS on all tables
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE exercises ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_templates ENABLE ROW LEVEL SECURITY;
ALTER TABLE template_exercises ENABLE ROW LEVEL SECURITY;

-- ============================================
-- RLS POLICIES: profiles
-- ============================================

-- Users can view their own profile
CREATE POLICY "Users can view own profile"
    ON profiles FOR SELECT
    USING (auth.uid() = id);

-- Users can update their own profile
CREATE POLICY "Users can update own profile"
    ON profiles FOR UPDATE
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- ============================================
-- RLS POLICIES: exercises
-- ============================================

-- Users can view all global exercises (user_id IS NULL) and their own custom exercises
CREATE POLICY "Users can view global and own exercises"
    ON exercises FOR SELECT
    USING (user_id IS NULL OR user_id = auth.uid());

-- Users can insert their own custom exercises
CREATE POLICY "Users can insert own exercises"
    ON exercises FOR INSERT
    WITH CHECK (user_id = auth.uid() AND is_custom = TRUE);

-- Users can update their own custom exercises
CREATE POLICY "Users can update own exercises"
    ON exercises FOR UPDATE
    USING (user_id = auth.uid() AND is_custom = TRUE)
    WITH CHECK (user_id = auth.uid() AND is_custom = TRUE);

-- Users can delete their own custom exercises
CREATE POLICY "Users can delete own exercises"
    ON exercises FOR DELETE
    USING (user_id = auth.uid() AND is_custom = TRUE);

-- ============================================
-- RLS POLICIES: workout_sessions
-- ============================================

-- Users can view their own sessions
CREATE POLICY "Users can view own sessions"
    ON workout_sessions FOR SELECT
    USING (user_id = auth.uid());

-- Users can insert their own sessions
CREATE POLICY "Users can insert own sessions"
    ON workout_sessions FOR INSERT
    WITH CHECK (user_id = auth.uid());

-- Users can update their own sessions
CREATE POLICY "Users can update own sessions"
    ON workout_sessions FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

-- Users can delete their own sessions
CREATE POLICY "Users can delete own sessions"
    ON workout_sessions FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- RLS POLICIES: workout_entries
-- ============================================

-- Users can view entries in their own sessions
CREATE POLICY "Users can view own entries"
    ON workout_entries FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM workout_sessions
            WHERE workout_sessions.id = workout_entries.session_id
            AND workout_sessions.user_id = auth.uid()
        )
    );

-- Users can insert entries in their own sessions
CREATE POLICY "Users can insert own entries"
    ON workout_entries FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM workout_sessions
            WHERE workout_sessions.id = workout_entries.session_id
            AND workout_sessions.user_id = auth.uid()
        )
    );

-- Users can update entries in their own sessions
CREATE POLICY "Users can update own entries"
    ON workout_entries FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM workout_sessions
            WHERE workout_sessions.id = workout_entries.session_id
            AND workout_sessions.user_id = auth.uid()
        )
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM workout_sessions
            WHERE workout_sessions.id = workout_entries.session_id
            AND workout_sessions.user_id = auth.uid()
        )
    );

-- Users can delete entries in their own sessions
CREATE POLICY "Users can delete own entries"
    ON workout_entries FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM workout_sessions
            WHERE workout_sessions.id = workout_entries.session_id
            AND workout_sessions.user_id = auth.uid()
        )
    );

-- ============================================
-- RLS POLICIES: workout_templates
-- ============================================

-- Users can view their own templates
CREATE POLICY "Users can view own templates"
    ON workout_templates FOR SELECT
    USING (user_id = auth.uid());

-- Users can insert their own templates
CREATE POLICY "Users can insert own templates"
    ON workout_templates FOR INSERT
    WITH CHECK (user_id = auth.uid());

-- Users can update their own templates
CREATE POLICY "Users can update own templates"
    ON workout_templates FOR UPDATE
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

-- Users can delete their own templates
CREATE POLICY "Users can delete own templates"
    ON workout_templates FOR DELETE
    USING (user_id = auth.uid());

-- ============================================
-- RLS POLICIES: template_exercises
-- ============================================

-- Users can view exercises in their own templates
CREATE POLICY "Users can view own template exercises"
    ON template_exercises FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM workout_templates
            WHERE workout_templates.id = template_exercises.template_id
            AND workout_templates.user_id = auth.uid()
        )
    );

-- Users can insert exercises in their own templates
CREATE POLICY "Users can insert own template exercises"
    ON template_exercises FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM workout_templates
            WHERE workout_templates.id = template_exercises.template_id
            AND workout_templates.user_id = auth.uid()
        )
    );

-- Users can update exercises in their own templates
CREATE POLICY "Users can update own template exercises"
    ON template_exercises FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM workout_templates
            WHERE workout_templates.id = template_exercises.template_id
            AND workout_templates.user_id = auth.uid()
        )
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM workout_templates
            WHERE workout_templates.id = template_exercises.template_id
            AND workout_templates.user_id = auth.uid()
        )
    );

-- Users can delete exercises in their own templates
CREATE POLICY "Users can delete own template exercises"
    ON template_exercises FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM workout_templates
            WHERE workout_templates.id = template_exercises.template_id
            AND workout_templates.user_id = auth.uid()
        )
    );
