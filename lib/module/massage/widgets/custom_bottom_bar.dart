import 'package:flutter/material.dart';
class CustomBottomNavigationBar extends StatefulWidget {
  final ValueChanged<int> onIndexChanged;

  const CustomBottomNavigationBar({super.key, required this.onIndexChanged});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}
class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    widget.onIndexChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.0,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            index: 0,
            icon: Icons.widgets_outlined,
            label: 'Workspace',
          ),
          _buildNavItem(index: 1, icon: Icons.home_outlined, label: 'Home'),
          _buildNavItem(
            index: 2,
            icon: Icons.chat_bubble_outline,
            label: 'Chat',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;
    final Color color = isSelected ? Colors.deepOrange : Colors.grey[600]!;

    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28.0, color: color),
            const SizedBox(height: 4.0),
            Text(label, style: TextStyle(fontSize: 12.0, color: color)),
          ],
        ),
      ),
    );
  }
}