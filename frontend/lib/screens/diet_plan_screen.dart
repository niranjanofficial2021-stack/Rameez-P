import 'package:flutter/material.dart';

class DietPlanScreen extends StatefulWidget {
  const DietPlanScreen({super.key});

  @override
  State<DietPlanScreen> createState() => _DietPlanScreenState();
}

class _DietPlanScreenState extends State<DietPlanScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> dietPlans = [
    {
      "meal": "Breakfast",
      "food": "Oatmeal with Banana & Almonds",
      "calories": 350,
      "icon": Icons.breakfast_dining
    },
    {
      "meal": "Mid-Morning Snack",
      "food": "Greek Yogurt with Honey",
      "calories": 200,
      "icon": Icons.local_cafe
    },
    {
      "meal": "Lunch",
      "food": "Grilled Chicken Salad with Olive Oil",
      "calories": 500,
      "icon": Icons.lunch_dining
    },
    {
      "meal": "Evening Snack",
      "food": "Apple with Peanut Butter",
      "calories": 180,
      "icon": Icons.local_dining
    },
    {
      "meal": "Dinner",
      "food": "Baked Salmon with Steamed Veggies",
      "calories": 600,
      "icon": Icons.dinner_dining
    },
    {
      "meal": "Hydration",
      "food": "Drink 2–3 Liters of Water",
      "calories": 0,
      "icon": Icons.water_drop
    },
    {
      "meal": "Post-Workout",
      "food": "Protein Shake + Banana",
      "calories": 250,
      "icon": Icons.fitness_center
    },
    {
      "meal": "Cheat Meal",
      "food": "A small slice of pizza 🍕 (Weekend only!)",
      "calories": 300,
      "icon": Icons.fastfood
    },
    {
      "meal": "Supplements",
      "food": "Omega-3 + Multivitamins",
      "calories": 50,
      "icon": Icons.medical_services
    },
    {
      "meal": "Bedtime",
      "food": "Warm milk with turmeric",
      "calories": 150,
      "icon": Icons.nightlight_round
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildDietCard(Map<String, dynamic> diet, int index) {
    final colors = [
      [Colors.tealAccent.shade400, Colors.teal.shade700],
      [Colors.orangeAccent.shade400, Colors.deepOrange],
      [Colors.lightBlueAccent, Colors.blueAccent],
      [Colors.pinkAccent.shade100, Colors.pink],
      [Colors.greenAccent.shade400, Colors.green.shade700],
    ];
    final gradient = colors[index % colors.length];

    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradient.last.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                diet["icon"],
                size: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    diet["meal"],
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    diet["food"],
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "${diet["calories"]} kcal",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Column(
        children: const [
          SizedBox(height: 10),
          Icon(Icons.restaurant_menu, size: 90, color: Colors.white),
          SizedBox(height: 10),
          Text(
            "Your Daily Diet Plan",
            style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            "Eat clean, stay fit 🥗",
            style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Diet Plan'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF56ab2f), Color(0xFFa8e063)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: dietPlans.length,
                  itemBuilder: (context, index) =>
                      _buildDietCard(dietPlans[index], index),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  "Follow this diet daily for best results 💪",
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontStyle: FontStyle.italic),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
