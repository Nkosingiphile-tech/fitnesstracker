import 'package:flutter/material.dart';

class FoodSearchScreen extends StatelessWidget {
  final String mealName;

  const FoodSearchScreen({super.key, required this.mealName});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0F24), // Dark Navy Background
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0F24),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(mealName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF3B82F6))),
              const Icon(Icons.arrow_drop_down, color: Color(0xFF3B82F6)),
            ],
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            // 1. SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF161C33),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFF3B82F6).withOpacity(0.3)),
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search for a food',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                    prefixIcon: const Icon(Icons.search, color: Colors.white54),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),

            // 2. TABS
            TabBar(
              isScrollable: true,
              indicatorColor: const Color(0xFF3B82F6),
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.5),
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'My Meals'),
                Tab(text: 'My Recipes'),
                Tab(text: 'My Foods'),
              ],
            ),
            
            // 3. TAB CONTENT
            Expanded(
              child: TabBarView(
                children: [
                  _buildAllTab(),
                  _buildEmptyState(Icons.restaurant_menu, 'Log Your Go-To Meals Faster.', 'Create and save your favorite meals to log quickly again and again.', 'Create a Meal', 'Copy Previous Meal'),
                  _buildEmptyState(Icons.menu_book, 'Mom\'s Meatloaf Isn\'t In The Database (Yet).', 'Add your favorite recipes for fast-and-easy logging every time.', 'Create a Recipe', 'Discover Recipes'),
                  _buildEmptyState(Icons.fastfood, 'When 14 Million Foods Isn\'t Enough.', 'Can\'t find it in our database? Create your own food for easy logging.', 'Create a Food', 'Quick add'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- TAB 1: "ALL" CONTENT ---
  Widget _buildAllTab() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      children: [
        // Action Buttons Row
        Row(
          children: const [
            Expanded(child: _ActionButton(icon: Icons.camera_alt, label: 'Food Scanner', isNew: true)),
            SizedBox(width: 16),
            Expanded(child: _ActionButton(icon: Icons.qr_code_scanner, label: 'Scan a Barcode')),
          ],
        ),
        const SizedBox(height: 32),

        // History Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('History', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF161C33),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  Icon(Icons.filter_list, color: Colors.white.withOpacity(0.7), size: 16),
                  const SizedBox(width: 6),
                  Text('Most Recent', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // History List
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF161C33),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: const [
              _HistoryTile(title: 'More Slices Brown Bread', subtitle: '575 cal, Sasko, 6.0 slices'),
              _Divider(),
              _HistoryTile(title: 'Chocolate cake', subtitle: '290 cal, Kroger cake, 1.0 slice'),
              _Divider(),
              _HistoryTile(title: 'Sweet chilli', subtitle: '495 cal, Chippas, 1.0 bag'),
              _Divider(),
              _HistoryTile(title: 'Protein Milkshake', subtitle: '173 cal, Parmalat, 1.0 bottle'),
              _Divider(),
              _HistoryTile(title: 'Maize Chips', subtitle: '259 cal, Spookies, 50.0 g'),
            ],
          ),
        ),
      ],
    );
  }

  // --- EMPTY STATES (Meals, Recipes, Foods) ---
  Widget _buildEmptyState(IconData graphic, String title, String subtitle, String btn1, String btn2) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _ActionButton(icon: Icons.add_circle_outline, label: btn1)),
              const SizedBox(width: 16),
              Expanded(child: _ActionButton(icon: Icons.copy, label: btn2)),
            ],
          ),
          const Spacer(),
          Icon(graphic, size: 80, color: const Color(0xFF3B82F6).withOpacity(0.5)),
          const SizedBox(height: 24),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(subtitle, textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

// --- HELPER WIDGETS ---

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isNew;

  const _ActionButton({required this.icon, required this.label, this.isNew = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF161C33),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isNew)
            Positioned(
              top: -5,
              right: 15,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFF3B82F6), borderRadius: BorderRadius.circular(4)),
                child: const Text('NEW', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ),
          Column(
            children: [
              Icon(icon, color: const Color(0xFF3B82F6), size: 32),
              const SizedBox(height: 12),
              Text(label, style: const TextStyle(color: Color(0xFF3B82F6), fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _HistoryTile({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0A0F24),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: Color(0xFF3B82F6), size: 20),
              onPressed: () {},
              constraints: const BoxConstraints(),
              padding: const EdgeInsets.all(8),
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, color: Colors.white.withOpacity(0.05), indent: 16, endIndent: 16);
  }
}