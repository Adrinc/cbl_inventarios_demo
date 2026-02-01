import 'package:flutter/material.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String productName;
  final VoidCallback onConfirm;

  const DeleteConfirmationDialog({
    super.key,
    required this.productName,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      title: const Row(
        children: [
          Icon(
            Icons.warning_rounded,
            color: Color(0xFFEF4444),
            size: 28,
          ),
          SizedBox(width: 12),
          Text('Confirmar Eliminación'),
        ],
      ),
      content: Text(
        '¿Estás seguro de que deseas eliminar "$productName"?\n\nEsta acción no se puede deshacer.',
        style: TextStyle(
          color: isDark ? Colors.white70 : Colors.grey.shade700,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFEF4444),
            foregroundColor: Colors.white,
          ),
          child: const Text('Eliminar'),
        ),
      ],
    );
  }
}
