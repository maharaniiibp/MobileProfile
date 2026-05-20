import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String nilai;
  final String label;
  final String description;

  const StatCard({
    super.key,
    required this.nilai,
    required this.label,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(

        onTap: () {
          showDialog(
            context: context,

            builder: (_) => AlertDialog(
              title: Text(label),
              content: Text(description),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Tutup'),
                ),
              ],
            ),
          );
        },

        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),

            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),

          child: Column(
            children: [

              Text(
                nilai,

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                label,

                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}