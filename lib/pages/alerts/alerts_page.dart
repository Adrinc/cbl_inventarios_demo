import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/models/alert.dart';
import 'package:inventarios_demo/widgets/alert_card.dart';
import 'package:inventarios_demo/pages/alerts/widgets/alert_settings_dialog.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  // Mock data - Alertas de demostración
  final List<_AlertWithProduct> _mockAlerts = [
    // Stock Agotado (critical)
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-001',
        type: AlertType.outOfStock,
        productId: 'prod-001',
        level: AlertLevel.critical,
        date: DateTime.now().subtract(const Duration(hours: 2)),
        message:
            'Este producto está completamente agotado. Se necesita reabastecimiento urgente.',
        actionSuggestion:
            'Registra una entrada de stock o transfiere desde otro almacén',
      ),
      productName: 'Cable HDMI 2m Premium',
      productSku: 'HDMI-002',
      currentStock: 0,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-002',
        type: AlertType.outOfStock,
        productId: 'prod-002',
        level: AlertLevel.critical,
        date: DateTime.now().subtract(const Duration(hours: 5)),
        message: 'Stock agotado. No hay unidades disponibles para venta.',
        actionSuggestion: 'Generar orden de compra inmediata',
      ),
      productName: 'Mouse Logitech M720',
      productSku: 'MOUSE-005',
      currentStock: 0,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-003',
        type: AlertType.outOfStock,
        productId: 'prod-003',
        level: AlertLevel.critical,
        date: DateTime.now().subtract(const Duration(hours: 8)),
        message: 'Producto sin stock desde hace 8 horas.',
        actionSuggestion: 'Contactar con proveedor para reabastecimiento',
      ),
      productName: 'Teclado Mecánico RGB K95',
      productSku: 'KEYB-010',
      currentStock: 0,
    ),

    // Stock Bajo (warning)
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-004',
        type: AlertType.lowStock,
        productId: 'prod-004',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(hours: 1)),
        message:
            'El stock está por debajo del mínimo configurado (10 unidades).',
        actionSuggestion: 'Planifica un pedido de reabastecimiento pronto',
      ),
      productName: 'Laptop HP ProBook 450',
      productSku: 'LAP-001',
      currentStock: 3,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-005',
        type: AlertType.lowStock,
        productId: 'prod-005',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(hours: 4)),
        message: 'Solo quedan 5 unidades en inventario.',
        actionSuggestion:
            'Considera aumentar el stock antes del próximo pico de ventas',
      ),
      productName: 'Monitor Samsung 24" FHD',
      productSku: 'MON-042',
      currentStock: 5,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-006',
        type: AlertType.lowStock,
        productId: 'prod-006',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(hours: 6)),
        message: 'Stock bajo: 8 unidades disponibles.',
        actionSuggestion: 'Verificar demanda histórica y ajustar pedido',
      ),
      productName: 'Disco SSD 1TB Samsung',
      productSku: 'SSD-025',
      currentStock: 8,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-007',
        type: AlertType.lowStock,
        productId: 'prod-007',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(hours: 12)),
        message: 'El inventario está cerca del mínimo.',
        actionSuggestion: 'Programa reabastecimiento para la próxima semana',
      ),
      productName: 'Webcam Logitech C920',
      productSku: 'WEB-008',
      currentStock: 6,
    ),

    // Próximos a vencer (warning)
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-008',
        type: AlertType.expiringSoon,
        productId: 'prod-008',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(days: 1)),
        message:
            'Este producto vence en 15 días. Considera promociones para acelerar la salida.',
        actionSuggestion:
            'Crear campaña promocional o transferir a otro punto de venta',
      ),
      productName: 'Batería Recargable AA x8',
      productSku: 'BAT-012',
      currentStock: 45,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-009',
        type: AlertType.expiringSoon,
        productId: 'prod-009',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(days: 2)),
        message: 'Vencimiento próximo: 20 días restantes.',
        actionSuggestion: 'Aplicar descuento del 10% para liquidación',
      ),
      productName: 'Pilas Alcalinas AAA x24',
      productSku: 'BAT-018',
      currentStock: 120,
    ),

    // Discrepancias (critical)
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-010',
        type: AlertType.discrepancy,
        productId: 'prod-010',
        level: AlertLevel.critical,
        date: DateTime.now().subtract(const Duration(hours: 3)),
        message:
            'Se detectó una diferencia de 5 unidades entre el stock físico y el sistema.',
        actionSuggestion:
            'Realizar conteo físico y ajustar stock en el sistema',
      ),
      productName: 'Router TP-Link AC1200',
      productSku: 'NET-006',
      currentStock: 15,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-011',
        type: AlertType.discrepancy,
        productId: 'prod-011',
        level: AlertLevel.warning,
        date: DateTime.now().subtract(const Duration(hours: 10)),
        message: 'Posible discrepancia detectada en el último inventario.',
        actionSuggestion: 'Verificar movimientos recientes y confirmar stock',
      ),
      productName: 'Impresora HP LaserJet',
      productSku: 'PRINT-003',
      currentStock: 7,
    ),

    // Sin movimiento (info)
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-012',
        type: AlertType.noMovement,
        productId: 'prod-012',
        level: AlertLevel.info,
        date: DateTime.now().subtract(const Duration(days: 3)),
        message:
            'Este producto no ha tenido movimientos en los últimos 90 días.',
        actionSuggestion: 'Evalúa descontinuar o crear promoción especial',
      ),
      productName: 'Adaptador VGA a HDMI',
      productSku: 'ADP-009',
      currentStock: 28,
    ),
    _AlertWithProduct(
      alert: Alert(
        id: 'alert-013',
        type: AlertType.noMovement,
        productId: 'prod-013',
        level: AlertLevel.info,
        date: DateTime.now().subtract(const Duration(days: 5)),
        message: 'Sin actividad por 120 días. Stock inmovilizado.',
        actionSuggestion: 'Considera transferir a otra ubicación o liquidar',
      ),
      productName: 'Cable SCART Antiguo',
      productSku: 'CBL-OLD-01',
      currentStock: 50,
    ),
  ];

  // Estado de secciones colapsables
  final Map<AlertType, bool> _sectionExpanded = {
    AlertType.outOfStock: true,
    AlertType.lowStock: true,
    AlertType.expiringSoon: false,
    AlertType.discrepancy: false,
    AlertType.noMovement: false,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    final activeAlerts = _mockAlerts.where((a) => !a.alert.resolved).length;
    final resolvedToday = 3; // Mock: alertas resueltas hoy

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF111827) : const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Título y botón de configuración
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications_active_rounded,
                        color: Color(0xFFEF4444),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alertas de Inventario',
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  isDark ? Colors.white : Colors.grey.shade900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Gestiona las alertas y notificaciones',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? Colors.white60
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _showSettingsDialog,
                      icon: const Icon(Icons.settings_rounded),
                      tooltip: 'Configurar Alertas',
                      style: IconButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF3B82F6).withOpacity(0.1),
                        foregroundColor: const Color(0xFF3B82F6),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Contadores
                Row(
                  children: [
                    Expanded(
                      child: _buildCounterCard(
                        'Alertas Activas',
                        activeAlerts.toString(),
                        Icons.warning_rounded,
                        const Color(0xFFEF4444),
                        isDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildCounterCard(
                        'Resueltas Hoy',
                        resolvedToday.toString(),
                        Icons.check_circle_rounded,
                        const Color(0xFF10B981),
                        isDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Lista de alertas por secciones
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(isMobile ? 16 : 24),
              children: [
                // 🔴 Stock Agotado
                _buildAlertSection(
                  AlertType.outOfStock,
                  '🔴 Stock Agotado',
                  const Color(0xFFEF4444),
                  isDark,
                ),

                const SizedBox(height: 12),

                // 🟠 Stock Bajo
                _buildAlertSection(
                  AlertType.lowStock,
                  '🟠 Stock Bajo',
                  const Color(0xFFF59E0B),
                  isDark,
                ),

                const SizedBox(height: 12),

                // 📅 Próximos a Vencer
                _buildAlertSection(
                  AlertType.expiringSoon,
                  '📅 Próximos a Vencer',
                  const Color(0xFFF59E0B),
                  isDark,
                ),

                const SizedBox(height: 12),

                // 🔍 Discrepancias Detectadas
                _buildAlertSection(
                  AlertType.discrepancy,
                  '🔍 Discrepancias Detectadas',
                  const Color(0xFF8B5CF6),
                  isDark,
                ),

                const SizedBox(height: 12),

                // 📉 Sin Movimiento
                _buildAlertSection(
                  AlertType.noMovement,
                  '📉 Sin Movimiento',
                  const Color(0xFF6B7280),
                  isDark,
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white60 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertSection(
    AlertType type,
    String title,
    Color color,
    bool isDark,
  ) {
    final alerts = _mockAlerts
        .where((a) => a.alert.type == type && !a.alert.resolved)
        .toList();
    final isExpanded = _sectionExpanded[type] ?? false;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 3),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          // Header de la sección
          InkWell(
            onTap: () {
              setState(() {
                _sectionExpanded[type] = !isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getIconForType(type),
                      color: color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.grey.shade900,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${alerts.length}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: isDark ? Colors.white38 : Colors.grey.shade400,
                  ),
                ],
              ),
            ),
          ),

          // Lista de alertas
          if (isExpanded)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: alerts.isEmpty
                  ? _buildEmptyState(isDark)
                  : Column(
                      children: alerts
                          .map((alertWithProduct) => AlertCard(
                                alert: alertWithProduct.alert,
                                productName: alertWithProduct.productName,
                                productSku: alertWithProduct.productSku,
                                currentStock: alertWithProduct.currentStock,
                                onActionTaken: () {
                                  // Aquí podríamos actualizar el estado
                                  // Por ahora solo es demo
                                },
                              ))
                          .toList(),
                    ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 48,
            color: isDark ? Colors.white24 : Colors.grey.shade300,
          ),
          const SizedBox(height: 12),
          Text(
            'No hay alertas en esta categoría',
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(AlertType type) {
    switch (type) {
      case AlertType.outOfStock:
        return Icons.remove_shopping_cart_rounded;
      case AlertType.lowStock:
        return Icons.warning_rounded;
      case AlertType.expiringSoon:
        return Icons.event_busy_rounded;
      case AlertType.discrepancy:
        return Icons.error_outline_rounded;
      case AlertType.noMovement:
        return Icons.pause_circle_outline_rounded;
    }
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => const AlertSettingsDialog(),
    );
  }
}

// Clase auxiliar para combinar alerta con info del producto
class _AlertWithProduct {
  final Alert alert;
  final String productName;
  final String productSku;
  final int currentStock;

  _AlertWithProduct({
    required this.alert,
    required this.productName,
    required this.productSku,
    required this.currentStock,
  });
}
