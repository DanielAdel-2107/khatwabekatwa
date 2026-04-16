import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:async';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:device_preview/device_preview.dart';
import 'package:khatwabekatwa/app/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:khatwabekatwa/core/local_notifications/local_notifications_services.dart';

Future<void> clearOldCacheIfNeeded() async {
  final prefs = await SharedPreferences.getInstance();
  final packageInfo = await PackageInfo.fromPlatform();
  final currentVersion = packageInfo.buildNumber;

  final savedVersion = prefs.getString('last_version');

  if (savedVersion != currentVersion) {
    await DefaultCacheManager().emptyCache();
    await prefs.setString('last_version', currentVersion);
    debugPrint("✅ Old cache cleared due to app update.");
  }
}


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalNotificationsServices.init();
  await Supabase.initialize(
    url: "https://rzoderuicprjlniltppr.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ6b2RlcnVpY3ByamxuaWx0cHByIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMyMzA5OTcsImV4cCI6MjA4ODgwNjk5N30.nxB6X3mfF8imquphcbivkcKbg8mpik6zEmWQA8E_ZDo",
  );
  await setupDI();
  await clearOldCacheIfNeeded();
  runApp(DevicePreview(enabled: false, builder: (context) => MyApp()));
  CustomQuickAlert.initialize(navigatorKey);
}
