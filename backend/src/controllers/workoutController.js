import WorkoutPlan from '../models/WorkoutPlan.js';

export const createWorkout = async (req, res) => {
  try {
    const { title, exercises } = req.body;
    const workout = await WorkoutPlan.create({ user: req.user._id, title, exercises });
    res.status(201).json(workout);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

export const getMyWorkouts = async (req, res) => {
  try {
    const workouts = await WorkoutPlan.find({ user: req.user._id });
    res.json(workouts);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
