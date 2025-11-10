import mongoose from 'mongoose';

const workoutPlanSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  title: { type: String, required: true },
  exercises: [{ name: String, sets: Number, reps: Number }],
}, { timestamps: true });

export default mongoose.model('WorkoutPlan', workoutPlanSchema);
