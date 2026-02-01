import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:inventarios_demo/helpers/constants.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white10 : Colors.grey.shade200,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Breadcrumb - Solo ícono en móvil
          if (!isMobile)
            Expanded(
              child: _Breadcrumb(currentRoute: currentRoute),
            )
          else
            _CompactBreadcrumb(currentRoute: currentRoute),

          if (isMobile) const Spacer(),

          // Date and Time - Solo en desktop
          if (!isMobile) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 16,
                    color: isDark ? Colors.white70 : Colors.grey.shade600,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('dd/MM/yyyy HH:mm', 'es_ES')
                        .format(DateTime.now()),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
          ],

          // Notifications
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 8),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.notifications_rounded,
                    size: isMobile ? 22 : 24,
                    color: isDark ? Colors.white70 : Colors.grey.shade700,
                  ),
                  onPressed: () {
                    // Navigate to alerts
                    context.go('/alerts');
                  },
                  tooltip: 'Notificaciones',
                ),
                Positioned(
                  right: -8,
                  top: 0,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDark ? const Color(0xFF1F2937) : Colors.white,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    child: const Center(
                      child: Text(
                        '23',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: isMobile ? 4 : 8),

          // User Info - Compacto en móvil
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 8 : 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: isMobile ? 14 : 16,
                  backgroundColor: const Color(0xFF1E3A8A),
                  child: Text(
                    'AD',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 11 : 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (!isMobile) ...[
                  const SizedBox(width: 8),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin Demo',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : Colors.grey.shade800,
                        ),
                      ),
                      Text(
                        'Administrador',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? Colors.white60 : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactBreadcrumb extends StatelessWidget {
  final String currentRoute;

  const _CompactBreadcrumb({required this.currentRoute});

  IconData _getPageIcon(String route) {
    switch (route) {
      case '/':
        return Icons.dashboard_rounded;
      case '/inventory':
        return Icons.inventory_rounded;
      case '/movements':
        return Icons.swap_horiz_rounded;
      case '/reports':
        return Icons.assessment_rounded;
      case '/alerts':
        return Icons.warning_rounded;
      default:
        return Icons.pages_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          _getPageIcon(currentRoute),
          size: 22,
          color: const Color(0xFF1E3A8A),
        ),
      ],
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  final String currentRoute;

  const _Breadcrumb({required this.currentRoute});

  String _getPageTitle(String route) {
    switch (route) {
      case '/':
        return 'Dashboard';
      case '/inventory':
        return 'Inventario';
      case '/movements':
        return 'Movimientos';
      case '/reports':
        return 'Reportes';
      case '/alerts':
        return 'Alertas';
      default:
        return 'Página';
    }
  }

  IconData _getPageIcon(String route) {
    switch (route) {
      case '/':
        return Icons.dashboard_rounded;
      case '/inventory':
        return Icons.inventory_rounded;
      case '/movements':
        return Icons.swap_horiz_rounded;
      case '/reports':
        return Icons.assessment_rounded;
      case '/alerts':
        return Icons.warning_rounded;
      default:
        return Icons.pages_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pageTitle = _getPageTitle(currentRoute);
    final pageIcon = _getPageIcon(currentRoute);

    return Row(
      children: [
        Icon(
          pageIcon,
          size: 24,
          color: const Color(0xFF1E3A8A),
        ),
        const SizedBox(width: 12),
        Text(
          pageTitle,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.grey.shade900,
          ),
        ),
        const SizedBox(width: 8),
        if (currentRoute != '/') ...[
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: isDark ? Colors.white38 : Colors.grey.shade400,
          ),
          const SizedBox(width: 8),
          Text(
            companyFullName,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white60 : Colors.grey.shade600,
            ),
          ),
        ],
      ],
    );
  }
}
