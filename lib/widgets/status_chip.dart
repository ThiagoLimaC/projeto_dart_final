import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final String status;

  Color _statusColor(BuildContext context) {
    switch (status) {
      case 'ativo':
        return Theme.of(context).colorScheme.primary;
      case 'entregue':
        return Colors.orange;
      case 'arquivado':
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(context);
    return Chip(
      backgroundColor: color.withOpacity(0.1),
      label: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
