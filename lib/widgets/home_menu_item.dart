import 'package:flutter/material.dart';

class HomeMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const HomeMenuItem({super.key, required this.icon, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87), textAlign: TextAlign.center),
      ],
    );
  }
}