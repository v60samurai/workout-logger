// Workout and exercise types will be defined here as features are built

export interface Exercise {
  id: string
  name: string
  sets: number
  reps: number
  weight: number
  notes?: string
}

export interface WorkoutSession {
  id: string
  date: string
  exercises: Exercise[]
  templateId?: string
  createdAt: string
  updatedAt: string
}

export interface WorkoutTemplate {
  id: string
  name: string
  exercises: Omit<Exercise, 'id'>[]
  createdAt: string
}
