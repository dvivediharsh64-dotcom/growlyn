// File: analytics_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/percent_indicator.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  int _selectedTimeFrame = 0; // 0=Weekly, 1=Monthly, 2=Yearly
  final CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Map<DateTime, double> _heatmapData = {};
  
  @override
  void initState() {
    super.initState();
    _generateMockData();
  }

  void _generateMockData() {
    // Generate mock heatmap data
    final now = DateTime.now();
    for (int i = 0; i < 90; i++) {
      final date = now.subtract(Duration(days: 90 - i));
      final value = 20 + (i % 30) * 2 + (i % 7) * 5;
      _heatmapData[date] = value.toDouble();
    }
  }

  String get _timeFrameLabel {
    switch (_selectedTimeFrame) {
      case 0: return "Weekly";
      case 1: return "Monthly";
      case 2: return "Yearly";
      default: return "Weekly";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Growth Analytics", 
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Timeframe selector
            _buildTimeFrameSelector(),
            const SizedBox(height: 16),
            
            // Main insights grid
            _buildInsightsGrid(),
            const SizedBox(height: 24),
            
            // Growth trend chart
            _buildGrowthTrendChart(),
            const SizedBox(height: 24),
            
            // Habit categories breakdown
            _buildCategoryBreakdown(),
            const SizedBox(height: 24),
            
            // Good vs bad habits
            _buildGoodBadHabits(),
            const SizedBox(height: 24),
            
            // Habit completion radar
            _buildHabitRadar(),
            const SizedBox(height: 24),
            
            // Heatmap calendar
            _buildHeatmapCalendar(),
            const SizedBox(height: 24),
            
            // Consistency chart
            _buildConsistencyChart(),
            const SizedBox(height: 24),
            
            // Personalized insights
            _buildPersonalizedInsights(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeFrameSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildTimeFrameButton("Weekly", 0),
          _buildTimeFrameButton("Monthly", 1),
          _buildTimeFrameButton("Yearly", 2),
        ],
      ),
    );
  }

  Widget _buildTimeFrameButton(String label, int index) {
    final isSelected = _selectedTimeFrame == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () => setState(() => _selectedTimeFrame = index),
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected 
              ? Theme.of(context).colorScheme.primary 
              : Theme.of(context).colorScheme.surfaceContainerHighest,
            foregroundColor: isSelected ? Colors.white : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: Text(label),
        ),
      ),
    );
  }

  Widget _buildInsightsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.3,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _buildInsightCard(
          title: "Current Streak",
          value: "7 days",
          icon: Icons.local_fire_department,
          color: Colors.orange,
          subtitle: "🔥 Keep going!",
        ),
        _buildInsightCard(
          title: "Growth Rate",
          value: "+2.3%/day",
          icon: Icons.trending_up,
          color: Colors.green,
          subtitle: "Above average",
        ),
        _buildInsightCard(
          title: "Habit Completion",
          value: "78%",
          icon: Icons.check_circle,
          color: Colors.blue,
          subtitle: "Good consistency",
        ),
        _buildInsightCard(
          title: "Best Category",
          value: "Mental",
          icon: Icons.psychology,
          color: Colors.purple,
          subtitle: "Strong focus",
        ),
      ],
    );
  }

  Widget _buildInsightCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    String subtitle = "",
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildGrowthTrendChart() {
    final data = _selectedTimeFrame == 0 ? _weeklyData : 
                _selectedTimeFrame == 1 ? _monthlyData : _yearlyData;
    final maxY = data.map((e) => e.y).reduce((a, b) => a > b ? a : b) * 1.2;
    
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "GROWTH TREND",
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
                  gridData: FlGridData(show: true),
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
                  minX: 0,
                  maxX: data.length.toDouble() - 1,
                  minY: 0,
                  maxY: maxY,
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

  Widget _buildCategoryBreakdown() {
    final categories = [
      _CategoryData("Physical", 35, Colors.blue),
      _CategoryData("Mental", 45, Colors.purple),
      _CategoryData("Social", 25, Colors.green),
      _CategoryData("Nutrition", 30, Colors.orange),
      _CategoryData("Other", 15, Colors.grey),
    ];
    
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "HABIT CATEGORIES",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      tooltipBgColor: Colors.black87,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()}%',
                          const TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index >= 0 && index < categories.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                categories[index].name,
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 40,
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
                  ),
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                  barGroups: categories.asMap().entries.map((e) {
                    final i = e.key;
                    final cat = e.value;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: cat.value.toDouble(),
                          color: cat.color,
                          width: 24,
                          borderRadius: BorderRadius.circular(4),
                        )
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoodBadHabits() {
    final goodValue = 75.0;
    final badValue = 25.0;
    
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "GOOD VS BAD HABITS",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      CircularPercentIndicator(
                        radius: 60,
                        lineWidth: 12,
                        percent: goodValue / 100,
                        center: Text(
                          "${goodValue.toInt()}%",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        progressColor: Colors.green,
                        backgroundColor: Colors.green.shade100,
                        circularStrokeCap: CircularStrokeCap.round,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Positive Habits",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      CircularPercentIndicator(
                        radius: 60,
                        lineWidth: 12,
                        percent: badValue / 100,
                        center: Text(
                          "${badValue.toInt()}%",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        progressColor: Colors.red,
                        backgroundColor: Colors.red.shade100,
                        circularStrokeCap: CircularStrokeCap.round,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Negative Patterns",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    goodValue > 70 ? Icons.emoji_events : Icons.lightbulb_outline,
                    color: goodValue > 70 ? Colors.amber : Theme.of(context).colorScheme.primary,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      goodValue > 70 
                        ? "Amazing balance! You're focusing on positive growth."
                        : "Try to reduce negative patterns for better growth.",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitRadar() {
    final categories = [
      _RadarData("Physical", 0.8),
      _RadarData("Mental", 0.9),
      _RadarData("Social", 0.6),
      _RadarData("Nutrition", 0.7),
      _RadarData("Sleep", 0.5),
      _RadarData("Focus", 0.85),
    ];
    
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "HABIT BALANCE RADAR",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: RadarChart(
                RadarChartData(
                  dataSets: [
                    RadarDataSet(
                      fillColor: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                      borderColor: Theme.of(context).colorScheme.primary,
                      dataEntries: categories.map((cat) => 
                        RadarEntry(value: cat.value)
                      ).toList(),
                    ),
                  ],
                  radarBackgroundColor: Colors.transparent,
                  borderData: FlBorderData(show: false),
                  radarBorderData: const BorderSide(color: Colors.grey, width: 1),
                  titlePositionPercentageOffset: 0.2,
                  getTitle: (index, angle) {
                    return RadarChartTitle(
                      text: categories[index].name,
                      angle: angle,
                    );
                  },
                  titleTextStyle: const TextStyle(fontSize: 12, color: Colors.black),
                  tickCount: 5,
                  ticksTextStyle: const TextStyle(fontSize: 10, color: Colors.grey),
                  tickBorderData: const BorderSide(color: Colors.grey, width: 0.5),
                  gridBorderData: const BorderSide(color: Colors.grey, width: 0.5),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                _getRadarInterpretation(categories),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getRadarInterpretation(List<_RadarData> categories) {
    final minValue = categories.map((e) => e.value).reduce((a, b) => a < b ? a : b);
    final maxValue = categories.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    
    if (maxValue - minValue < 0.2) {
      return "Excellent balance! Your habits are well-rounded.";
    } else if (minValue < 0.5) {
      return "Focus on improving your weaker areas for better growth.";
    }
    return "Good overall balance with some areas to strengthen.";
  }

  Widget _buildHeatmapCalendar() {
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "DAILY GROWTH HEATMAP",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TableCalendar(
              firstDay: DateTime.now().subtract(const Duration(days: 90)),
              lastDay: DateTime.now(),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  final value = _heatmapData[day] ?? 0;
                  Color color = Colors.grey.shade200;
                  
                  if (value > 80) {
                    color = Colors.green.shade800;
                  } else if (value > 60) color = Colors.green.shade600;
                  else if (value > 40) color = Colors.green.shade400;
                  else if (value > 20) color = Colors.green.shade200;
                  
                  return Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${day.day}',
                        style: TextStyle(
                          color: color.computeLuminance() > 0.5 
                            ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildHeatmapLegend("Low", Colors.green.shade200),
                _buildHeatmapLegend("Medium", Colors.green.shade400),
                _buildHeatmapLegend("High", Colors.green.shade600),
                _buildHeatmapLegend("Peak", Colors.green.shade800),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeatmapLegend(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildConsistencyChart() {
    final data = [
      const FlSpot(0, 1),
      const FlSpot(1, 1),
      const FlSpot(2, 1),
      const FlSpot(3, 0),
      const FlSpot(4, 1),
      const FlSpot(5, 1),
      const FlSpot(6, 1),
      const FlSpot(7, 0),
      const FlSpot(8, 1),
      const FlSpot(9, 1),
      const FlSpot(10, 1),
      const FlSpot(11, 1),
      const FlSpot(12, 1),
      const FlSpot(13, 1),
      const FlSpot(14, 1),
    ];
    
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
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "CONSISTENCY OVER TIME",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 150,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: 14,
                  minY: 0,
                  maxY: 1.2,
                  lineBarsData: [
                    LineChartBarData(
                      spots: data,
                      isCurved: true,
                      color: Theme.of(context).colorScheme.primary,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      belowBarData: BarAreaData(show: false),
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 5,
                            color: spot.y == 1 
                              ? Colors.green 
                              : Colors.red,
                            strokeWidth: 0,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildConsistencyIndicator("Consistent", Colors.green),
                const SizedBox(width: 24),
                _buildConsistencyIndicator("Missed", Colors.red),
              ],
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                "14/15 days completed (93%)",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsistencyIndicator(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(label),
      ],
    );
  }

  Widget _buildPersonalizedInsights() {
    final insights = [
      "Your meditation habit is boosting mental growth by 15% daily",
      "Late nights are reducing your productivity - try to sleep earlier",
      "Physical activity has increased 25% this month - great job!",
      "You're most consistent on Tuesdays and Thursdays",
    ];
    
    return Card(
      elevation: 2,
      color: Theme.of(context).colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Theme.of(context).colorScheme.primary,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  "PERSONALIZED INSIGHTS",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...insights.map((insight) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      insight,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text("See More Insights"),
            ),
          ],
        ),
      ),
    );
  }
  
  // Mock data for charts
  final List<FlSpot> _weeklyData = [
    const FlSpot(0, 20),
    const FlSpot(1, 35),
    const FlSpot(2, 45),
    const FlSpot(3, 60),
    const FlSpot(4, 65),
    const FlSpot(5, 75),
    const FlSpot(6, 82),
  ];
  
  final List<FlSpot> _monthlyData = [
    const FlSpot(0, 10),
    const FlSpot(1, 15),
    const FlSpot(2, 22),
    const FlSpot(3, 30),
    const FlSpot(4, 40),
    const FlSpot(5, 50),
    const FlSpot(6, 55),
    const FlSpot(7, 60),
    const FlSpot(8, 65),
    const FlSpot(9, 68),
    const FlSpot(10, 72),
    const FlSpot(11, 75),
    const FlSpot(12, 78),
    const FlSpot(13, 80),
    const FlSpot(14, 82),
    const FlSpot(15, 83),
    const FlSpot(16, 84),
    const FlSpot(17, 85),
    const FlSpot(18, 86),
    const FlSpot(19, 87),
    const FlSpot(20, 88),
    const FlSpot(21, 89),
    const FlSpot(22, 90),
    const FlSpot(23, 91),
    const FlSpot(24, 92),
    const FlSpot(25, 93),
    const FlSpot(26, 94),
    const FlSpot(27, 95),
    const FlSpot(28, 96),
    const FlSpot(29, 97),
  ];
  
  final List<FlSpot> _yearlyData = [
    const FlSpot(0, 20),
    const FlSpot(1, 25),
    const FlSpot(2, 30),
    const FlSpot(3, 35),
    const FlSpot(4, 40),
    const FlSpot(5, 45),
    const FlSpot(6, 50),
    const FlSpot(7, 55),
    const FlSpot(8, 60),
    const FlSpot(9, 65),
    const FlSpot(10, 70),
    const FlSpot(11, 75),
  ];
}

class _CategoryData {
  final String name;
  final int value;
  final Color color;

  _CategoryData(this.name, this.value, this.color);
}

class _RadarData {
  final String name;
  final double value;

  _RadarData(this.name, this.value);
}