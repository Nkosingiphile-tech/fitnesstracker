import 'package:flutter/material.dart';

void main() {
  runApp(const JoyFitnessApp());
}

class JoyFitnessApp extends StatelessWidget {
  const JoyFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Joy Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF202124), // Google Fit dark grey
        fontFamily: 'Roboto', 
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white), 
            onPressed: () {}
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Color(0xFF9D75CB), // The purple 'M' color from the screenshot
              child: Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // 1. CONCENTRIC RINGS
            SizedBox(
              width: 220,
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer Ring (e.g., Calorie Deficit)
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: CircularProgressIndicator(
                      value: 0.75, 
                      strokeWidth: 12,
                      backgroundColor: const Color(0xFF303134),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00C49A)), // Teal
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  // Inner Ring (e.g., Steps)
                  SizedBox(
                    width: 175,
                    height: 175,
                    child: CircularProgressIndicator(
                      value: 0.60,
                      strokeWidth: 12,
                      backgroundColor: const Color(0xFF303134),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF8AB4F8)), // Light Blue
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  // Center Numbers
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '13',
                        style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF00C49A)),
                      ),
                      Text(
                        '19,450', // Scaled for the heavy walking goals
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Color(0xFF8AB4F8)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 2. LEGEND
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, color: Color(0xFF00C49A), size: 18),
                SizedBox(width: 6),
                Text('Deficit', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16)),
                SizedBox(width: 32),
                Icon(Icons.directions_walk, color: Color(0xFF8AB4F8), size: 18),
                SizedBox(width: 6),
                Text('Steps', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 40),

            // 3. THREE COLUMN STATS ROW
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatColumn(value: '2,435', unit: 'Cal'),
                  _StatColumn(value: '19.5', unit: 'km'), // Accommodates the 19-20km daily routine
                  _StatColumn(value: '180', unit: 'Move Min'),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // 4. INFORMATION CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF303134),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Joy AI Tracking Active', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                        Icon(Icons.close, color: Colors.grey, size: 20),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your TDEE and calorie deficit are calculating automatically in the background. Just log your food and let the math engine do the rest.',
                      style: TextStyle(color: Colors.grey, height: 1.5, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      
      // 5. FAB & BOTTOM NAVIGATION
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF303134),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white), // Can be swapped for the Joy mic later
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF202124),
        selectedItemColor: const Color(0xFF8AB4F8),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Journal'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Helper Widget for the Stats Row
class _StatColumn extends StatelessWidget {
  final String value;
  final String unit;

  const _StatColumn({required this.value, required this.unit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Color(0xFF8AB4F8))),
        const SizedBox(height: 4),
        Text(unit, style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }
}