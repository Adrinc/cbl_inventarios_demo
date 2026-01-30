# Copilot Instructions for CBLuna Inventarios Demo

## Project Overview
**CBLuna Inventarios Demo** is a cross-platform Flutter demo application (Web, Windows, iOS, Android, macOS, Linux) showcasing an inventory management system (warehouse/stock control) with PlutoGrid for data tables and fl_chart for visualizations. Built with Provider state management, responsive design, and interactive components. **This is a pure demo application with hardcoded data - NO backend connections, NO authentication, NO real database.**

**Purpose**: Demonstrate CBLuna's inventory management system capabilities with dashboard analytics, real-time stock control, movement tracking, low stock alerts, and detailed reports. Accessed from the main portal at https://cbluna.com/

## Architecture Patterns

### State Management
- **Provider Pattern**: Uses `provider: ^6.1.1` for dependency injection and state management
- **Key Providers** (in `lib/providers/`):
  - `InventoryProvider()`: Manages product list, stock levels, and CRUD operations
  - `MovementProvider()`: Handles inventory movements (in/out/transfers/adjustments)
  - `ThemeProvider()`: Manages app theme (light/dark mode)
  - Demo-specific providers for UI state only
- **Setup**: Providers are registered in `main()` via `MultiProvider` before app initialization
- Reference: [lib/main.dart](lib/main.dart)

### Routing
- **Router**: `go_router: ^14.8.1` for declarative navigation
- **Key Config**: Single router file at [lib/router/router.dart](lib/router/router.dart)
- **URL Strategy**: Uses `url_strategy: ^0.2.0` to remove `#` from web URLs (configured in `main()`)
- **No Authentication**: Direct access to inventory system - no login required
- **Routes**: 
  - `/` → Dashboard (first screen with KPIs and charts)
  - `/inventory` → Products list with PlutoGrid
  - `/movements` → Movements history and registration
  - `/reports` → Analytics and reports
  - `/alerts` → Low stock and alerts
  - External redirect to `https://cbluna.com/`
- **Global Layout**: Sidebar navigation + optional header wrapping all pages

