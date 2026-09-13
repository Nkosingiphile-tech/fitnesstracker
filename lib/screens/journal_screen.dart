import 'package:flutter/material.dart';
import 'food_search_screen.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        children: [
          // 1. HEADER & DATE SELECTOR
          Row(
            children: const [
              Text('Today', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          const SizedBox(height: 24),
          _buildCalendarWeek(),
          const SizedBox(height: 24),

          // 2. CALORIES CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161C33), // Dark Navy Card
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Calories', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(text: '290 cal ', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                          TextSpan(text: '/ 3,340', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14, fontFamily: 'Poppins')),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(text: '3,050 ', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                          TextSpan(text: 'left', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14, fontFamily: 'Poppins')),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Custom Blue Progress Bar
                Stack(
                  children: [
                    Container(height: 8, decoration: BoxDecoration(color: const Color(0xFF0A0F24), borderRadius: BorderRadius.circular(4))),
                    FractionallySizedBox(
                      widthFactor: 0.08, // Approx 290/3340
                      child: Container(height: 8, decoration: BoxDecoration(color: const Color(0xFF3B82F6), borderRadius: BorderRadius.circular(4))),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 3. MACROS CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161C33),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: 0,
                  top: 0,
                  child: Icon(Icons.swap_horiz, color: Colors.white54, size: 20),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _MacroColumn(title: 'Carbs', value: '41 g', total: '418', color: Color(0xFF14B8A6), progress: 0.1),
                    _MacroColumn(title: 'Fat', value: '14 g', total: '111', color: Color(0xFFA855F7), progress: 0.12),
                    _MacroColumn(title: 'Protein', value: '2 g', total: '167', color: Color(0xFFF59E0B), progress: 0.02),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // 4. DIARY SECTION HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Diary', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Text('View all', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
            ],
          ),
          const SizedBox(height: 16),

          // 5. MEAL CARDS
          const _MealCard(
            icon: Icons.coffee_outlined,
            mealName: 'Breakfast',
            foodDetails: 'Chocolate cake',
            calories: '290 cal',
          ),
          const _MealCard(
            icon: Icons.lunch_dining_outlined,
            mealName: 'Lunch',
            foodDetails: 'More Slices Brown Bread and 1 more',
            calories: '1,149 cal',
          ),
          const _MealCard(
            icon: Icons.ramen_dining_outlined,
            mealName: 'Dinner',
          ),
          const _MealCard(
            icon: Icons.cookie_outlined,
            mealName: 'Snacks',
          ),

          const SizedBox(height: 24),
          const Center(
            child: Text('Complete diary', style: TextStyle(color: Color(0xFF3B82F6), fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 100), // Padding for the floating action buttons
        ],
      ),
    );
  }

  // Helper widget for the top calendar
  Widget _buildCalendarWeek() {
    final days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days.asMap().entries.map((entry) {
        bool isActive = entry.key == 0; // First 'S' is active in your screenshot
        return Column(
          children: [
            Text(entry.value, style: TextStyle(color: isActive ? Colors.white : Colors.white.withOpacity(0.5), fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? Colors.white : Colors.transparent,
                border: Border.all(color: isActive ? Colors.white : Colors.white.withOpacity(0.3), width: 1.5),
              ),
              child: isActive ? const Icon(Icons.check, color: Color(0xFF0A0F24), size: 16) : null,
            ),
          ],
        );
      }).toList(),
    );
  }
}

// Helper Widget for Macros (Carbs, Fat, Protein)
class _MacroColumn extends StatelessWidget {
  final String title;
  final String value;
  final String total;
  final Color color;
  final double progress;

  const _MacroColumn({required this.title, required this.value, required this.total, required this.color, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: '$value ', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                  TextSpan(text: '/ $total', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12, fontFamily: 'Poppins')),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Stack(
              children: [
                Container(height: 6, decoration: BoxDecoration(color: const Color(0xFF0A0F24), borderRadius: BorderRadius.circular(3))),
                FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(height: 6, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Helper Widget for Meal Entries
class _MealCard extends StatelessWidget {
  final IconData icon;
  final String mealName;
  final String? foodDetails;
  final String? calories;

  const _MealCard({required this.icon, required this.mealName, this.foodDetails, this.calories});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161C33),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF3B82F6), size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mealName, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                if (foodDetails != null) ...[
                  const SizedBox(height: 8),
                  Text(foodDetails!, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
                  const SizedBox(height: 8),
                  Text(calories!, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                ]
              ],
            ),
          ),
          Row(
            children: [
              Icon(Icons.more_horiz, color: Colors.white.withOpacity(0.4)),
              const SizedBox(width: 12),
              ElevatedButton(
             onPressed: () {
               Navigator.push(
                 context,
                 MaterialPageRoute(
                   builder: (context) => FoodSearchScreen(mealName: mealName),
                 ),
               );
             },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A), // Deep Blue Log Button
                  foregroundColor: const Color(0xFF93C5FD), // Light Blue Text
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  minimumSize: const Size(60, 36),
                ),
                child: const Text('Log', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}