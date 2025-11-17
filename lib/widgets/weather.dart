import 'package:flutter/material.dart';

class Weather extends StatelessWidget {
  const Weather({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.cloud, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Text('23°', style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          const Text('70% chance of rain', style: TextStyle(color: Colors.white70)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white10),
            child: const Icon(Icons.person, color: Colors.white),
          )
        ],
      ),
    );
  }
}