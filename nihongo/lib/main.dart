import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'core/api.dart';
import 'features/dashboard/dashboard_page.dart';
import 'firebase_options.dart';
import 'shared/ui.dart';

void main() async {
  // 1. Đảm bảo Flutter Binding sẵn sàng trước khi chạy các tác vụ nền
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Khởi tạo Firebase Authentication và Services
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init warning: $e');
  }

  // 3. Tự động kiểm tra và chuyển Backend URL phù hợp với máy thật (USB/WiFi) hoặc máy ảo
  unawaited(ApiConfig.detectWorkingBaseUrl());

  // 4. Khởi chạy ứng dụng
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nihon',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(email: '', fullName: 'Khách'),
    );
  }
}
