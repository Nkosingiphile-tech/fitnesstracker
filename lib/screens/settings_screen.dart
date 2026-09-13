import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F24), // Dark Navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F24),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Settings', style: TextStyle(color: Colors.white, fontSize: 18)),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: const [
          // UNITS SECTION
          _SectionHeader(title: 'Units'),
          _SettingsTile(title: 'Height', subtitle: 'Centimetres'),
          _SettingsTile(title: 'Weight', subtitle: 'Kilograms'),
          _SettingsTile(title: 'Distance', subtitle: 'Kilometres'),
          _SettingsTile(title: 'Energy', subtitle: 'Calories'),
          _Divider(),

          // HEALTH CONNECT SECTION
          _SectionHeader(title: 'Health Connect'),
          _SettingsSwitchTile(title: 'Sync Joy with Health Connect', initialValue: true),
          _SettingsTile(title: 'Manage data and access'),
          _Divider(),

          // DATA & PERSONALISATION SECTION
          _SectionHeader(title: 'Joy AI data and personalisation'),
          _SettingsTile(title: 'Manage connected apps'),
          _SettingsTile(title: 'Delete your data'),
          _SettingsTile(title: 'Manage Joy Assistant'),
          _Divider(),

          // TRACKING PREFERENCES SECTION
          _SectionHeader(title: 'Tracking preferences'),
          _SettingsSwitchTile(
            title: 'Track your activities',
            subtitle: 'Use phone sensors to track metrics like steps and distance in the background',
            initialValue: true,
          ),
          _SettingsSwitchTile(
            title: 'Use your location',
            subtitle: 'Include maps with activities that Joy tracks in the background',
            initialValue: true,
          ),
          _SettingsTile(title: 'Settings for other devices'),
          _Divider(),

          // NOTIFICATIONS SECTION
          _SectionHeader(title: 'Notifications'),
          _SettingsTile(title: 'Coaching messages'),
          _Divider(),

          // WORKOUTS SECTION
          _SectionHeader(title: 'Workouts'),
          _SettingsTile(title: 'Spoken announcements', subtitle: 'Off'),
          _Divider(),

          // DIAGNOSTICS SECTION
          _SectionHeader(title: 'Diagnostics'),
          _SettingsTile(title: 'Configure diagnostics', subtitle: 'Reports include details about your usage'),
          _Divider(),

          // DISPLAY SECTION
          _SectionHeader(title: 'Display'),
          SizedBox(height: 40), // Bottom padding
        ],
      ),
    );
  }
}

// --- HELPER WIDGETS ---

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Text(
        title,
        style: const TextStyle(color: Color(0xFF3B82F6), fontSize: 14, fontWeight: FontWeight.w600), // Blue accent color
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SettingsTile({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13, height: 1.3)),
            ]
          ],
        ),
      ),
    );
  }
}

class _SettingsSwitchTile extends StatefulWidget {
  final String title;
  final String? subtitle;
  final bool initialValue;

  const _SettingsSwitchTile({required this.title, this.subtitle, required this.initialValue});

  @override
  State<_SettingsSwitchTile> createState() => _SettingsSwitchTileState();
}

class _SettingsSwitchTileState extends State<_SettingsSwitchTile> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        crossAxisAlignment: widget.subtitle != null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 16)),
                  if (widget.subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(widget.subtitle!, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13, height: 1.3)),
                  ]
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: _value,
            onChanged: (val) {
              setState(() {
                _value = val;
              });
            },
            activeColor: const Color(0xFF3B82F6),
            activeTrackColor: const Color(0xFF3B82F6).withOpacity(0.4),
            inactiveThumbColor: Colors.white54,
            inactiveTrackColor: Colors.white.withOpacity(0.1),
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
    return Divider(height: 1, color: Colors.white.withOpacity(0.05));
  }
}