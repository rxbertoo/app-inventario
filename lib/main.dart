import 'package:app_economia/components/string_utils.dart';
import 'package:app_economia/models/enums/short_name.dart';
import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/providers/inventory_provider.dart';
import 'package:app_economia/providers/login_provider.dart';
import 'package:app_economia/providers/user_provider.dart';
import 'package:app_economia/screens/home/home_screen.dart';
import 'package:app_economia/screens/home/item/item_inventory_capture_qr_screen.dart';
import 'package:app_economia/screens/home/item/item_inventory_qr_screen.dart';
import 'package:app_economia/screens/home/item/item_inventory_screen.dart';
import 'package:app_economia/screens/login/login_screen.dart';
import 'package:app_economia/screens/search_worker/search_worker_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Color(0xFF410123),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => InventoryProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),
      ],
      child: ScreenUtilInit(
        //  designSize: const Size(165, 311),

        designSize: const Size(165, 311),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Inventario de bienes',
          routes: {
            '/login': (context) => const LoginScreen(),
            '/home': (context) => const HomeScreen(),
            '/search_worker': (context) => const SearchWorkerScreen(),
            '/item_inventory_capture_qr_screen': (context) =>
                const ItemInventoryCaptureQrScreen(),
            '/item_inventory_qr_screen': (context) =>
                const ItemInventoryQrScreen()
          },
          theme: ThemeData(
            textSelectionTheme: const TextSelectionThemeData(
              selectionColor: Colors.black12,
              selectionHandleColor: Colors.black54,
            ),
          ),
          home: const LoginScreen(),
        ),
      ),
    );
  }
}
