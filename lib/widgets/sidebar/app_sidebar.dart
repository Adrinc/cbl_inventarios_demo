import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/theme/theme.dart';
import 'package:url_launcher/url_launcher.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;
    final isMobile = MediaQuery.of(context).size.width < mobileSize;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: isMobile ? MediaQuery.of(context).size.width * 0.75 : 280,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        border: Border(
          right: BorderSide(
            color: isDark ? Colors.white10 : Colors.grey.shade300,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header con logo y título
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark ? Colors.white10 : Colors.grey.shade200,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A8A).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.inventory_2_rounded,
                        color: Color(0xFF1E3A8A),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'INVENTARIOS',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                              letterSpacing: 1.2,
                            ),
                          ),
                          Text(
                            companyName,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? Colors.white60
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Navigation Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _SidebarItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  isSelected: currentRoute == '/',
                  onTap: () {
                    context.go('/');
                    if (isMobile) Navigator.of(context).pop();
                  },
                ),
                _SidebarItem(
                  icon: Icons.inventory_rounded,
                  label: 'Inventario',
                  isSelected: currentRoute == '/inventory',
                  onTap: () {
                    context.go('/inventory');
                    if (isMobile) Navigator.of(context).pop();
                  },
                ),
                _SidebarItem(
                  icon: Icons.swap_horiz_rounded,
                  label: 'Movimientos',
                  isSelected: currentRoute == '/movements',
                  badge: '23',
                  badgeColor: const Color(0xFF3B82F6),
                  onTap: () {
                    context.go('/movements');
                    if (isMobile) Navigator.of(context).pop();
                  },
                ),
                _SidebarItem(
                  icon: Icons.assessment_rounded,
                  label: 'Reportes',
                  isSelected: currentRoute == '/reports',
                  onTap: () {
                    context.go('/reports');
                    if (isMobile) Navigator.of(context).pop();
                  },
                ),
                _SidebarItem(
                  icon: Icons.warning_rounded,
                  label: 'Alertas',
                  isSelected: currentRoute == '/alerts',
                  badge: '23',
                  badgeColor: const Color(0xFFEF4444),
                  onTap: () {
                    context.go('/alerts');
                    if (isMobile) Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),

          // Bottom Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: isDark ? Colors.white10 : Colors.grey.shade200,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Theme Toggle
                _SidebarItem(
                  icon: isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  label: isDark ? 'Modo Claro' : 'Modo Oscuro',
                  isSelected: false,
                  onTap: () {
                    setDarkModeSetting(
                      context,
                      isDark ? ThemeMode.light : ThemeMode.dark,
                    );
                  },
                ),
                const SizedBox(height: 8),
                // Portal Link
                _SidebarItem(
                  icon: Icons.home_rounded,
                  label: 'Portal CBLuna',
                  isSelected: false,
                  onTap: () async {
                    final uri = Uri.parse(portalUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                ),
                const SizedBox(height: 8),
                // Exit button
                _SidebarItem(
                  icon: Icons.exit_to_app_rounded,
                  label: 'Salir',
                  isSelected: false,
                  isDestructive: true,
                  onTap: () async {
                    final uri = Uri.parse(portalUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final String? badge;
  final Color? badgeColor;
  final VoidCallback onTap;
  final bool isDestructive;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    this.badge,
    this.badgeColor,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = widget.isDestructive
        ? const Color(0xFFEF4444)
        : const Color(0xFF1E3A8A);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: widget.isSelected
                    ? primaryColor.withOpacity(0.1)
                    : _isHovered
                        ? (isDark ? Colors.white10 : Colors.grey.shade100)
                        : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: widget.isSelected
                      ? primaryColor.withOpacity(0.3)
                      : Colors.transparent,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    size: 22,
                    color: widget.isSelected
                        ? primaryColor
                        : widget.isDestructive
                            ? const Color(0xFFEF4444)
                            : (isDark ? Colors.white70 : Colors.grey.shade700),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: widget.isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: widget.isSelected
                            ? primaryColor
                            : widget.isDestructive
                                ? const Color(0xFFEF4444)
                                : (isDark
                                    ? Colors.white
                                    : Colors.grey.shade800),
                      ),
                    ),
                  ),
                  if (widget.badge != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: widget.badgeColor ?? primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        widget.badge!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
