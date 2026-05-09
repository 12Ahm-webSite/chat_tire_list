# 📊 تحليل استشاري — مشروع Chat Tier List

> **المحلل:** استشاري منتجات رقمية  
> **التاريخ:** 2026-05-09  
> **حالة المشروع:** مرحلة التأسيس (MVP مبكر)

---

## 📋 ملخص تنفيذي

المشروع تطبيق Flutter يستخدم **Riverpod** لإدارة الحالة، بنية **MVVM** نظيفة، ويجمع بين ثلاث وظائف أساسية:
1. **قوائم التصنيف (Tier Lists)** — مع Drag & Drop
2. **الدردشة الكتابية** — رسائل نصية بين المستخدمين
3. **التقييم المباشر** — تحريك العناصر بين المستويات

> [!IMPORTANT]
> المشروع في مرحلة مبكرة: البيانات محلية بالكامل (in-memory)، لا يوجد backend حقيقي، ولا يوجد نظام تصويت (Voting) فعلي بعد. هذا التحليل يقدم خارطة طريق لتحويله إلى منتج متكامل.

---

## 1️⃣ تحليل واجهة المستخدم — دمج Tier List + Chat في شاشة واحدة

### المشكلة الحالية

حالياً الـ Chat والـ Tier List في شاشتين منفصلتين تماماً بدون أي ربط بينهما. المستخدم يضطر للتنقل ذهاباً وإياباً.

### الحل المقترح: نمط Split-View التكيّفي

```
┌─────────────────────────────────────────────┐
│              AppBar: عنوان القائمة            │
├───────────────────────┬─────────────────────┤
│                       │                     │
│   Tier List Panel     │   Chat Panel        │
│   ┌───┬──────────┐   │   ┌─────────────┐   │
│   │ S │ 🖼️ 🖼️ 🖼️ │   │   │  💬 Ahmed   │   │
│   ├───┼──────────┤   │   │  💬 You      │   │
│   │ A │ 🖼️ 🖼️    │   │   │  💬 Sara     │   │
│   ├───┼──────────┤   │   │             │   │
│   │ B │          │   │   ├─────────────┤   │
│   ├───┼──────────┤   │   │ 📝 اكتب...  │   │
│   │ C │          │   │   └─────────────┘   │
│   └───┴──────────┘   │                     │
├───────────────────────┴─────────────────────┤
│          🎤 Voice Toggle    📊 Results       │
└─────────────────────────────────────────────┘
```

### التطبيق التقني

#### الاستراتيجية حسب حجم الشاشة:

| الشاشة | السلوك |
|---------|--------|
| **Tablet / Desktop** (≥768px) | `Row` يقسم الشاشة 60% Tier / 40% Chat |
| **Phone Portrait** | Tier List بالكامل + Chat كـ `DraggableScrollableSheet` من الأسفل |
| **Phone Landscape** | مثل Tablet ولكن Chat يكون أصغر (30%) |

#### الكود المقترح للتخطيط:

```dart
class TierChatSplitView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWide = MediaQuery.of(context).size.width >= 768;

    if (isWide) {
      // ═══ وضع الشاشة العريضة ═══
      return Row(
        children: [
          Expanded(flex: 6, child: TierListPanel()),
          VerticalDivider(width: 1),
          Expanded(flex: 4, child: ChatPanel()),
        ],
      );
    } else {
      // ═══ وضع الهاتف ═══
      return Stack(
        children: [
          TierListPanel(),
          DraggableScrollableSheet(
            initialChildSize: 0.08,  // شريط صغير أسفل الشاشة
            minChildSize: 0.08,
            maxChildSize: 0.6,
            builder: (context, scrollController) => ChatPanel(
              scrollController: scrollController,
            ),
          ),
        ],
      );
    }
  }
}
```

#### نصائح UX حرجة:

> [!TIP]
> - استخدم `AnimatedContainer` للانتقال السلس عند تغيير حجم لوحة الدردشة
> - أضف **مؤشر بصري** (نقطة حمراء) على أيقونة Chat عند وصول رسالة جديدة
> - اجعل الدردشة تظهر **الرسائل المتعلقة بالعنصر المحدد** إذا ضغط المستخدم على عنصر معين

---

## 2️⃣ المنطق البرمجي — آلية حساب متوسط التقييمات (Voting Logic)

### الوضع الحالي

