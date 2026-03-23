import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'controllers/rider_controller.dart';
import 'controllers/order_controller.dart';
import 'controllers/payment_controller.dart';
import 'controllers/admin_controller.dart';
import 'dashboard/dashboard_screen.dart';
import 'riders/rider_list_screen.dart';
import 'orders/order_list_screen.dart';
import 'customers/customer_list_screen.dart';
import 'documents/document_verification_screen.dart';
import 'payments/payouts_screen.dart';
import 'reports/analytics_dashboard.dart';
import 'settings/app_settings.dart';
import 'notifications/push_notification_screen.dart';
import 'auth/admin_login.dart';
import 'auth/forgot_password_screen.dart';
import 'products/product_management_screen.dart';
import 'services/fcm_service.dart';
import 'categories/categories_screen.dart';
import 'food_items/food_items_screen.dart';
import 'support/support_tickets_screen.dart';
import 'firebase_options.dart';
import 'admin/banners_screen.dart';
import 'admin/payments_screen.dart';
import 'admin/sellers_screen.dart';
import 'admin/users_screen.dart';
import 'services/admin_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await FCMService.initialize();
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  // Initialize AdminApi and load existing token
  await AdminApi.instance.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RiderController()),
        ChangeNotifierProvider(create: (_) => OrderController()),
        ChangeNotifierProvider(create: (_) => PaymentController()),
        ChangeNotifierProvider(create: (_) => AdminController()),
      ],
      child: const AdminPanelApp(),
    ),
  );
}

class AdminPanelApp extends StatelessWidget {
  const AdminPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if user is already logged in to determine start page
    final bool isLoggedIn = AdminApi.instance.isLoggedIn;

    return MaterialApp(
      title: 'Admin Panel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      initialRoute: isLoggedIn ? '/dashboard' : '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(builder: (context) => const AdminLoginScreen());
          case '/forgot-password':
            return MaterialPageRoute(builder: (context) => const ForgotPasswordScreen());
          case '/dashboard':
            return MaterialPageRoute(builder: (context) => const DashboardScreen());
          case '/riders':
            return MaterialPageRoute(builder: (context) => const RiderListScreen());
          case '/orders':
            return MaterialPageRoute(builder: (context) => const OrderListScreen());
          case '/customers':
            return MaterialPageRoute(builder: (context) => const CustomerListScreen());
          case '/documents':
            return MaterialPageRoute(builder: (context) => const DocumentVerificationScreen());
          case '/payments':
            return MaterialPageRoute(builder: (context) => const PayoutsScreen());
          case '/admin/payments':
            return MaterialPageRoute(builder: (context) => const PaymentsScreen());
          case '/admin/banners':
            return MaterialPageRoute(builder: (context) => const BannersScreen());
          case '/admin/sellers':
            return MaterialPageRoute(builder: (context) => const SellersScreen());
          case '/admin/users':
            return MaterialPageRoute(builder: (context) => const UsersScreen());
          case '/reports':
            return MaterialPageRoute(builder: (context) => const AnalyticsDashboard());
          case '/settings':
            return MaterialPageRoute(builder: (context) => const AppSettingsScreen());
          case '/notifications':
            return MaterialPageRoute(builder: (context) => const PushNotificationScreen());
          case '/products':
            return MaterialPageRoute(builder: (context) => const ProductManagementScreen());
          case '/categories':
            return MaterialPageRoute(builder: (context) => const CategoriesScreen());
          case '/food-items':
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (context) => FoodItemsScreen(
                categoryId: args?['categoryId'] ?? 'CAT001',
                categoryName: args?['categoryName'] ?? 'Food',
              ),
            );
          case '/support-tickets':
            return MaterialPageRoute(builder: (context) => const SupportTicketsScreen());
          default:
            return MaterialPageRoute(builder: (context) => const AdminLoginScreen());
        }
      },
    );
  }
}
