import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/tier_viewmodel.dart';
import '../widgets/tier_row_widget.dart';
import '../widgets/vote_bar_widget.dart';
import '../../chat/widgets/chat_panel.dart';
import '../../chat/viewmodel/chat_viewmodel.dart';
import '../../../data/models/tier_item_model.dart';
import '../../../core/utils/image_helpers.dart';

/// الشاشة المدمجة — Tier List + Chat في واجهة واحدة
class TierChatSplitView extends ConsumerStatefulWidget {
  final String tierListId;

  const TierChatSplitView({super.key, required this.tierListId});

  @override
  ConsumerState<TierChatSplitView> createState() => _TierChatSplitViewState();
}

class _TierChatSplitViewState extends ConsumerState<TierChatSplitView> {
  String? _selectedItemId;

  @override
  Widget build(BuildContext context) {
    final tierLists = ref.watch(tierViewModelProvider);
    final tierList = tierLists.firstWhere((t) => t.id == widget.tierListId);
    final isWide = MediaQuery.of(context).size.width >= 768;
    final messages = ref.watch(tierListMessagesProvider(widget.tierListId));

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D4EC6),
        title: Text(
          tierList.title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // زر إضافة صورة
          IconButton(
            icon: const Icon(Icons.add_photo_alternate),
            onPressed: () => _pickImage(),
          ),
          // عداد الرسائل
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline),
                onPressed: isWide ? null : () => _showChatSheet(context),
              ),
              if (messages.isNotEmpty && !isWide)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${messages.length}',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 9),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: isWide ? _buildWideLayout(tierList) : _buildNarrowLayout(tierList),
    );
  }

  // ═══════════════════════════════════════
  // تخطيط الشاشات العريضة (Tablet / Desktop)
  // ═══════════════════════════════════════
  Widget _buildWideLayout(dynamic tierList) {
    return Row(
      children: [
        // لوحة Tier List (60%)
        Expanded(
          flex: 6,
          child: _buildTierPanel(tierList),
        ),
        // خط فاصل
        Container(width: 1, color: Colors.white12),
        // لوحة الدردشة (40%)
        Expanded(
          flex: 4,
          child: ChatPanel(tierListId: widget.tierListId),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════
  // تخطيط الهاتف (Narrow)
  // ═══════════════════════════════════════
  Widget _buildNarrowLayout(dynamic tierList) {
    return _buildTierPanel(tierList);
  }

  // ═══════════════════════════════════════
  // لوحة الـ Tier (مشتركة بين التخطيطين)
  // ═══════════════════════════════════════
  Widget _buildTierPanel(dynamic tierList) {
    return Column(
      children: [
        // شريط التصويت للعنصر المحدد
        if (_selectedItemId != null)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            color: const Color(0xFF1E1E2E),
            child: Column(
              children: [
                VoteBarWidget(itemId: _selectedItemId!),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => setState(() => _selectedItemId = null),
                    icon: const Icon(Icons.close, size: 14, color: Colors.white38),
                    label: const Text('إغلاق',
                        style: TextStyle(color: Colors.white38, fontSize: 11)),
                  ),
                ),
              ],
            ),
          ),

        // صفوف الـ Tier
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(8),
            children: tierList.tiers
                .map<Widget>(
                  (tier) => TierRowWidget(
                    tierListId: widget.tierListId,
                    tier: tier,
                    onItemTap: (itemId) {
                      setState(() => _selectedItemId = itemId);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════
  // Bottom Sheet للدردشة (الهاتف فقط)
  // ═══════════════════════════════════════
  void _showChatSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        builder: (context, scrollController) => ChatPanel(
          tierListId: widget.tierListId,
          scrollController: scrollController,
        ),
      ),
    );
  }

  // ═══════════════════════════════════════
  // اختيار صورة جديدة مع ضغط
  // ═══════════════════════════════════════
  Future<void> _pickImage() async {
    final image = await pickAndCompressImage();
    if (image == null) return;

    // على الويب: نقرأ البايتات ونحولها لـ data URI
    // على الأجهزة: نستخدم المسار المحلي
    String imageUrl;
    if (kIsWeb) {
      final bytes = await image.readAsBytes();
      final base64Str = base64Encode(bytes);
      final mimeType = image.mimeType ?? 'image/png';
      imageUrl = 'data:$mimeType;base64,$base64Str';
    } else {
      imageUrl = image.path;
    }

    final newItem = TierItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'عنصر جديد',
      imageUrl: imageUrl,
    );

    ref.read(tierViewModelProvider.notifier).addItemToUnranked(
          tierListId: widget.tierListId,
          item: newItem,
        );
  }
}
