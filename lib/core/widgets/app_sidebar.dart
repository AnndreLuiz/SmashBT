import 'package:flutter/material.dart';

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF181818),
      child: Column(
        children: [
          const SizedBox(height: 40),

          const Text(
            '🏆 SmashBT',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 40),

          sidebarItem(Icons.home, 'Dashboard', 0),
          sidebarItem(Icons.people, 'Jogadores', 1),
          sidebarItem(Icons.emoji_events, 'Torneios', 2),
          sidebarItem(Icons.local_fire_department, 'Super 8', 3),
          sidebarItem(Icons.workspace_premium, 'Rei/Rainha', 4),
          sidebarItem(Icons.bar_chart, 'Ranking', 5),
          sidebarItem(Icons.history, 'Histórico', 6),
        ],
      ),
    );
  }

  Widget sidebarItem(IconData icon, String title, int index) {
    final isSelected = selectedIndex == index;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? const Color(0xFFFFD54F) : Colors.white,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? const Color(0xFFFFD54F) : Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () => onSelect(index),
    );
  }
}
