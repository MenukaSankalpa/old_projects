import 'package:flutter/material.dart';

class HealthCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const HealthCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      color: color.withOpacity(0.2),
      child: ListTile(
        leading: Icon(icon, size: 40, color: color),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
