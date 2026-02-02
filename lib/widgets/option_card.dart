import 'package:flutter/material.dart';

class OptionCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool selected;

  const OptionCard({
    super.key,
    required this.title,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: selected ? const Color(0xFF22C55E).withOpacity(0.1) : Colors.white,
        border: Border.all(
          color: selected ? const Color(0xFF22C55E) : Colors.grey.shade200,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: ListTile(
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        trailing: selected
            ? const Icon(Icons.check_circle, color: Color(0xFF22C55E))
            : null,
        onTap: onTap,
      ),
    );
  }
}
