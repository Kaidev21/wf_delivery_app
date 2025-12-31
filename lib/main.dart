import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/order_provider.dart';
import 'screens/vendor/vendor_pending_orders_screen.dart';
import 'screens/vendor/vendor_accepted_orders_screen.dart';
import 'screens/client/client_in_transit_screen.dart';
import 'screens/client/client_delivered_orders_screen.dart';
import 'utils/app_colors.dart';
import 'utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => OrderProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Livraison App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _isVendorMode = true;
  late AnimationController _modeAnimationController;
  late Animation<double> _modeAnimation;

  @override
  void initState() {
    super.initState();
    _modeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _modeAnimation = CurvedAnimation(
      parent: _modeAnimationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _modeAnimationController.dispose();
    super.dispose();
  }

  final List<Widget> _vendorScreens = [
    const VendorPendingOrdersScreen(),
    const VendorAcceptedOrdersScreen(),
  ];

  final List<Widget> _clientScreens = [
    const ClientInTransitOrdersScreen(),
    const ClientDeliveredOrdersScreen(),
  ];

  void _toggleMode() {
    setState(() {
      _isVendorMode = !_isVendorMode;
      _selectedIndex = 0;
    });
    _modeAnimationController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final screens = _isVendorMode ? _vendorScreens : _clientScreens;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: _isVendorMode 
                    ? AppColors.primaryGradient 
                    : AppColors.accentGradient,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: (_isVendorMode ? AppColors.primary : AppColors.tertiary)
                        .withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                _isVendorMode ? Icons.store_rounded : Icons.person_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _isVendorMode ? 'Mode Vendeur' : 'Mode Client',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _isVendorMode ? 'Gestion des commandes' : 'Mes livraisons',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              decoration: BoxDecoration(
                gradient: _isVendorMode
                    ? AppColors.accentGradient
                    : AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: (_isVendorMode ? AppColors.tertiary : AppColors.primary)
                        .withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _toggleMode,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isVendorMode 
                              ? Icons.person_rounded 
                              : Icons.store_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isVendorMode ? 'Client' : 'Vendeur',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _modeAnimation,
        child: IndexedStack(
          index: _selectedIndex,
          children: screens,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _isVendorMode
                  ? [
                      _buildNavItem(
                        icon: Icons.inbox_rounded,
                        label: 'Nouvelles',
                        index: 0,
                        gradient: AppColors.secondaryGradient,
                      ),
                      _buildNavItem(
                        icon: Icons.check_circle_rounded,
                        label: 'Acceptées',
                        index: 1,
                        gradient: AppColors.accentGradient,
                      ),
                    ]
                  : [
                      _buildNavItem(
                        icon: Icons.local_shipping_rounded,
                        label: 'En transit',
                        index: 0,
                        gradient: LinearGradient(
                          colors: [AppColors.inTransit, AppColors.inTransit.withOpacity(0.7)],
                        ),
                      ),
                      _buildNavItem(
                        icon: Icons.done_all_rounded,
                        label: 'Livrées',
                        index: 1,
                        gradient: LinearGradient(
                          colors: [AppColors.delivered, AppColors.successLight],
                        ),
                      ),
                    ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required Gradient gradient,
  }) {
    final isSelected = _selectedIndex == index;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: isSelected ? gradient : null,
            color: isSelected ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.textSecondary,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