لا يوجد نظام تصويت. العناصر تُسحب يدوياً فقط بدون تجميع آراء المستخدمين.

### النموذج المقترح

#### أولاً: نموذج البيانات الجديد

```dart
class VoteModel {
  final String id;
  final String itemId;
  final String odei;
  final String tierId;      // الدرجة التي اختارها (S/A/B/C/D)
  final DateTime votedAt;

  // تحويل الـ Tier إلى قيمة رقمية للحساب
  static int tierToScore(String tierId) {
    switch (tierId) {
      case 'S': return 5;
      case 'A': return 4;
      case 'B': return 3;
      case 'C': return 2;
      case 'D': return 1;
      default: return 0;
    }
  }
}
```

#### ثانياً: خوارزمية حساب المتوسط

```dart
class VotingEngine {
  /// حساب المتوسط المرجّح مع تفضيل الأصوات الحديثة
  static double calculateWeightedAverage(List<VoteModel> votes) {
    if (votes.isEmpty) return 0;

    final now = DateTime.now();
    double weightedSum = 0;
    double totalWeight = 0;

    for (final vote in votes) {
      final age = now.difference(vote.votedAt).inHours;
      // الأصوات الأحدث تحصل على وزن أكبر (تضمحل خلال 48 ساعة)
      final weight = 1.0 / (1.0 + (age / 48.0));

      weightedSum += VoteModel.tierToScore(vote.tierId) * weight;
      totalWeight += weight;
    }

    return weightedSum / totalWeight;
  }

  /// تحديد الـ Tier النهائي بناءً على المتوسط
  static String scoreToTier(double score) {
    if (score >= 4.5) return 'S';
    if (score >= 3.5) return 'A';
    if (score >= 2.5) return 'B';
    if (score >= 1.5) return 'C';
    return 'D';
  }
}
```

#### ثالثاً: التحديث اللحظي بـ Riverpod

```dart
// Stream Provider للتصويت اللحظي
final votesStreamProvider = StreamProvider.family<List<VoteModel>, String>(
  (ref, itemId) {
    // مع Firebase Firestore:
    return FirebaseFirestore.instance
        .collection('votes')
        .where('itemId', isEqualTo: itemId)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => VoteModel.fromMap(d.data()))
            .toList());
  },
);

// Provider محسوب يعطي النتيجة النهائية
final itemScoreProvider = Provider.family<double, String>((ref, itemId) {
  final votesAsync = ref.watch(votesStreamProvider(itemId));
  return votesAsync.when(
    data: (votes) => VotingEngine.calculateWeightedAverage(votes),
    loading: () => 0,
    error: (_, __) => 0,
  );
});
```

#### مخطط تدفق التصويت:

```
المستخدم يسحب عنصراً → يُسقطه في Tier جديد
         ↓
  يُنشأ VoteModel جديد
         ↓
  يُرسل إلى Firestore (أو Backend)
         ↓
  Stream يُحدّث جميع المستخدمين لحظياً
         ↓
  VotingEngine يحسب المتوسط الجديد
         ↓
  العنصر ينتقل تلقائياً للـ Tier المناسب
```

> [!WARNING]
> **منع التصويت المتكرر:** يجب التأكد أن كل مستخدم يصوّت مرة واحدة لكل عنصر. استخدم composite key: `${odei}_${itemId}` كـ document ID في Firestore.

---

## 3️⃣ تقييم الصور — الأداء والظهور السريع

### التأثير على الأداء

| المشكلة | الخطورة | الموقع في الكود |
|---------|---------|-----------------|
| `Image.network` بدون caching | 🔴 عالية | [draggable_item.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/features/tier_list/widgets/draggable_item.dart) |
| `NetworkImage` بدون placeholder | 🔴 عالية | نفس الملف |
| 3 نسخ من الصورة في `Draggable` | 🟡 متوسطة | [tier_item_widget.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/features/tier_list/widgets/tier_item_widget.dart) |
| لا يوجد ضغط للصور المرفوعة | 🟡 متوسطة | [tier_detail_view.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/features/tier_list/view/tier_detail_view.dart) |

### الحلول المقترحة

#### 1. التخزين المؤقت (Caching) — `cached_network_image`

