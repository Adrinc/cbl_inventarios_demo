import 'package:flutter/material.dart';
import 'package:inventarios_demo/models/alert.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/helpers/globals.dart';
import 'package:intl/intl.dart';

class AlertCard extends StatefulWidget {
  final Alert alert;
  final String productName;
  final String productSku;
  final int currentStock;
  final VoidCallback? onActionTaken;

  const AlertCard({
    super.key,
    required this.alert,
    required this.productName,
    required this.productSku,
    required this.currentStock,
    this.onActionTaken,
  });

  @override
  State<AlertCard> createState() => _AlertCardState();
}

class _AlertCardState extends State<AlertCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final config = _getAlertConfig(widget.alert.type, widget.alert.level);
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: config.color.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: config.color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header (siempre visible)
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: EdgeInsets.all(isMobile ? 12 : 16),
              child: Row(
                children: [
                  // Icono de nivel
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: config.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      config.icon,
                      color: config.color,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Información principal
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                widget.productName,
                                style: TextStyle(
                                  fontSize: isMobile ? 14 : 15,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? Colors.white
                                      : Colors.grey.shade900,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: config.color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                config.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: config.color,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'SKU: ${widget.productSku} • Stock: ${widget.currentStock}',
                          style: TextStyle(
                            fontSize: 13,
                            color:
                                isDark ? Colors.white60 : Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 14,
                              color: isDark
                                  ? Colors.white38
                                  : Colors.grey.shade500,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatDate(widget.alert.date),
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? Colors.white38
                                    : Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Ícono de expandir
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: isDark ? Colors.white38 : Colors.grey.shade400,
                  ),
                ],
              ),
            ),
          ),

          // Contenido expandible
          if (_isExpanded)
            Container(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 12 : 16,
                0,
                isMobile ? 12 : 16,
                isMobile ? 12 : 16,
              ),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: isDark ? Colors.white10 : Colors.grey.shade200,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),

                  // Mensaje de alerta
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: config.color,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.alert.message,
                          style: TextStyle(
                            fontSize: 13,
                            color:
                                isDark ? Colors.white70 : Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Sugerencia de acción
                  if (widget.alert.actionSuggestion != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF3B82F6).withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline_rounded,
                            size: 18,
                            color: const Color(0xFF3B82F6),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.alert.actionSuggestion!,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark
                                    ? Colors.white70
                                    : Colors.grey.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Botones de acción
                  const SizedBox(height: 16),
                  _buildActionButtons(context, config),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, _AlertConfig config) {
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    List<Widget> buttons = [];

    switch (widget.alert.type) {
      case AlertType.outOfStock:
      case AlertType.lowStock:
        buttons = [
          _ActionButton(
            label: 'Registrar Entrada',
            icon: Icons.add_circle_outline_rounded,
            color: const Color(0xFF10B981),
            onPressed: () => _handleRegisterEntry(context),
          ),
          const SizedBox(width: 8),
          _ActionButton(
            label: 'Transferir',
            icon: Icons.sync_alt_rounded,
            color: const Color(0xFF3B82F6),
            onPressed: () => _handleTransfer(context),
          ),
        ];
        break;

      case AlertType.expiringSoon:
        buttons = [
          _ActionButton(
            label: 'Ver Detalles',
            icon: Icons.calendar_today_rounded,
            color: const Color(0xFFF59E0B),
            onPressed: () => _handleViewDetails(context),
          ),
          const SizedBox(width: 8),
          _ActionButton(
            label: 'Registrar Salida',
            icon: Icons.remove_circle_outline_rounded,
            color: const Color(0xFFEF4444),
            onPressed: () => _handleRegisterExit(context),
          ),
        ];
        break;

      case AlertType.discrepancy:
        buttons = [
          _ActionButton(
            label: 'Ajustar Stock',
            icon: Icons.edit_rounded,
            color: const Color(0xFF8B5CF6),
            onPressed: () => _handleAdjustStock(context),
          ),
          const SizedBox(width: 8),
          _ActionButton(
            label: 'Ver Historial',
            icon: Icons.history_rounded,
            color: const Color(0xFF3B82F6),
            onPressed: () => _handleViewHistory(context),
          ),
        ];
        break;

      case AlertType.noMovement:
        buttons = [
          _ActionButton(
            label: 'Ver Producto',
            icon: Icons.visibility_outlined,
            color: const Color(0xFF3B82F6),
            onPressed: () => _handleViewProduct(context),
          ),
          const SizedBox(width: 8),
          _ActionButton(
            label: 'Registrar Salida',
            icon: Icons.remove_circle_outline_rounded,
            color: const Color(0xFFEF4444),
            onPressed: () => _handleRegisterExit(context),
          ),
        ];
        break;
    }

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons.map((btn) {
          if (btn is SizedBox) return const SizedBox(height: 8);
          return btn;
        }).toList(),
      );
    }

    return Row(children: buttons);
  }

  void _handleRegisterEntry(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Registrar entrada para ${widget.productName}'),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
      ),
    );
    widget.onActionTaken?.call();
  }

  void _handleTransfer(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Transferir ${widget.productName}'),
        backgroundColor: const Color(0xFF3B82F6),
        behavior: SnackBarBehavior.floating,
      ),
    );
    widget.onActionTaken?.call();
  }

  void _handleViewDetails(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Ver detalles de ${widget.productName}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleRegisterExit(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Registrar salida para ${widget.productName}'),
        backgroundColor: const Color(0xFFEF4444),
        behavior: SnackBarBehavior.floating,
      ),
    );
    widget.onActionTaken?.call();
  }

  void _handleAdjustStock(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Ajustar stock de ${widget.productName}'),
        backgroundColor: const Color(0xFF8B5CF6),
        behavior: SnackBarBehavior.floating,
      ),
    );
    widget.onActionTaken?.call();
  }

  void _handleViewHistory(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Ver historial de ${widget.productName}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleViewProduct(BuildContext context) {
    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Ver producto ${widget.productName}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) {
      return 'Hace ${diff.inMinutes} min';
    } else if (diff.inHours < 24) {
      return 'Hace ${diff.inHours}h';
    } else if (diff.inDays < 7) {
      return 'Hace ${diff.inDays}d';
    } else {
      return DateFormat('dd MMM yyyy', 'es').format(date);
    }
  }

  _AlertConfig _getAlertConfig(AlertType type, AlertLevel level) {
    Color color;
    IconData icon;
    String label;

    switch (level) {
      case AlertLevel.critical:
        color = const Color(0xFFEF4444); // Rojo
        break;
      case AlertLevel.warning:
        color = const Color(0xFFF59E0B); // Naranja
        break;
      case AlertLevel.info:
        color = const Color(0xFF3B82F6); // Azul
        break;
    }

    switch (type) {
      case AlertType.outOfStock:
        icon = Icons.remove_shopping_cart_rounded;
        label = 'Sin Stock';
        break;
      case AlertType.lowStock:
        icon = Icons.warning_rounded;
        label = 'Stock Bajo';
        break;
      case AlertType.expiringSoon:
        icon = Icons.event_busy_rounded;
        label = 'Por Vencer';
        break;
      case AlertType.discrepancy:
        icon = Icons.error_outline_rounded;
        label = 'Discrepancia';
        break;
      case AlertType.noMovement:
        icon = Icons.pause_circle_outline_rounded;
        label = 'Sin Movimiento';
        break;
    }

    return _AlertConfig(color: color, icon: icon, label: label);
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(
          label,
          style: TextStyle(fontSize: isMobile ? 12 : 13),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withOpacity(0.5)),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 12,
            vertical: isMobile ? 10 : 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}

class _AlertConfig {
  final Color color;
  final IconData icon;
  final String label;

  _AlertConfig({
    required this.color,
    required this.icon,
    required this.label,
  });
}
