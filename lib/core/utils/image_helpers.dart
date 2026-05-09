import 'dart:convert';
import 'dart:io' if (dart.library.html) 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';

/// اختيار صورة مع ضغط تلقائي
Future<XFile?> pickAndCompressImage() async {
  final picker = ImagePicker();
  return picker.pickImage(
    source: ImageSource.gallery,
    maxWidth: 300,
    maxHeight: 300,
    imageQuality: 75,
  );
}

/// عرض صورة ذكية — تدعم URLs / data URI / blob (Web) / ملفات محلية (Native)
Widget buildSmartImage(
  String imageUrl, {
  double width = 70,
  double height = 70,
  BoxFit fit = BoxFit.cover,
}) {
  // data: URI (صورة base64 من الويب)
  if (imageUrl.startsWith('data:')) {
    try {
      final base64Str = imageUrl.split(',').last;
      final bytes = base64Decode(base64Str);
      return Image.memory(
        bytes,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _errorBox(width, height),
      );
    } catch (_) {
      return _errorBox(width, height);
    }
  }

  // blob: URLs (من image_picker على الويب) — لا تدعمها CachedNetworkImage
  if (imageUrl.startsWith('blob:')) {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (_, child, progress) {
        if (progress == null) return child;
        return _shimmerBox(width, height);
      },
      errorBuilder: (_, __, ___) => _errorBox(width, height),
    );
  }

  // http/https URLs — تستخدم CachedNetworkImage مع تخزين مؤقت
  if (imageUrl.startsWith('http')) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: (width * 2).toInt(),
      placeholder: (_, __) => _shimmerBox(width, height),
      errorWidget: (_, __, ___) => _errorBox(width, height),
    );
  }

  // على الويب — أي مسار آخر يُعامل كـ network
  if (kIsWeb) {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => _errorBox(width, height),
    );
  }

  // على الأجهزة — ملف محلي
  return Image.file(
    File(imageUrl),
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, __, ___) => _errorBox(width, height),
  );
}

Widget _shimmerBox(double width, double height) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade800,
    highlightColor: Colors.grey.shade600,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(6),
      ),
    ),
  );
}

Widget _errorBox(double width, double height) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(6),
    ),
    child: const Icon(Icons.broken_image, color: Colors.white38, size: 24),
  );
}
