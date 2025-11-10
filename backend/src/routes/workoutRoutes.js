import express from 'express';
import { createWorkout, getMyWorkouts } from '../controllers/workoutController.js';
import protect from '../middleware/authMiddleware.js';

const router = express.Router();

router.post('/', protect, createWorkout);
router.get('/', protect, getMyWorkouts);

export default router;
