import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: SizeConfig.height * 0.22,
            pinned: true,
            backgroundColor: AppColors.success,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.success, Color(0xFF1B5E20)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: SizeConfig.height * 0.06),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.shield_outlined, color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 12),
                    Text('Privacy & Security', style: AppTextStyles.title18WhiteBold),
                    Text('Your data safety and controls', style: AppTextStyles.title12White70),
                  ],
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.all(SizeConfig.width * 0.05),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Data Privacy Section
                _sectionCard(
                  title: 'Data Privacy',
                  icon: Icons.lock_outline_rounded,
                  color: AppColors.success,
                  children: [
                    _switchTile('Share Data with Doctor', true, Icons.medical_services_outlined),
                    _switchTile('Anonymous Analytics', false, Icons.analytics_outlined),
                    _switchTile('Marketing Emails', false, Icons.email_outlined),
                  ],
                ).animate().fade(delay: 100.ms).slideY(begin: 0.1),

                const SizedBox(height: 16),

                // Security Section
                _sectionCard(
                  title: 'Account Security',
                  icon: Icons.security_rounded,
                  color: Colors.deepPurple,
                  children: [
                    _actionTile(context, 'Change Password', Icons.password_rounded, Colors.deepPurple, () {}),
                    _actionTile(context, 'Two-Factor Authentication', Icons.phone_android_rounded, Colors.teal, () {}),
                    _actionTile(context, 'Active Sessions', Icons.devices_rounded, AppColors.info, () {}),
                  ],
                ).animate().fade(delay: 200.ms).slideY(begin: 0.1),

                const SizedBox(height: 16),

                // Data Management Section
                _sectionCard(
                  title: 'Data Management',
                  icon: Icons.storage_rounded,
                  color: AppColors.warning,
                  children: [
                    _actionTile(context, 'Export My Data', Icons.download_rounded, AppColors.warning, () {}),
                    _actionTile(context, 'Delete Account', Icons.delete_forever_rounded, AppColors.error, () {
                      _showDeleteWarning(context);
                    }),
                  ],
                ).animate().fade(delay: 300.ms).slideY(begin: 0.1),

                const SizedBox(height: 16),

                // Info note
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.success.withOpacity(0.2)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.verified_user_outlined, color: AppColors.success, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Your data is encrypted end-to-end and never sold to third parties. Khatwa Be Khatwa complies with HIPAA standards.',
                          style: AppTextStyles.title12Grey.copyWith(height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ).animate().fade(delay: 400.ms),

                SizedBox(height: SizeConfig.height * 0.04),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteWarning(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete Account', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('This action is permanent and cannot be undone. All your medical data will be lost.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            onPressed: () => Navigator.pop(context),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
          ]),
          const Divider(height: 24, thickness: 0.5),
          ...children,
        ],
      ),
    );
  }

  Widget _switchTile(String label, bool value, IconData icon) {
    return StatefulBuilder(
      builder: (_, setState) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          Icon(icon, size: 18, color: Colors.black54),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500))),
          Switch.adaptive(
            value: value,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() {}),
          ),
        ]),
      ),
    );
  }

  Widget _actionTile(BuildContext context, String label, IconData icon, Color color, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color, size: 22),
      title: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 13, color: Colors.grey),
      onTap: onTap,
    );
  }
}
