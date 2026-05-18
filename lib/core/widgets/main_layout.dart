import 'package:flutter/material.dart';
import 'app_sidebar.dart';

class MainLayout extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;
  final Widget child;

  const MainLayout({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          AppSidebar(selectedIndex: selectedIndex, onSelect: onSelect),

          Expanded(child: child),
        ],
      ),
    );
  }
}