### Theme System
- **Inventory Theme**: Professional blue/dark navy color palette for warehouse management (#1E3A8A primary)
- **Status Colors**:
  - Green (#10B981): Healthy stock levels
  - Orange (#F59E0B): Low stock warning
  - Red (#EF4444): Out of stock / critical
  - Blue (#3B82F6): Information / neutral status
- **Light/Dark Modes**: Full support for both modes with appropriate color adjustments
- **Storage**: Theme preference saved via `SharedPreferences` under key `__theme_mode__`
- Font: Uses `google_fonts: ^6.2.1` with Poppins as primary font

### Data Layer (Mock/Hardcoded)
- **Mock Data**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart)
  - Products: Name, SKU, category, price, stock quantity, warehouse location (50-100 products)
  - Movements: Date, type (in/out/transfer/adjustment), product, quantity, user, reference (100-200 records)
  - Warehouses: Name, location, capacity (3-5 warehouses)
  - Categories: Electronics, Food, Textiles, Hardware, Office, etc. (8-12 categories)
  - Alerts: Low stock warnings, expiry dates, discrepancies (10-20 alerts)
- **Dynamic Feel**: Changes made during session stay in memory, can be "saved" (fake) or reverted
- **No Real Persistence**: All changes reset on app restart
- **No Backend**: Zero API calls, zero database queries
- **Models**: Simplified models in [lib/models/](lib/models/) for demo data structure

## Project Structure

```
lib/
├── main.dart              # App entry, MultiProvider setup
├── data/                  # Mock/hardcoded data
│   ├── mock_data.dart     # All demo data (products, movements, warehouses)
│   ├── products_data.dart # Product catalog with stock levels
│   ├── movements_data.dart # Inventory movements history
│   └── warehouses_data.dart # Warehouse/location data
├── functions/             # Pure utility functions (formatting, validation)
├── helpers/               # Shared utilities and constants
│   ├── constants.dart     # Demo constants (breakpoints, stock levels)
│   ├── globals.dart       # Global state (prefs, navigation keys)
│   └── color_extension.dart, scroll_behavior.dart
├── internationalization/  # i18n with intl package (multi-language support)
├── models/                # Simplified Dart models
│   ├── product.dart       # Product model (SKU, name, category, stock, etc.)
│   ├── movement.dart      # Inventory movement model
│   ├── warehouse.dart     # Warehouse/location model
│   ├── category.dart      # Product category model
│   └── alert.dart         # Stock alert model
├── pages/                 # Full-page widgets
│   ├── main_layout/       # Main container with sidebar + optional header
│   ├── dashboard/         # Dashboard with KPIs and fl_chart graphs (FIRST SCREEN)
│   ├── inventory/         # Products list/CRUD (PlutoGrid)
│   ├── movements/         # Movements history/register (PlutoGrid)
│   ├── reports/           # Reports and analytics
│   ├── alerts/            # Low stock and alerts view
│   └── page_not_found/    # 404 fallback
├── providers/             # ChangeNotifier providers for UI state
│   ├── inventory_provider.dart  # Product & stock management
│   ├── movement_provider.dart   # Movement operations
│   └── theme_provider.dart      # Theme management
├── router/                # GoRouter configuration
├── theme/                 # Theme definitions
│   ├── theme.dart         # Base theme system
│   └── app_colors.dart    # Color palette for inventory system
└── widgets/               # Reusable UI components
    ├── sidebar/           # Global sidebar navigation widget
    ├── header/            # Optional global header widget
    ├── kpi_card.dart      # KPI display cards for dashboard
    ├── chart_widgets/     # fl_chart custom chart components
    ├── product_form/      # Add/edit product form
    ├── movement_form/     # Register movement form
    ├── stock_badge.dart   # Visual stock level indicator
    ├── pluto_grid_wrapper/  # PlutoGrid custom configurations
    └── ...
```

## Critical Dependencies & Integration Points

### UI Libraries
- **fl_chart**: Chart rendering for dashboard graphs (stock trends, movement analysis, category distribution)
- **pluto_grid**: Primary component for data tables (inventory, movements, reports)
- **google_fonts**: Typography via Poppins font
- **provider**: State management
- **go_router**: Navigation and routing
- **shared_preferences**: Theme mode persistence only
- **intl**: Date/time formatting and number formatting

### Demo-Specific
- **No external services**: All third-party services removed
- **No authentication**: Direct access to inventory system
- **No real database**: All CRUD operations manipulate in-memory data only
- **Fake persistence**: "Save" operations show success messages but data resets on restart
- **Responsive**: Mobile breakpoint at 768px
- **Global layout**: Sidebar + optional header wrapping all pages
- **External redirect**: Exit button redirects to https://cbluna.com/

## Important Conventions

### Naming & Organization
- **Files**: `snake_case.dart` for files, camelCase for classes/variables
- **Imports**: Group as (1) dart:, (2) package:flutter, (3) package:third_party, (4) relative imports
- **Constants**: All caps with underscores (e.g., `kThemeModeKey`, `organizationId`)

### State Updates
- **Never mutate**: Always create new instances or use `notifyListeners()` in ChangeNotifiers
- **Build context usage**: Pass context when needed for theme/localization, avoid storing globally
- **Disposal**: Remember to dispose listeners/controllers in `dispose()` methods

### Error Handling
- **No network errors**: No API calls to fail
- **UI feedback**: Use `snackbarKey` (GlobalKey in globals.dart) for user messages
- **Validation**: Client-side only (SKU format, required fields, stock quantities, negative values)

## Build & Deployment

### Commands
```bash
# Clean & prepare
flutter clean && flutter pub get

# Windows debug/release
flutter run -d windows
flutter build windows --release

# Web deployment
flutter build web --release
# Output: build/web/ (serve with static hosting)

# Mobile builds
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

### Important Notes
- **Windows symlink issue**: If you get `ephemeral\.plugin_symlinks` errors, run `flutter clean`
- **Web**: Check `build/web/index.html` for configuration after build
- **Intl override**: Project requires `intl: ^0.19.0` due to pluto_grid compatibility

## Common Workflows

### Adding a New Page
1. Create widget in `lib/pages/my_page.dart` extending `StatelessWidget` or `StatefulWidget`
2. Add route to [lib/router/router.dart](lib/router/router.dart) with GoRoute configuration
3. If needs state: Create provider in `lib/providers/` extending `ChangeNotifier`
4. Register provider in `main()` `MultiProvider` list if global, or wrap page with `ChangeNotifierProvider` if local

### Adding Mock Data
1. Define model in `lib/models/` with simple Dart classes
2. Add data to [lib/data/mock_data.dart](lib/data/mock_data.dart) as static lists
3. Import and use directly in widgets or providers
4. Remember: Changes are in-memory only, no persistence

### Styling Pages
- Use `AppTheme.of(context)` to get current theme colors/styles
- Reference [lib/theme/theme.dart](lib/theme/theme.dart) for available color properties
- Responsive breakpoint: `mobileSize = 768` pixels (check in [lib/helpers/constants.dart](lib/helpers/constants.dart))

## What You MUST Know Before Coding

1. **No backend**: This is a pure demo - no APIs, no database, no real persistence
2. **Mock data only**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart) - changes live in memory
3. **No authentication**: Direct access to inventory system - no login page
4. **Global layout**: Sidebar (always visible) + optional header wrapping all pages
5. **Dashboard first**: `/` route shows dashboard with KPIs and fl_chart graphs as FIRST SCREEN
6. **PlutoGrid**: Used for inventory list, movements table, reports tables
7. **fl_chart**: Used for dashboard visualizations (stock trends, category distribution, movement analysis)
8. **Fake CRUD**: Add/Edit/Delete operations work in memory, "save" shows success but resets on restart
9. **Stock alerts**: Visual indicators for low stock (orange) and out of stock (red)

## Inventory System Features

### Dashboard (First Screen - Route: `/`)
- **KPI Cards**: Total products, total inventory value, low stock alerts count, today's movements
- **Charts (fl_chart)**:
  - Line chart: Stock value trend over time (last 6 months)
  - Bar chart: Products by category
  - Pie chart: Warehouse distribution
  - Area chart: Entries vs exits over time
- **Quick stats**: Top moving products, recent alerts, pending actions
- **Purpose**: Give instant overview of inventory health

### Inventory Management (Route: `/inventory`)
- **PlutoGrid table** with: SKU, Name, Category, Price, Stock, Warehouse, Actions
- **CRUD operations**: Add, Edit, Delete products (fake persistence)
- **Filters**: By category, warehouse, stock level
- **Search**: Real-time search by SKU or name
- **Visual indicators**: Stock badges (green/orange/red)

### Movements (Route: `/movements`)
- **PlutoGrid table** with: Date, Type, Product, Quantity, Warehouse, User, Reference
- **Register new movement**: Form with type selection (Entry/Exit/Transfer/Adjustment)
- **Movement types**:
  - **Entry**: Purchase orders, supplier deliveries
  - **Exit**: Sales, customer orders
  - **Transfer**: Between warehouses/locations
  - **Adjustment**: Stock corrections, inventory counts
  - **Return**: Customer/supplier returns
  - **Shrinkage**: Damaged, expired, or lost items
- **Filters**: By date range, type, product, warehouse

### Reports (Route: `/reports`)
- Movement history with PlutoGrid
- Stock levels report
- ABC analysis (most valuable products)
- Low stock report
- Exportable data (fake export to Excel)

### Alerts (Route: `/alerts`)
- Low stock warnings list
- Out of stock products
- Expiry date alerts (if applicable)
- Discrepancies and adjustments needed

## Quick Links
- **Demo Purpose**: Showcase CBLuna's inventory management system capabilities
- **Design System**: Professional warehouse management theme (navy blue/green)
- **Target Audience**: Potential clients evaluating inventory/warehouse management solutions
- **Main Site**: https://cbluna.com/ (exit button destination)

---

## Development Roadmap (40 Steps)

### Phase 1: Foundations (Steps 1-4)
- Clean legacy code, verify dependencies
- Create all data models (Product, Movement, Warehouse, Category, Alert)
- Generate comprehensive mock data (50-100 products, 100-200 movements)
- Configure theme with inventory color palette

### Phase 2: State Management (Step 5)
- InventoryProvider: CRUD operations, filters, search
- MovementProvider: Register movements, auto-update stock
- AlertsProvider: Auto-generate alerts based on stock levels

### Phase 3: Global Layout (Steps 6-9)
- AppSidebar with navigation, notifications badge
- Optional AppHeader with breadcrumb
- MainLayout wrapper for all pages
- Complete routing configuration

### Phase 4: Dashboard (Steps 10-14)
- 4 KPI cards with trends
- 4 fl_chart graphs (Line, Pie, Bar, Area)
- 3 info widgets (top products, recent alerts, pending actions)

### Phase 5: Inventory Page (Steps 15-18)
- PlutoGrid with product list
- Stock badge widget (green/orange/red)
- Product form dialog (add/edit)
- Search, filters, fake export

### Phase 6: Movements Page (Steps 19-21)
- PlutoGrid with movement history
- Movement registration form
- Auto stock updates on movement registration

### Phase 7: Reports Page (Steps 22-27)
- 5 tabs: Movements, Stock, ABC Analysis, Low Stock, No Movement
- Multiple PlutoGrids with different data views
- Pareto chart for ABC analysis
- Fake export buttons

### Phase 8: Alerts Page (Steps 28-30)
- Expandable sections by alert type
- Alert cards with contextual actions
- Alert configuration dialog

### Phase 9: Polish (Steps 31-37)
- Full responsive design (mobile < 768px)
- Animations and transitions
- Snackbars and user feedback
- i18n (Spanish), testing, optimization

### Phase 10: Build & Deploy (Steps 38-40)
- Web build, Windows build
- Demo preparation and documentation
