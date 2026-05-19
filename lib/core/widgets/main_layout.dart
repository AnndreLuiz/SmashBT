import 'package:flutter/material.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  final int selectedIndex;

  final Function(int) onSelect;

  const MainLayout({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 260,
            color: const Color(0xFF181818),
            child: Column(
              children: [
                const SizedBox(height: 40),

                const Icon(
                  Icons.sports_tennis,
                  size: 64,
                  color: Color(0xFFFFD54F),
                ),

                const SizedBox(height: 16),

                const Text(
                  'SmashBT',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 40),

                sidebarItem(
                  icon: Icons.dashboard,
                  title: 'Dashboard',
                  index: 0,
                ),

                sidebarItem(icon: Icons.people, title: 'Jogadores', index: 1),

                sidebarItem(
                  icon: Icons.emoji_events,
                  title: 'Torneios',
                  index: 2,
                ),

                sidebarItem(
                  icon: Icons.sports_score,
                  title: 'Super 8',
                  index: 3,
                ),

                sidebarItem(
                  icon: Icons.leaderboard,
                  title: 'Ranking',
                  index: 4,
                ),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'SmashBT v1.0',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
              ],
            ),
          ),

          Expanded(child: child),
        ],
      ),
    );
  }

  Widget sidebarItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    final selected = selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          onSelect(index);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFFD54F) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: selected ? Colors.black : Colors.white),

              const SizedBox(width: 16),

              Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.black : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
