import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/tier_viewmodel.dart';
import 'tier_chat_split_view.dart';
import 'create_tier_view.dart';
import '../../profile/view/profile_view.dart';
import '../../challenges/view/challenges_view.dart';
import '../../profile/viewmodel/progress_viewmodel.dart';

/// الشاشة الرئيسية مع Bottom Navigation
class TierListHomeView extends ConsumerStatefulWidget {
  const TierListHomeView({super.key});

  @override
  ConsumerState<TierListHomeView> createState() => _TierListHomeViewState();
}

class _TierListHomeViewState extends ConsumerState<TierListHomeView> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          _TierListTab(),
          ChallengesView(),
          ProfileView(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white38,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'القوائم'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'التحديات'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'ملفي'),
        ],
      ),
    );
  }
}

/// تبويب القوائم
class _TierListTab extends ConsumerWidget {
  const _TierListTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tierLists = ref.watch(tierViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D4EC6),
        title: const Text('Tier Lists',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const CreateTierView()));
          ref.read(progressViewModelProvider.notifier).recordListCreated();
        },
      ),
      body: tierLists.isEmpty
          ? const Center(
              child: Text('No Tier Lists yet\nTap + to create one',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70)),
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
                    title: Text(tier.title,
                        style: const TextStyle(color: Colors.white)),
                    subtitle: Text('Owner: ${tier.ownerId}',
                        style: const TextStyle(color: Colors.white54)),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: Colors.white54, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TierChatSplitView(tierListId: tier.id),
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
