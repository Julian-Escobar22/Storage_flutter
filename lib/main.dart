import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'presentation/pages/auth_gate.dart';
import 'presentation/pages/home_menu_page.dart';
import 'presentation/pages/add_task_page.dart';
import 'presentation/pages/maps_page.dart';
import 'core/constants/app_colors.dart';
import 'core/config/supabase_config.dart';
import 'presentation/controllers/auth_controller.dart';
import 'presentation/controllers/task_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SupabaseConfig.initialize();
    Get.put(AuthController(), permanent: true);
    Get.put(TaskController(), permanent: true);
    runApp(const MyApp());
  } catch (_) {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PaseoPet',
      debugShowCheckedModeBanner: false,
      // Usa initialRoute + getPages (no 'home:')
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const AuthGate()),
        GetPage(name: '/home', page: () => const HomeMenuPage()),
        GetPage(name: '/AddTaskPage', page: () => const AddTaskPage()),
        GetPage(name: '/maps', page: () => const MapsPage()),
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        fontFamily: 'SF Pro Display',
      ),
    );
  }
}