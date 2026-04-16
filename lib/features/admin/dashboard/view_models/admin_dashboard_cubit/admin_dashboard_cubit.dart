import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'admin_dashboard_state.dart';

class AdminDashboardCubit extends Cubit<AdminDashboardState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  
  // نستخدم مجموعة شتراكات للمتابعة اللحظية لكل البيانات الحيوية
  final List<StreamSubscription> _subscriptions = [];

  AdminDashboardCubit() : super(AdminDashboardInitial());

  void startDashboardRealtime() {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(AdminDashboardError('Unauthorized access: Only Admin can view the dashboard.'));
      return;
    }

    emit(AdminDashboardLoading());
    
    // تحميل البيانات لأول مرة
    refreshStats();

    // الاشتراك في التغييرات لكل الجداول المهمة لتحديث الأرقام فوراً
    _setupSubscription('doctors');
    _setupSubscription('users');
    _setupSubscription('articles');
  }

  void _setupSubscription(String table) {
    final sub = _supabase
        .from(table)
        .stream(primaryKey: ['id'])
        .listen((_) => refreshStats());
    _subscriptions.add(sub);
  }

  Future<void> refreshStats() async {
    try {
      final results = await Future.wait([
        _supabase.from('doctors').select('id').eq('approved', true),
        _supabase.from('doctors').select('id').eq('approved', false),
        _supabase.from('users').select('id').eq('role', 'patient'),
        _supabase.from('articles').select('id'),
      ]);

      final stats = AdminStats(
        totalDoctors: (results[0] as List).length,
        pendingApprovals: (results[1] as List).length,
        totalPatients: (results[2] as List).length,
        totalArticles: (results[3] as List).length,
      );

      emit(AdminDashboardLoaded(stats));
    } catch (e) {
      // إذا حدث خطأ في التحديث، نكتفي بطباعته ولا نغير حالة الـ UI إذا كان هناك بيانات سابقة
      if (state is! AdminDashboardLoaded) {
        emit(AdminDashboardError('Failed to load dashboard: ${e.toString()}'));
      }
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
    emit(AdminDashboardLoggedOut());
  }

  @override
  Future<void> close() {
    for (var sub in _subscriptions) {
      sub.cancel();
    }
    return super.close();
  }
}
