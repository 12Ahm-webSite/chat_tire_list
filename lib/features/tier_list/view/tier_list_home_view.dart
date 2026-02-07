import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/tier_viewmodel.dart';
import 'tier_detail_view.dart';
import 'create_tier_view.dart';

class TierListHomeView extends ConsumerWidget {
  const TierListHomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tierLists = ref.watch(tierViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 13, 78, 198),
        title: const Text(
          'Tier Lists',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // 🔹 زر إضافة قائمة جديدة
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateTierView()),
          );
        },
      ),

      body: tierLists.isEmpty
          ? const Center(
              child: Text(
                'No Tier Lists yet\nTap + to create one',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: tierLists.length,
              itemBuilder: (context, index) {
                final tier = tierLists[index];

                return Card(
                  color: const Color(0xFF1E1E1E),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(
                      tier.title,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      'Owner: ${tier.ownerId}',
                      style: const TextStyle(color: Colors.white54),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: Colors.white54, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TierDetailView(tierListId: tier.id),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
