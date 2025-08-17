import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:naslook/app_router.dart';
import 'package:naslook/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // TODO(naslook): Configure Firebase by replacing values in firebase_options.dart
    // This catch prevents crashes during early, offline development.
    debugPrint('Firebase initialization skipped/failed: $e');
  }
  runApp(const ProviderScope(child: NaslookApp()));
}

class NaslookApp extends ConsumerWidget {
  const NaslookApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Naslook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
