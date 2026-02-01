import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/globals.dart';

class InventoryHelpers {
  static String formatDate(String date) {
    try {
      final dateTime = DateTime.parse(date);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return date;
    }
  }

  static void showSuccessMessage(String message) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  static String getStockLevel(int stock) {
    if (stock == 0) {
      return 'Sin Stock';
    } else if (stock < 10) {
      return 'Crítico';
    } else if (stock < 30) {
      return 'Bajo';
    }
    return 'Óptimo';
  }
}
