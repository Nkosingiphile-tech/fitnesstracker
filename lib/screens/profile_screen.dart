import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        children: [
          // 1. HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Profile', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(
                 icon: const Icon(Icons.settings_outlined, color: Colors.white),
                 onPressed: () {
                   Navigator.push(
                     context,
                     MaterialPageRoute(
                       builder: (context) => const SettingsScreen(),
                     ),
                   );
                 },
               ),
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Color(0xFF6D48FF),
                    child: Text('N', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),

          // 2. WEIGHT PROGRESS CHART
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Weight Progress', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const Icon(Icons.chevron_right, color: Colors.white54),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161C33), // Dark Navy Card
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                // Stats Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Start', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    const Text('123 kg', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    const Text('Current', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    const Text('121 kg', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    const Text('Change', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    Row(
                      children: const [
                        Icon(Icons.arrow_downward, color: Color(0xFF14B8A6), size: 16),
                        Text(' 2 kg', style: TextStyle(color: Color(0xFF14B8A6), fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                // Line Chart
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        minX: 0, maxX: 4, minY: 118, maxY: 124,
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 122),
                              FlSpot(1, 121.8),
                              FlSpot(2, 121.4),
                              FlSpot(3, 121.1),
                              FlSpot(4, 121),
                            ],
                            isCurved: true,
                            color: const Color(0xFF14B8A6), // Mint green line
                            barWidth: 3,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              checkToShowDot: (spot, barData) => spot.x == 0 || spot.x == 4, // Only show start and end dots
                            ),
                            belowBarData: BarAreaData(show: false),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // 3. ACTIVITY GOALS
          const Text('Activity goals', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _ProfileDropdown(label: 'Steps', value: '10,000')),
              SizedBox(width: 16),
              Expanded(child: _ProfileDropdown(label: 'Heart Points', value: '40')),
            ],
          ),
          const SizedBox(height: 32),

          // 4. BEDTIME SCHEDULE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Bedtime schedule', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Switch(
                value: true,
                onChanged: (val) {},
                activeColor: const Color(0xFF3B82F6),
                activeTrackColor: const Color(0xFF3B82F6).withOpacity(0.3),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(child: _ProfileDropdown(label: 'Get in bed', value: '23:00')),
              SizedBox(width: 16),
              Expanded(child: _ProfileDropdown(label: 'Wake up', value: '07:00')),
            ],
          ),
          const SizedBox(height: 32),

          // 5. ABOUT YOU
          const Text('About you', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _ProfileDropdown(label: 'Gender', value: 'Male')),
              SizedBox(width: 16),
              Expanded(child: _ProfileDropdown(label: 'Birthday', value: '31 Oct 2004')),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              // Notice the blue border on the weight box to mimic the active state
              Expanded(child: _ProfileDropdown(label: 'Weight', value: '122 kg', isActive: true)),
              SizedBox(width: 16),
              Expanded(child: _ProfileDropdown(label: 'Height', value: '173 cm')),
            ],
          ),
          
          const SizedBox(height: 100), // Padding for the floating action buttons
        ],
      ),
    );
  }
}

// Helper Widget for the Outline Dropdown Fields
class _ProfileDropdown extends StatelessWidget {
  final String label;
  final String value;
  final bool isActive;

  const _ProfileDropdown({required this.label, required this.value, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? const Color(0xFF3B82F6) : Colors.white.withOpacity(0.2), // Blue border if active
          width: isActive ? 1.5 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
              Icon(Icons.arrow_drop_down, color: Colors.white.withOpacity(0.6), size: 20),
            ],
          ),
        ],
      ),
    );
  }
}