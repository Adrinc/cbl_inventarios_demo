import 'package:flutter/material.dart';
import 'package:inventarios_demo/helpers/constants.dart';
import 'package:inventarios_demo/widgets/header/app_header.dart';
import 'package:inventarios_demo/widgets/sidebar/app_sidebar.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final bool showHeader;

  const MainLayout({
    super.key,
    required this.child,
    this.showHeader = true,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < mobileSize;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor:
          isDark ? const Color(0xFF111827) : const Color(0xFFF9FAFB),
      // Drawer para mobile
      drawer: isMobile ? const Drawer(child: AppSidebar()) : null,
      body: Row(
        children: [
          // Sidebar fijo en desktop
          if (!isMobile) const AppSidebar(),

          // Contenido principal
          Expanded(
            child: Column(
              children: [
                // Header
                if (widget.showHeader)
                  Row(
                    children: [
                      // Menu button para mobile
                      if (isMobile)
                        Container(
                          height: 64,
                          padding: const EdgeInsets.only(left: 16),
                          decoration: BoxDecoration(
                            color:
                                isDark ? const Color(0xFF1F2937) : Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                color: isDark
                                    ? Colors.white10
                                    : Colors.grey.shade200,
                                width: 1,
                              ),
                            ),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.menu_rounded,
                              color:
                                  isDark ? Colors.white : Colors.grey.shade800,
                            ),
                            onPressed: () {
                              _scaffoldKey.currentState?.openDrawer();
                            },
                          ),
                        ),
                      // Header
                      const Expanded(child: AppHeader()),
                    ],
                  ),

                // Content area
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isMobile ? 16 : 24),
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
