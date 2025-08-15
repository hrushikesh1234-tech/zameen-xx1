import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zameenx/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set up error handling
  FlutterError.onError = (details) {
    developer.log(details.exceptionAsString(), stackTrace: details.stack);
  };
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(
    const ProviderScope(
      child: ZameenXApp(),
    ),
  );
}

// Helper function to get available fonts
Future<String> _getAvailableFonts() async {
  try {
    final fontManifest = await rootBundle.loadString('FontManifest.json');
    return 'Font manifest loaded: $fontManifest';
  } catch (e) {
    return 'Error loading fonts: $e';
  }
}

class ZameenXApp extends ConsumerWidget {
  const ZameenXApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    
    // Removed debug logging to fix build error
    // _getAvailableFonts().then((fonts) => developer.log('Available fonts: $fonts'));
    
    return MaterialApp.router(
      title: 'ZameenX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // Ensure Material Icons are available
        iconTheme: const IconThemeData(
          color: Colors.blue,
          size: 24.0,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        iconTheme: const IconThemeData(
          color: Colors.blue,
          size: 24.0,
        ),
      ),
      themeMode: ThemeMode.light,
      routerConfig: router,
      builder: (context, child) {
        // Add a debug banner to help identify if Material Icons are loaded
        return Banner(
          message: 'DEBUG',
          location: BannerLocation.topEnd,
          color: Colors.red,
          child: child!,
        );
      },
    );
  }
}