```dart
// بدلاً من:
Image.network(item.imageUrl, width: 80, height: 80)

// استخدم:
CachedNetworkImage(
  imageUrl: item.imageUrl,
  width: 80,
  height: 80,
  fit: BoxFit.cover,
  memCacheWidth: 160,           // ضعف العرض للـ retina
  placeholder: (_, __) => Shimmer.fromColors(
    baseColor: Colors.grey[800]!,
    highlightColor: Colors.grey[600]!,
    child: Container(width: 80, height: 80, color: Colors.grey),
  ),
  errorWidget: (_, __, ___) => Icon(Icons.broken_image),
)
```

#### 2. ضغط الصور قبل الرفع

```dart
Future<File> compressImage(File file) async {
  final bytes = await file.readAsBytes();
  final image = img.decodeImage(bytes)!;

  // تصغير إلى 300x300 كحد أقصى
  final resized = img.copyResize(image,
    width: 300,
    interpolation: img.Interpolation.linear,
  );

  final compressed = img.encodeJpg(resized, quality: 75);
  final output = File('${file.parent.path}/compressed_${file.uri.pathSegments.last}');
  return output..writeAsBytesSync(compressed);
}
```

#### 3. التحميل المسبق (Precaching)

```dart
// في initState أو في الـ ViewModel
Future<void> precacheItemImages(
  BuildContext context,
  List<TierItemModel> items,
) async {
  for (final item in items) {
    precacheImage(
      CachedNetworkImageProvider(item.imageUrl),
      context,
    );
  }
}
```

#### 4. Thumbnail مصغّر أثناء السحب

```dart
// بدلاً من تحميل الصورة الكاملة في الـ feedback
Draggable<Map<String, String>>(
  feedback: SizedBox(
    width: 50, height: 50,
    child: CachedNetworkImage(
      imageUrl: item.imageUrl,
      memCacheWidth: 100,  // نصف الحجم الأصلي
    ),
  ),
  // ...
)
```

> [!TIP]
> **قاعدة الأداء:** حجم كل صورة مصغرة يجب ألا يتجاوز **50KB**. الصور فوق 200KB ستسبب تأخيراً ملحوظاً أثناء السحب والإفلات.

---

## 4️⃣ ميزات الإدمان والتلعيب (Gamification)

### الميزة الأولى: 🏆 نظام الشارات والمستويات (Badges & Levels)

#### الفكرة:
نظام تقدم يكافئ المستخدم على المشاركة بشارات ومستويات.

#### الشارات المقترحة:

| الشارة | الشرط | الأيقونة |
|--------|-------|----------|
| **المبتدئ** | أول تصويت | 🥉 |
| **المُقيّم** | 50 تصويت | 🥈 |
| **الخبير** | 200 تصويت | 🥇 |
| **صانع القوائم** | إنشاء 5 قوائم | 📋 |
| **المؤثر** | تصويتاته تطابق النتيجة النهائية 10 مرات | 🎯 |
| **الثرثار** | 100 رسالة في الدردشة | 💬 |
| **الساهر** | تصويت بعد منتصف الليل | 🌙 |

#### نموذج البيانات:

```dart
class UserProgress {
  final String odei;
  final int totalVotes;
  final int totalLists;
  final int totalMessages;
  final List<String> earnedBadges;
  final int level;  // المستوى = totalVotes / 20

  // حساب المستوى
  int get calculatedLevel => (totalVotes / 20).floor() + 1;

  // التقدم نحو المستوى التالي (0.0 → 1.0)
  double get progressToNext =>
    (totalVotes % 20) / 20.0;
}
```

#### عنصر UI — شريط التقدم:

```dart
Widget buildProgressBar(UserProgress progress) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('المستوى ${progress.calculatedLevel}',
            style: TextStyle(fontWeight: FontWeight.bold)),
          Text('${(progress.progressToNext * 100).toInt()}%'),
        ],
      ),
      SizedBox(height: 8),
      LinearProgressIndicator(
        value: progress.progressToNext,
        backgroundColor: Colors.grey[800],
        valueColor: AlwaysStoppedAnimation(Colors.amber),
        minHeight: 8,
        borderRadius: BorderRadius.circular(4),
      ),
    ],
  );
}
```

---

### الميزة الثانية: ⚡ التحديات الأسبوعية والمنافسة (Weekly Challenges)

#### الفكرة:
كل أسبوع يتم طرح تحدٍّ جديد (مثلاً: "صنّف أفضل مطاعم الرياض") مع لوحة متصدرين.

#### مكونات النظام:

