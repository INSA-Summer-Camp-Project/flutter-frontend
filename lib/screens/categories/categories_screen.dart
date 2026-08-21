import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/category_model.dart';
import '../../providers/auth_provider.dart';

final categoriesProvider = FutureProvider.autoDispose<List<Category>>((ref) async {
  final apiClient = ref.read(apiClientProvider);
  try {
    final response = await apiClient.dio.get('/api/categories');
    if (response.data['success'] == true && response.data['data'] is List) {
      return (response.data['data'] as List).map((e) => Category.fromJson(e)).toList();
    }
    return [];
  } catch (e) {
    // Return sample categories if offline/demo
    return [
      Category(id: '1', name: 'Plumbing & Repairs'),
      Category(id: '2', name: 'Electrical Installation'),
      Category(id: '3', name: 'Carpentry & Furniture'),
      Category(id: '4', name: 'Home Cleaning & Sanitation'),
      Category(id: '5', name: 'Appliance Repair'),
    ];
  }
});

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.refresh(categoriesProvider),
          ),
        ],
      ),
      body: categoriesAsync.when(
        data: (categories) {
          if (categories.isEmpty) {
            return const Center(child: Text('No categories available at this moment.'));
          }
          return RefreshIndicator(
            onRefresh: () async => ref.refresh(categoriesProvider),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final cat = categories[index];
                return Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.grey.withOpacity(0.2)),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE8F5FD),
                      child: Icon(Icons.build, color: Color(0xFF229ED9)),
                    ),
                    title: Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected category: ${cat.name}')),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text('Failed to load categories: $err'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.refresh(categoriesProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
