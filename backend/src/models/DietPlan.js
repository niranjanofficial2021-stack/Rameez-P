import mongoose from 'mongoose';

const dietPlanSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  title: { type: String, required: true },
  calories: { type: Number, required: true },
  meals: [{ type: String }],
}, { timestamps: true });

export default mongoose.model('DietPlan', dietPlanSchema);
