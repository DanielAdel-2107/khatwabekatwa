import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/screens/complete_profile_screen.dart';
import 'package:khatwabekatwa/features/auth/sign_in/views/screens/sign_in_screen.dart';
import 'package:khatwabekatwa/features/auth/sign_up/views/screens/sign_up_screen.dart';
import 'package:khatwabekatwa/features/patient/booking/views/screens/book_session_screen.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/screens/doctor_profile_screen.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/views/screens/doctor_search_screen.dart';
import 'package:khatwabekatwa/features/chatbot/views/screens/chatbot_screen.dart';
import 'package:khatwabekatwa/features/home/views/screens/home_screen.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/views/screens/insulin_calculator_screen.dart';
import 'package:khatwabekatwa/features/medical_tips/views/screens/medical_tips_screen.dart';
import 'package:khatwabekatwa/features/on_boarding/views/screens/on_boarding_screen.dart';
import 'package:khatwabekatwa/features/profile/views/screens/profile_screen.dart';
import 'package:khatwabekatwa/features/reminders/views/screens/reminder_screen.dart';
import 'package:khatwabekatwa/features/splash/views/screens/splash_screen.dart';
import 'package:khatwabekatwa/features/auth/select_role/views/screens/select_role_screen.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/views/screens/sugar_measurement_screen.dart';
import 'package:khatwabekatwa/features/settings/views/screens/settings_screen.dart';
import 'package:khatwabekatwa/features/doctor/profile/views/screens/doctor_profile_screen.dart' as doctor_profile;
import 'package:khatwabekatwa/features/doctor/manage_sessions/views/screens/manage_sessions_screen.dart';
import 'package:khatwabekatwa/features/doctor/appointment_details/views/screens/doctor_appointment_details_screen.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart' as appointment_model;
import 'package:khatwabekatwa/features/doctor/dashboard/views/screens/doctor_main_screen.dart';
import 'package:khatwabekatwa/features/patient/appointments/views/screens/appointments_screen.dart';
import 'package:khatwabekatwa/features/chat/views/screens/chat_detail_screen.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/features/profile/views/screens/edit_profile_screen.dart';
import 'package:khatwabekatwa/features/profile/views/screens/health_record_screen.dart';
import 'package:khatwabekatwa/features/profile/views/screens/sync_health_screen.dart';
import 'package:khatwabekatwa/features/profile/views/screens/privacy_security_screen.dart';
import 'package:khatwabekatwa/features/admin/dashboard/views/screens/admin_dashboard_screen.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/views/screens/doctor_management_screen.dart';
import 'package:khatwabekatwa/features/admin/articles_management/views/screens/articles_list_screen.dart';
import 'package:khatwabekatwa/features/admin/user_management/views/screens/user_management_screen.dart';
import 'package:khatwabekatwa/features/admin/user_management/views/screens/patient_details_screen.dart';
import 'package:khatwabekatwa/features/admin/analytics/views/screens/analytics_screen.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/screens/pending_approval_screen.dart';
import 'package:khatwabekatwa/features/chat/views/screens/chat_list_screen.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:khatwabekatwa/core/models/user_model.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
        RouteNames.splashScreen: (context) => const SplashScreen(),
        RouteNames.onBoardingScreen: (context) => const OnBoardingScreen(),
        RouteNames.signInScreen: (context) => const SignInScreen(),
        RouteNames.signUpScreen: (context) => const SignUpScreen(),
        RouteNames.selectRoleScreen: (context) => const SelectRoleScreen(),
        RouteNames.dashboardScreen: (context) => const HomeScreen(),
        RouteNames.doctorSearchScreen: (context) => const DoctorSearchScreen(),
        RouteNames.doctorProfileScreen: (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          if (args is Map<String, dynamic>) {
            return DoctorProfileScreen(
               doctor: args['doctor'] as DoctorModel,
               isAdmin: args['isAdmin'] as bool? ?? false,
            );
          }
          return DoctorProfileScreen(doctor: args as DoctorModel);
        },
        RouteNames.bookingSessionScreen: (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return BookSessionScreen(doctor: args['doctor'], initialType: args['type']);
        },
        RouteNames.reminderScreen: (context) => const ReminderScreen(),
        RouteNames.profileScreen: (context) => const ProfileScreen(),
        RouteNames.medicalTipsScreen: (context) => const MedicalTipsScreen(),
        RouteNames.sugarMeasurementScreen: (context) => const SugarMeasurementScreen(),
        RouteNames.insulinCalculatorScreen: (context) => const InsulinCalculatorScreen(),
        RouteNames.chatbotScreen: (context) => const ChatbotScreen(),
        RouteNames.completeProfileScreen: (context) => const CompleteProfileScreen(),
        RouteNames.settingsScreen: (context) => const SettingsScreen(),
        RouteNames.doctorDashboardScreen: (context) => const DoctorMainScreen(),
        RouteNames.doctorOwnProfileScreen: (context) => const doctor_profile.DoctorProfileScreen(),
        RouteNames.doctorManageSessionsScreen: (context) => const ManageSessionsScreen(),
        RouteNames.doctorAppointmentDetailsScreen: (context) {
          final appointment = ModalRoute.of(context)!.settings.arguments as appointment_model.AppointmentModel;
          return DoctorAppointmentDetailsScreen(appointment: appointment);
        },
        RouteNames.patientAppointmentsScreen: (context) => const AppointmentsScreen(),
        RouteNames.editProfileScreen: (context) {
          final user = ModalRoute.of(context)!.settings.arguments as UserProfileModel;
          return EditProfileScreen(user: user);
        },
        RouteNames.healthRecordScreen: (context) => const HealthRecordScreen(),
        RouteNames.syncHealthScreen: (context) => const SyncHealthScreen(),
        RouteNames.privacySecurityScreen: (context) => const PrivacySecurityScreen(),
        RouteNames.adminDashboardScreen: (context) => const AdminDashboardScreen(),
        RouteNames.adminDoctorManagementScreen: (context) => const DoctorManagementScreen(),
        RouteNames.adminArticlesListScreen: (context) => const ArticlesListScreen(),
        RouteNames.adminUserManagementScreen: (context) => const UserManagementScreen(),
        RouteNames.adminAnalyticsScreen: (context) => const AnalyticsScreen(),
        RouteNames.pendingApprovalScreen: (context) => const PendingApprovalScreen(),
        RouteNames.adminPatientDetailsScreen: (context) {
          final patient = ModalRoute.of(context)!.settings.arguments as UserModel;
          return PatientDetailsScreen(patient: patient);
        },
        RouteNames.chatDetailScreen: (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return BlocProvider(
            create: (context) => ChatCubit(),
            child: ChatDetailScreen(
              chat: args['chat'] as ChatModel,
              otherUserName: args['otherUserName'] as String,
            ),
          );
        },
        RouteNames.chatListScreen: (context) => BlocProvider(
              create: (context) => ChatListCubit(),
              child: const ChatListScreen(),
            ),
      };
}
