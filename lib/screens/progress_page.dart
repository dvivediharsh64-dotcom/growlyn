// File: progress_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  int _selectedPeriod = 0; // 0 = Weekly, 1 = Monthly
  int streak = 7;
  double todayGrowth = 82.0;

  final List<FlSpot> weeklyData = [
    const FlSpot(1, 20),
    const FlSpot(2, 35),
    const FlSpot(3, 45),
    const FlSpot(4, 60),
    const FlSpot(5, 65),
    const FlSpot(6, 75),
    const FlSpot(7, 82),
  ];

  final List<FlSpot> monthlyData = [
    const FlSpot(1, 10),
    const FlSpot(5, 25),
    const FlSpot(10, 30),
    const FlSpot(15, 45),
    const FlSpot(20, 60),
    const FlSpot(25, 70),
    const FlSpot(30, 82),
  ];

  final List<HabitPerformance> topHabits = [
    HabitPerformance("Meditation", 8.5, true, Icons.self_improvement),
    HabitPerformance("Workout", 7.2, true, Icons.fitness_center),
    HabitPerformance("Reading", 5.5, true, Icons.menu_book),
  ];

  final List<HabitPerformance> neglectedHabits = [
    HabitPerformance("Late Sleep", -4.2, false, Icons.nightlight_round),
    HabitPerformance("Social Media", -3.8, false, Icons.phone_android),
  ];

  final List<Achievement> achievements = [
    Achievement("3-day streak", "🎯 Beginner Badge", true),
    Achievement("7 days growth > 50%", "🌱 Growth Champion", true),
    Achievement("30 days no junk food", "🧠 Focus King", false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Progress", 
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Daily Growth Summary
            _buildDailyGrowthCard(),
            const SizedBox(height: 24),
            
            // Streak Tracker
            _buildStreakTracker(),
            const SizedBox(height: 24),
            
            // Chart Period Selector
            _buildChartPeriodSelector(),
            const SizedBox(height: 16),
            
            // Growth Chart
            _buildGrowthChart(),
            const SizedBox(height: 32),
            
            // Top Habits
            _buildHabitsSection(title: "🌟 TOP HABITS", habits: topHabits),
            const SizedBox(height: 24),
            
            // Neglected Habits
            _buildHabitsSection(title: "❌ NEGLECTED HABITS", habits: neglectedHabits),
            const SizedBox(height: 24),
            
            // Quote Banner
            _buildQuoteBanner(),
            const SizedBox(height: 24),
            
            // Achievements
            _buildAchievementsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyGrowthCard() {
    String message = "😴 Let's bounce back today!";
    Color messageColor = Colors.grey;
    
    if (todayGrowth > 75) {
      message = "🔥 You're on fire!";
      messageColor = Colors.orange;
    } else if (todayGrowth >= 40) {
      message = "🌱 Growing steady";
      messageColor = Colors.green;
    } else if (todayGrowth >= 10) {
      message = "⚙️ Keep it up!";
      messageColor = Theme.of(context).colorScheme.primary;
    }
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "TODAY'S GROWTH",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 150,
                  height: 150,
                  child: CircularProgressIndicator(
                    value: todayGrowth / 100,
                    strokeWidth: 12,
                    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      "${todayGrowth.toStringAsFixed(1)}%",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "growth",
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: messageColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakTracker() {
    Color streakColor = Colors.orange;
    if (streak > 14) streakColor = Colors.red;
    if (streak > 30) streakColor = Colors.purple;
    
    double flameSize = 28 + (streak.clamp(0, 30) / 30) * 20;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.local_fire_department,
                  size: flameSize,
                  color: streakColor.withOpacity(0.8),
                ),
                if (streak >= 7)
                  Positioned(
                    top: -5,
                    right: -5,
                    child: Icon(
                      Icons.emoji_events,
                      color: Colors.amber,
                      size: 28,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$streak-day streak",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: streakColor,
                  ),
                ),
                Text(
                  streak >= 7 
                    ? "🔥 Keep the fire burning!" 
                    : "Complete daily habits to extend your streak",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartPeriodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ChoiceChip(
          label: const Text("Weekly"),
          selected: _selectedPeriod == 0,
          onSelected: (selected) {
            setState(() {
              _selectedPeriod = 0;
            });
          },
          selectedColor: Theme.of(context).colorScheme.primary,
          labelStyle: TextStyle(
            color: _selectedPeriod == 0 ? Colors.white : null,
          ),
        ),
        const SizedBox(width: 16),
        ChoiceChip(
          label: const Text("Monthly"),
          selected: _selectedPeriod == 1,
          onSelected: (selected) {
            setState(() {
              _selectedPeriod = 1;
            });
          },
          selectedColor: Theme.of(context).colorScheme.primary,
          labelStyle: TextStyle(
            color: _selectedPeriod == 1 ? Colors.white : null,
          ),
        ),
      ],
    );
  }

  Widget _buildGrowthChart() {
    final data = _selectedPeriod == 0 ? weeklyData : monthlyData;
    final period = _selectedPeriod == 0 ? "WEEK" : "MONTH";
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "GROWTH OVER $period",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              value.toInt().toString(),
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            "${value.toInt()}%",
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                        reservedSize: 32,
                      ),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(
                      color: Theme.of(context).dividerColor,
                      width: 1,
                    ),
                  ),
                  minX: 1,
                  maxX: _selectedPeriod == 0 ? 7 : 30,
                  minY: 0,
                  maxY: 100,
                  lineBarsData: [
                    LineChartBarData(
                      spots: data,
                      isCurved: true,
                      color: Theme.of(context).colorScheme.primary,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary.withOpacity(0.3),
                            Colors.transparent,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      dotData: const FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitsSection({
    required String title,
    required List<HabitPerformance> habits,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: habits.map((habit) => _buildHabitTile(habit)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildHabitTile(HabitPerformance habit) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: habit.isGood 
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          habit.icon,
          color: habit.isGood ? Colors.green : Colors.red,
        ),
      ),
      title: Text(habit.name),
      subtitle: Text(
        "Avg. ${habit.isGood ? '+' : ''}${habit.value.toStringAsFixed(1)}% / day",
        style: TextStyle(
          color: habit.isGood ? Colors.green : Colors.red,
        ),
      ),
      trailing: Icon(
        habit.isGood ? Icons.arrow_upward : Icons.arrow_downward,
        color: habit.isGood ? Colors.green : Colors.red,
      ),
    );
  }

  Widget _buildQuoteBanner() {
    String quote = "Every champion was once a beginner.";
    String author = "Robin Sharma";
    
    if (todayGrowth > 75) {
      quote = "Success is a few simple disciplines repeated daily.";
      author = "Jim Rohn";
    } else if (todayGrowth > 40) {
      quote = "The secret of getting ahead is getting started.";
      author = "Mark Twain";
    }
    
    return Card(
      elevation: 2,
      color: Theme.of(context).colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              Icons.lightbulb_outline,
              size: 36,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              '"$quote"',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "- $author",
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            "🏅 YOUR ACHIEVEMENTS",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          childAspectRatio: 0.85,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: achievements.map((achievement) => 
            _buildAchievementCard(achievement)
          ).toList(),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Card(
      elevation: 2,
      color: achievement.unlocked 
        ? Theme.of(context).colorScheme.surface 
        : Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              achievement.emoji,
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 8),
            Text(
              achievement.requirement, // Fixed: Changed from title to requirement
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: achievement.unlocked 
                  ? Theme.of(context).colorScheme.onSurface 
                  : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            if (!achievement.unlocked) const SizedBox(height: 4),
            if (!achievement.unlocked)
              Icon(
                Icons.lock_outline,
                size: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}

class HabitPerformance {
  final String name;
  final double value;
  final bool isGood;
  final IconData icon;

  HabitPerformance(this.name, this.value, this.isGood, this.icon);
}

class Achievement {
  final String requirement;
  final String emoji;
  final bool unlocked;

  Achievement(this.requirement, this.emoji, this.unlocked);
}