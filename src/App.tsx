import { Routes, Route } from 'react-router-dom'
import { Dumbbell, Plus } from 'lucide-react'

function HomePage() {
  return (
    <div className="min-h-screen bg-background flex flex-col">
      {/* Main content */}
      <main className="flex-1 flex items-center justify-center px-6">
        <div className="text-center">
          {/* Icon with glow */}
          <div className="relative inline-flex items-center justify-center mb-8">
            <div className="absolute w-24 h-24 bg-accent/20 rounded-full blur-xl animate-pulse" />
            <div className="relative w-16 h-16 bg-surface-light rounded-2xl flex items-center justify-center border border-border">
              <Dumbbell className="w-8 h-8 text-accent" />
            </div>
          </div>

          {/* Title */}
          <h1 className="text-3xl font-bold text-text-primary mb-2">
            Workout Logger
          </h1>
          <p className="text-text-secondary text-sm mb-10">
            Simple. Focused. Effective.
          </p>

          {/* CTA Button */}
          <button className="inline-flex items-center gap-2 bg-accent hover:bg-accent-hover text-white font-medium px-6 py-3 rounded-xl transition-colors">
            <Plus className="w-5 h-5" />
            Start Workout
          </button>
        </div>
      </main>

      {/* Minimal footer stats hint */}
      <footer className="px-6 pb-8">
        <div className="max-w-sm mx-auto grid grid-cols-3 gap-4 text-center">
          <div className="bg-surface rounded-xl p-4 border border-border">
            <p className="text-2xl font-bold text-text-primary">0</p>
            <p className="text-xs text-text-secondary mt-1">Workouts</p>
          </div>
          <div className="bg-surface rounded-xl p-4 border border-border">
            <p className="text-2xl font-bold text-text-primary">0</p>
            <p className="text-xs text-text-secondary mt-1">Exercises</p>
          </div>
          <div className="bg-surface rounded-xl p-4 border border-border">
            <p className="text-2xl font-bold text-text-primary">0</p>
            <p className="text-xs text-text-secondary mt-1">This Week</p>
          </div>
        </div>
      </footer>
    </div>
  )
}

function App() {
  return (
    <Routes>
      <Route path="/" element={<HomePage />} />
    </Routes>
  )
}

export default App
