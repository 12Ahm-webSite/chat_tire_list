import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/tier_viewmodel.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../data/models/tier_model.dart';
import '../../../data/models/tier_item_model.dart';
import '../../../data/models/tier_list_model.dart';

class CreateTierView extends ConsumerStatefulWidget {
  const CreateTierView({super.key});

  @override
  ConsumerState<CreateTierView> createState() => _CreateTierViewState();
}

class _CreateTierViewState extends ConsumerState<CreateTierView> {
  final titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final tierVM = ref.watch(tierViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء Tier List')),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.padding),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'عنوان القائمة',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // مثال: إنشاء 5 درجات افتراضية
                final tiers = [
                  TierRowModel(
                      id: 'S',
                      title: 'S',
                      color: AppColors.tierS.value,
                      items: []),
                  TierRowModel(
                      id: 'A',
                      title: 'A',
                      color: AppColors.tierA.value,
                      items: []),
                  TierRowModel(
                      id: 'B',
                      title: 'B',
                      color: AppColors.tierB.value,
                      items: []),
                  TierRowModel(
                      id: 'C',
                      title: 'C',
                      color: AppColors.tierC.value,
                      items: []),
                  TierRowModel(
                      id: 'D',
                      title: 'D',
                      color: AppColors.tierD.value,
                      items: []),
                ];

                tierVM.createTierList(titleController.text, 'user123', tiers);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم إنشاء القائمة')),
                );

                Navigator.pop(context);
              },
              child: const Text('إنشاء'),
            ),
          ],
        ),
      ),
    );
  }
}
