import { Routes, Route } from 'react-router-dom'
import { Dumbbell } from 'lucide-react'

function HomePage() {
  return (
    <div className="min-h-screen bg-background flex items-center justify-center">
      <div className="text-center">
        <div className="flex items-center justify-center gap-3 mb-4">
          <Dumbbell className="w-10 h-10 text-accent" />
          <h1 className="text-4xl font-bold text-text-primary">
            Workout Logger
          </h1>
        </div>
        <p className="text-text-secondary">
          Track your gains, crush your goals
        </p>
      </div>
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
