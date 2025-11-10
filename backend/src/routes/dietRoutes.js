import express from 'express';
import { createDiet, getMyDiets } from '../controllers/dietController.js';
import protect from '../middleware/authMiddleware.js';

const router = express.Router();

router.post('/', protect, createDiet);
router.get('/', protect, getMyDiets);

export default router;