```dart
class WeeklyChallenge {
  final String id;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String tierListTemplateId;  // قالب جاهز للتحدي
  final List<ChallengeParticipant> participants;

  bool get isActive =>
    DateTime.now().isAfter(startDate) &&
    DateTime.now().isBefore(endDate);

  Duration get timeRemaining =>
    endDate.difference(DateTime.now());
}

class ChallengeParticipant {
  final String odei;
  final String userName;
  final int score;        // عدد التطابقات مع الأغلبية
  final int totalVotes;
}
```

#### عنصر UI — بطاقة التحدي:

```
╔══════════════════════════════════════╗
║  ⚡ تحدي الأسبوع                    ║
║  ─────────────────────               ║
║  🍔 صنّف أفضل مطاعم البرجر          ║
║                                      ║
║  ⏰ متبقي: 3 أيام 14 ساعة           ║
║  👥 142 مشارك                        ║
║                                      ║
║  🏆 المتصدر: Ahmed (340 نقطة)       ║
║                                      ║
║  ┌──────────────────────────────┐    ║
║  │     🎮  شارك الآن            │    ║
║  └──────────────────────────────┘    ║
╚══════════════════════════════════════╝
```

#### آلية النقاط:

```dart
int calculateChallengeScore(
  Map<String, String> userVotes,     // itemId → tierId
  Map<String, String> majorityVotes, // itemId → النتيجة النهائية
) {
  int score = 0;
  for (final entry in userVotes.entries) {
    if (entry.value == majorityVotes[entry.key]) {
      score += 10;  // تطابق تام
    } else {
      // نقاط جزئية حسب القرب
      final userScore = VoteModel.tierToScore(entry.value);
      final majorityScore = VoteModel.tierToScore(
        majorityVotes[entry.key]!);
      final diff = (userScore - majorityScore).abs();
      if (diff == 1) score += 5;  // قريب جداً
      if (diff == 2) score += 2;  // قريب
    }
  }
  return score;
}
```

---

## 🏗️ خارطة التنفيذ المقترحة

| المرحلة | المهام | الأولوية | الوقت المتوقع |
|---------|--------|----------|---------------|
| **Phase 1** | إضافة `cached_network_image` + ضغط الصور | 🔴 حرج | 2-3 أيام |
| **Phase 2** | دمج Chat + Tier في شاشة واحدة (Split-View) | 🔴 حرج | 4-5 أيام |
| **Phase 3** | بناء نظام التصويت (VoteModel + VotingEngine) | 🟡 مهم | 5-7 أيام |
| **Phase 4** | ربط Backend (Firebase/Supabase) للتحديث اللحظي | 🟡 مهم | 5-7 أيام |
| **Phase 5** | نظام الشارات والمستويات | 🟢 تحسين | 3-4 أيام |
| **Phase 6** | التحديات الأسبوعية ولوحة المتصدرين | 🟢 تحسين | 5-7 أيام |

---

## 🔍 ملاحظات فنية إضافية على الكود الحالي

| الملاحظة | الملف | التوصية |
|----------|-------|---------|
| `TierItemModel` لا يحتوي حقل `votes` | [tier_item_model.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/data/models/tier_item_model.dart) | إضافة `List<VoteModel> votes` و `double averageScore` |
| `MessageModel` لا يدعم أنواع الرسائل | [message_model.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/data/models/message_model.dart) | إضافة `MessageType enum` (text, image, vote_notification) |
| `user123` مكتوب يدوياً (hardcoded) | [chat_room_view.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/features/chat/view/chat_room_view.dart) | استخدام `ref.watch(authViewModelProvider)?.id` |
| لا يوجد `dispose` للـ `TextEditingController` | عدة ملفات | إضافة `dispose()` في كل `StatefulWidget` |
| ألوان الـ Tier غير متطابقة بين `colors.dart` والـ ViewModel | [tier_viewmodel.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/features/tier_list/viewmodel/tier_viewmodel.dart) vs [colors.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/core/constants/colors.dart) | توحيد المصدر في `AppColors` فقط |

> [!CAUTION]
> **Firebase Placeholder:** الملف [firebase_providers.dart](file:///c:/Users/PC/Desktop/FlutterProjects/chat_tire_list/lib/shared/providers/firebase_providers.dart) يحتوي placeholder فقط. يجب ربطه بـ Firebase فعلي قبل الإطلاق وإلا لن يعمل أي تحديث لحظي.
