import 'dart:async';
import 'package:flutter/material.dart';

class WorkoutPlanScreen extends StatefulWidget {
  const WorkoutPlanScreen({super.key});

  @override
  State<WorkoutPlanScreen> createState() => _WorkoutPlanScreenState();
}

class _WorkoutPlanScreenState extends State<WorkoutPlanScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  int completedCount = 0;
  int streakDays = 5;
  int workoutTime = 45;
  Timer? _quoteTimer;
  String currentQuote = "";

  final List<Map<String, dynamic>> workouts = [
    {"name": "Push Ups", "sets": "3 x 15", "done": false, "muscle": "Chest, Triceps", "tip": "Keep your core tight."},
    {"name": "Squats", "sets": "4 x 20", "done": false, "muscle": "Legs, Glutes", "tip": "Keep your back straight."},
    {"name": "Plank Hold", "sets": "3 x 1 min", "done": false, "muscle": "Core, Shoulders", "tip": "Don’t let hips sag."},
    {"name": "Lunges", "sets": "3 x 15 each leg", "done": false, "muscle": "Legs, Core", "tip": "Step forward and stay balanced."},
    {"name": "Crunches", "sets": "4 x 20", "done": false, "muscle": "Abs", "tip": "Exhale as you crunch up."},
    {"name": "Jumping Jacks", "sets": "3 x 40", "done": false, "muscle": "Full Body", "tip": "Keep rhythm and posture."},
    {"name": "Mountain Climbers", "sets": "4 x 30", "done": false, "muscle": "Core, Legs", "tip": "Quick knees, steady form."},
    {"name": "Burpees", "sets": "3 x 12", "done": false, "muscle": "Full Body", "tip": "Explode upwards in jump."},
    {"name": "Bicep Curls", "sets": "4 x 12", "done": false, "muscle": "Biceps", "tip": "Avoid swinging weights."},
    {"name": "Tricep Dips", "sets": "3 x 15", "done": false, "muscle": "Triceps", "tip": "Keep elbows close."},
    {"name": "Shoulder Press", "sets": "3 x 12", "done": false, "muscle": "Shoulders", "tip": "Press straight overhead."},
    {"name": "Pull Ups", "sets": "3 x 10", "done": false, "muscle": "Back, Biceps", "tip": "Full range every rep."},
    {"name": "Deadlifts", "sets": "4 x 8", "done": false, "muscle": "Back, Legs", "tip": "Lift with legs, not back."},
    {"name": "Leg Press", "sets": "4 x 10", "done": false, "muscle": "Legs", "tip": "Control your descent."},
    {"name": "Cool Down Stretch", "sets": "5 min", "done": false, "muscle": "Full Body", "tip": "Deep breathing and relax."},
  ];

  final List<String> quotes = [
    "Train insane or remain the same 💥",
    "Push harder than yesterday 💪",
    "Your only limit is you.",
    "Sweat. Smile. Repeat.",
    "Discipline beats motivation.",
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    quotes.shuffle();
    currentQuote = quotes.first;

    _quoteTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      setState(() {
        quotes.shuffle();
        currentQuote = quotes.first;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _quoteTimer?.cancel();
    super.dispose();
  }

  void toggleWorkoutDone(int index) {
    setState(() {
      workouts[index]["done"] = !workouts[index]["done"];
      completedCount = workouts.where((w) => w["done"]).length;
    });
  }

  Widget _buildHeader() {
    double progress = completedCount / workouts.length;
    return FadeTransition(
      opacity: _fadeAnim,
      child: Column(
        children: [
          const Icon(Icons.fitness_center, size: 80, color: Colors.white),
          const SizedBox(height: 10),
          const Text(
            "Workout Dashboard",
            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            "🔥 Streak: $streakDays Days | ⏱ $workoutTime mins",
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 15),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 110,
                width: 110,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 10,
                  backgroundColor: Colors.white24,
                  color: Colors.greenAccent,
                ),
              ),
              Text(
                "${(progress * 100).toStringAsFixed(0)}%",
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 15),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            child: Text(
              key: ValueKey(currentQuote),
              currentQuote,
              style: const TextStyle(color: Colors.white70, fontSize: 14, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout, int index) {
    final gradient = workout["done"]
        ? [Colors.greenAccent.shade400, Colors.green]
        : [Colors.blueAccent.shade200, Colors.indigo];

    return FadeTransition(
      opacity: _fadeAnim,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: gradient.last.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4)),
          ],
        ),
        child: ExpansionTile(
          iconColor: Colors.white,
          collapsedIconColor: Colors.white,
          title: Row(
            children: [
              Icon(workout["done"] ? Icons.check_circle : Icons.fitness_center_outlined, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  workout["name"],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              Switch(
                value: workout["done"],
                onChanged: (_) => toggleWorkoutDone(index),
                activeColor: Colors.white,
              ),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12, left: 12, right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Sets/Reps: ${workout["sets"]}", style: const TextStyle(color: Colors.white)),
                  Text("Muscles: ${workout["muscle"]}", style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  Text("Tip: ${workout["tip"]}",
                      style: const TextStyle(color: Colors.white60, fontSize: 13, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showGuidelines(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Center(
                child: Icon(Icons.rule, color: Colors.green, size: 50),
              ),
              SizedBox(height: 10),
              Center(
                child: Text("Workout Guidelines 🏋️",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 20),
              Text("• Warm up 5–10 minutes before starting."),
              Text("• Focus on form, not just reps."),
              Text("• Rest 60–90 seconds between sets."),
              Text("• Stay hydrated throughout your workout."),
              Text("• Stretch and cool down post-session."),
              Text("• Log your progress weekly."),
              SizedBox(height: 10),
              Center(
                child: Text("Stay safe. Train smart. 💚",
                    style: TextStyle(color: Colors.black54, fontStyle: FontStyle.italic)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Workout Plan'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showGuidelines(context),
        icon: const Icon(Icons.rule),
        label: const Text("Guidelines"),
        backgroundColor: Colors.greenAccent.shade700,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0f2027), Color(0xFF203a43), Color(0xFF2c5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              _buildHeader(),
              const SizedBox(height: 15),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: workouts.length,
                  itemBuilder: (context, index) => _buildWorkoutCard(workouts[index], index),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: Text(
                  "Consistency builds champions 🏆",
                  style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
