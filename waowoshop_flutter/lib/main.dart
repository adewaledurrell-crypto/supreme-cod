import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waowoshop/data/db_helper.dart';
import 'package:waowoshop/viewmodels/auth_viewmodel.dart';
import 'package:waowoshop/viewmodels/product_viewmodel.dart';
import 'package:waowoshop/viewmodels/cart_viewmodel.dart';
import 'package:waowoshop/viewmodels/order_viewmodel.dart';
import 'package:waowoshop/ui/screens/splash_screen.dart';
import 'package:waowoshop/ui/screens/home_screen.dart';
import 'package:waowoshop/ui/screens/login_screen.dart';
import 'package:waowoshop/ui/screens/register_screen.dart';
import 'package:waowoshop/ui/screens/catalog_screen.dart';
import 'package:waowoshop/ui/screens/product_detail_screen.dart';
import 'package:waowoshop/ui/screens/cart_screen.dart';
import 'package:waowoshop/ui/screens/checkout_screen.dart';
import 'package:waowoshop/ui/screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBHelper.instance.initDB();
  runApp(WaowoShopApp());
}

class WaowoShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ProductViewModel()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => OrderViewModel()),
      ],
        child: MaterialApp(
          title: 'WaowoShop',
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.white,
          ),
          initialRoute: '/',
          routes: {
            '/': (_) => SplashScreen(),
            '/home': (_) => HomeScreen(),
            '/login': (_) => LoginScreen(),
            '/register': (_) => RegisterScreen(),
            '/catalog': (_) => CatalogScreen(),
            '/cart': (_) => CartScreen(),
            '/checkout': (_) => CheckoutScreen(),
            '/profile': (_) => ProfileScreen(),
          },
          onGenerateRoute: (settings) {
            if (settings.name == '/product') {
              final id = settings.arguments as int?;
              if (id != null) {
                return MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: id));
              }
            }
            return null;
          },
        ),
    );
  }
}
