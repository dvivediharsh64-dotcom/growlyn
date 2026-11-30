import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart'; // Import for AnalyticsPage
import 'package:firebase_auth/firebase_auth.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Growlyn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
      // Add routes configuration
      routes: {
        '/AnalyticsPage': (context) => const AnalyticsPage(),
        // Add other routes as needed:
        // '/profilePage': (context) => const ProfilePage(),
        // '/dailyGrowthPage': (context) => const DailyGrowthPage(),
        // etc...
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Growlyn'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Center(
        child: Text('Hello, ${user?.displayName ?? "User"} 👋',
            style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showGrowthTools = false;
  final Map<String, bool> _habits = {
    'Meditation': false,
    'Workout': false,
    'Scrolling': false,
    'Late Sleep': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      appBar: AppBar(
        title: const Text("Growlyn", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome header
            _buildWelcomeHeader(),
            const SizedBox(height: 24),

            // Growth Stats Cards
            _buildGrowthStatsSection(),
            const SizedBox(height: 32),

            // Habits Section
            _buildHabitsSection(),
            const SizedBox(height: 32),

            // Action Buttons Grid
            _buildActionGrid(),
            const SizedBox(height: 32),

            // Growth Tools
            _buildGrowthToolsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text("Rahul Maurya", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text("rahul@example.com"),
            currentAccountPicture: const CircleAvatar(
              backgroundImage: NetworkImage(""),
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            margin: EdgeInsets.zero,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem("Profile", Icons.person_outline, "/profilePage"),
                _drawerItem("Daily Growth", Icons.trending_up, "/dailyGrowthPage"),
                _drawerItem("User Habits", Icons.checklist_rtl, "/userHabitsPage"),
                _drawerItem("Growth Analytics", Icons.insights, "/AnalyticsPage"),
                _drawerItem("Growlyn Chatbot", Icons.chat_bubble_outline, "/chatbotPage"),
                ExpansionTile(
                  leading: const Icon(Icons.extension),
                  title: const Text("Growth Tools"),
                  children: [
                    _drawerItem("Focus Timer", Icons.timer_outlined, "/focusTimer"),
                    _drawerItem("Meditation Guide", Icons.self_improvement, "/meditationGuide"),
                    _drawerItem("Stop Watch", Icons.timer_outlined, "/stopWatch"),
                    _drawerItem("Task List", Icons.task_alt, "/taskList"),
                    _drawerItem("Calendar", Icons.calendar_today, "/calendar"),
                    _drawerItem("Journal Buddy", Icons.book_outlined, "/journalBuddy"),
                  ],
                ),
                const Divider(height: 16),
                _drawerItem("About Us", Icons.info_outline, "/aboutUs"),
                _drawerItem("Contact Us", Icons.mail_outline, "/contactUs"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, IconData icon, String routeName) {
    return ListTile(
      leading: Icon(icon, size: 22),
      title: Text(title),
      minLeadingWidth: 24,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      onTap: () => Navigator.pushNamed(context, routeName),
    );
  }

  Widget _buildWelcomeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Hello, Rahul 👋", 
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold
          ),
        ),
        const SizedBox(height: 8),
        Text("Track your personal growth journey",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant
          ),
        ),
      ],
    );
  }

  Widget _buildGrowthStatsSection() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/dailyGrowthPage'),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStatRow("Personal Growth", "+75%", Colors.green, 0.75),
            const SizedBox(height: 20),
            _buildStatRow("Negative Patterns", "-25%", Colors.red, 0.25),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color, double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          minHeight: 10,
          borderRadius: BorderRadius.circular(20),
          backgroundColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
          color: color,
        ),
      ],
    );
  }

  Widget _buildHabitsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("DAILY HABITS", 
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary
          ),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildHabitColumn(
                "Positive Habits", 
                [
                  _buildHabitTile("Meditation", "+5", Colors.green, _habits['Meditation']!, 
                    (v) => setState(() => _habits['Meditation'] = v!))
                ],
                Colors.green
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildHabitColumn(
                "Negative Habits", 
                [
                  _buildHabitTile("Scrolling", "-5", Colors.red, _habits['Scrolling']!, 
                    (v) => setState(() => _habits['Scrolling'] = v!))
                ],
                Colors.red
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHabitColumn(String title, List<Widget> habits, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color
          )),
          const SizedBox(height: 12),
          ...habits,
        ],
      ),
    );
  }

  Widget _buildHabitTile(String habit, String value, Color color, bool checked, Function(bool?) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: CheckboxListTile(
        title: Text(habit),
        subtitle: Text(value, style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold
        )),
        value: checked,
        onChanged: onChanged,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        dense: true,
      ),
    );
  }

  Widget _buildActionGrid() {
    final items = [
      _GridItem("Add Habit", Icons.add_circle_outline, '/AddHabitPage'),
      _GridItem("My Habits", Icons.list_alt, '/MyHabitsPage'),
      _GridItem("Progress", Icons.assessment, '/ProgressPage'),
      _GridItem("Analytics", Icons.analytics, '/AnalyticsPage'), // Fixed route
      _GridItem("Chatbot", Icons.chat, '/chatbotPage'),
      _GridItem("Journal", Icons.book, '/journalBuddy'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("ACTIONS", 
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
          children: items.map((item) => _buildGridCard(item)).toList(),
        ),
      ],
    );
  }

  Widget _buildGridCard(_GridItem item) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.pushNamed(context, item.route),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 32, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(item.label, 
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrowthToolsSection() {
    final tools = [
      _GridItem("Focus Timer", Icons.timer, '/focusTimer'),
      _GridItem("Meditation", Icons.self_improvement, '/meditationGuide'),
      _GridItem("Stop Watch", Icons.timer_3, '/stopWatch'),
      _GridItem("Task List", Icons.task, '/taskList'),
      _GridItem("Calendar", Icons.calendar_month, '/calendar'),
      _GridItem("Journal", Icons.book, '/journalBuddy'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text("GROWTH TOOLS", 
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary
            ),
          ),
          trailing: IconButton(
            icon: Icon(
              _showGrowthTools ? Icons.expand_less : Icons.expand_more,
              color: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () => setState(() => _showGrowthTools = !_showGrowthTools),
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _showGrowthTools ? GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
            children: tools.map((tool) => _buildGridCard(tool)).toList(),
          ) : null,
        ),
      ],
    );
  }
}

class _GridItem {
  final String label;
  final IconData icon;
  final String route;

  const _GridItem(this.label, this.icon, this.route);
}

// Add your AnalyticsPage class here if it's in the same file
// Or keep it in a separate file and import it (recommended)
class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: const Center(child: Text('Analytics Page Content')),
    );
  }
}