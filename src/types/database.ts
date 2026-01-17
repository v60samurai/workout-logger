// Database types for Supabase
// These types match the schema in supabase/migrations/001_initial_schema.sql

export type ExerciseCategory =
  | 'chest'
  | 'back'
  | 'legs'
  | 'shoulders'
  | 'arms'
  | 'core'
  | 'cardio'

export type Equipment =
  | 'barbell'
  | 'dumbbell'
  | 'cable'
  | 'machine'
  | 'bodyweight'
  | 'kettlebell'
  | 'bands'
  | 'other'

// ============================================
// Table Types
// ============================================

export interface Profile {
  id: string
  username: string | null
  created_at: string
  updated_at: string
}

export interface Exercise {
  id: string
  user_id: string | null
  name: string
  category: ExerciseCategory
  equipment: Equipment | null
  is_custom: boolean
  created_at: string
}

export interface WorkoutSession {
  id: string
  user_id: string
  name: string | null
  started_at: string
  completed_at: string | null
  notes: string | null
  created_at: string
}

export interface WorkoutEntry {
  id: string
  session_id: string
  exercise_id: string
  set_number: number
  reps: number | null
  weight: number | null
  duration_seconds: number | null
  distance_meters: number | null
  rpe: number | null
  notes: string | null
  created_at: string
}

export interface WorkoutTemplate {
  id: string
  user_id: string
  name: string
  description: string | null
  created_at: string
  updated_at: string
}

export interface TemplateExercise {
  id: string
  template_id: string
  exercise_id: string
  order_index: number
  target_sets: number | null
  target_reps: string | null
  target_weight: number | null
  notes: string | null
}

// ============================================
// Insert Types (for creating new records)
// ============================================

export interface ProfileInsert {
  id: string
  username?: string | null
}

export interface ExerciseInsert {
  id?: string
  user_id?: string | null
  name: string
  category: ExerciseCategory
  equipment?: Equipment | null
  is_custom?: boolean
}

export interface WorkoutSessionInsert {
  id?: string
  user_id: string
  name?: string | null
  started_at?: string
  completed_at?: string | null
  notes?: string | null
}

export interface WorkoutEntryInsert {
  id?: string
  session_id: string
  exercise_id: string
  set_number: number
  reps?: number | null
  weight?: number | null
  duration_seconds?: number | null
  distance_meters?: number | null
  rpe?: number | null
  notes?: string | null
}

export interface WorkoutTemplateInsert {
  id?: string
  user_id: string
  name: string
  description?: string | null
}

export interface TemplateExerciseInsert {
  id?: string
  template_id: string
  exercise_id: string
  order_index?: number
  target_sets?: number | null
  target_reps?: string | null
  target_weight?: number | null
  notes?: string | null
}

// ============================================
// Update Types (for updating existing records)
// ============================================

export interface ProfileUpdate {
  username?: string | null
  updated_at?: string
}

export interface ExerciseUpdate {
  name?: string
  category?: ExerciseCategory
  equipment?: Equipment | null
}

export interface WorkoutSessionUpdate {
  name?: string | null
  completed_at?: string | null
  notes?: string | null
}

export interface WorkoutEntryUpdate {
  set_number?: number
  reps?: number | null
  weight?: number | null
  duration_seconds?: number | null
  distance_meters?: number | null
  rpe?: number | null
  notes?: string | null
}

export interface WorkoutTemplateUpdate {
  name?: string
  description?: string | null
  updated_at?: string
}

export interface TemplateExerciseUpdate {
  exercise_id?: string
  order_index?: number
  target_sets?: number | null
  target_reps?: string | null
  target_weight?: number | null
  notes?: string | null
}

// ============================================
// Joined Types (for queries with relations)
// ============================================

export interface WorkoutEntryWithExercise extends WorkoutEntry {
  exercise: Exercise
}

export interface WorkoutSessionWithEntries extends WorkoutSession {
  entries: WorkoutEntryWithExercise[]
}

export interface TemplateExerciseWithExercise extends TemplateExercise {
  exercise: Exercise
}

export interface WorkoutTemplateWithExercises extends WorkoutTemplate {
  exercises: TemplateExerciseWithExercise[]
}

// ============================================
// Database Schema Type (for Supabase client)
// ============================================

export interface Database {
  public: {
    Tables: {
      profiles: {
        Row: Profile
        Insert: ProfileInsert
        Update: ProfileUpdate
      }
      exercises: {
        Row: Exercise
        Insert: ExerciseInsert
        Update: ExerciseUpdate
      }
      workout_sessions: {
        Row: WorkoutSession
        Insert: WorkoutSessionInsert
        Update: WorkoutSessionUpdate
      }
      workout_entries: {
        Row: WorkoutEntry
        Insert: WorkoutEntryInsert
        Update: WorkoutEntryUpdate
      }
      workout_templates: {
        Row: WorkoutTemplate
        Insert: WorkoutTemplateInsert
        Update: WorkoutTemplateUpdate
      }
      template_exercises: {
        Row: TemplateExercise
        Insert: TemplateExerciseInsert
        Update: TemplateExerciseUpdate
      }
    }
  }
}
