import DietPlan from '../models/DietPlan.js';

export const createDiet = async (req, res) => {
  try {
    const { title, calories, meals } = req.body;
    const diet = await DietPlan.create({ user: req.user._id, title, calories, meals });
    res.status(201).json(diet);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

export const getMyDiets = async (req, res) => {
  try {
    const diets = await DietPlan.find({ user: req.user._id });
    res.json(diets);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
