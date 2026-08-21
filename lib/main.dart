import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'routing/app_router.dart';

void main() {
  runApp(const ProviderScope(child: ServiceHubApp()));
}

class ServiceHubApp extends ConsumerWidget {
  const ServiceHubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'ServiceHub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF229ED9)),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
