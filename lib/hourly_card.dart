import 'package:flutter/material.dart';

class HourlyCard extends StatelessWidget {
  final String time;
  final String value;
  final IconData icon;
  const HourlyCard({
    super.key,
    required this.time,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22.0, 10.0, 22.0, 10.0),
        child: Column(
          spacing: 10.0,
          children: [
            Text(time, style: TextStyle(fontWeight: FontWeight.bold)),
            Icon(icon, size: 30),
            Text(value),
          ],
        ),
      ),
    );
  }
}
