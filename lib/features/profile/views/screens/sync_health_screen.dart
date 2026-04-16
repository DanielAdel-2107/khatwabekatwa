import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SyncHealthScreen extends StatelessWidget {
  const SyncHealthScreen({super.key});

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
            backgroundColor: AppColors.error,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE53935), Color(0xFFAD1457)],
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
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.sync_rounded, color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 12),
                    Text('Health Sync', style: AppTextStyles.title18WhiteBold),
                    Text('Connect your health apps', style: AppTextStyles.title12White70),
                  ],
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.all(SizeConfig.width * 0.05),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Status banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.orange.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: Colors.orange, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Health sync requires device permissions. Tap connect to enable.',
                          style: AppTextStyles.title12Grey.copyWith(color: Colors.orange[800], height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ).animate().fade(delay: 50.ms),

                const SizedBox(height: 20),

                // Google Fit
                _platformCard(
                  context: context,
                  logo: Icons.fitness_center_rounded,
                  name: 'Google Fit',
                  description: 'Sync steps, heart rate, and activity data',
                  color: const Color(0xFF4285F4),
                  isConnected: false,
                ).animate().fade(delay: 150.ms).slideX(begin: 0.1),

                const SizedBox(height: 16),

                // Apple Health
                _platformCard(
                  context: context,
                  logo: Icons.favorite_rounded,
                  name: 'Apple Health',
                  description: 'Import glucose readings and medication logs',
                  color: const Color(0xFFFF3B30),
                  isConnected: false,
                ).animate().fade(delay: 250.ms).slideX(begin: 0.1),

                const SizedBox(height: 16),

                // Samsung Health
                _platformCard(
                  context: context,
                  logo: Icons.watch_rounded,
                  name: 'Samsung Health',
                  description: 'Sync sleep and stress level tracking',
                  color: const Color(0xFF1428A0),
                  isConnected: false,
                ).animate().fade(delay: 350.ms).slideX(begin: 0.1),

                const SizedBox(height: 24),

                // Synced Data Types
                Container(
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
                          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.swap_horiz_rounded, color: AppColors.primary, size: 18),
                        ),
                        const SizedBox(width: 12),
                        const Text('Data Types to Sync', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
                      ]),
                      const Divider(height: 24, thickness: 0.5),
                      _dataTypeRow('Blood Glucose', Icons.water_drop_rounded, Colors.red),
                      _dataTypeRow('Steps & Activity', Icons.directions_walk_rounded, Colors.green),
                      _dataTypeRow('Heart Rate', Icons.favorite_border_rounded, Colors.pink),
                      _dataTypeRow('Sleep Duration', Icons.bedtime_outlined, Colors.indigo),
                      _dataTypeRow('Calories Burned', Icons.local_fire_department_outlined, Colors.orange),
                    ],
                  ),
                ).animate().fade(delay: 450.ms).slideY(begin: 0.1),

                SizedBox(height: SizeConfig.height * 0.04),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _platformCard({
    required BuildContext context,
    required IconData logo,
    required String name,
    required String description,
    required Color color,
    required bool isConnected,
  }) {
    return StatefulBuilder(
      builder: (_, setState) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
              child: Icon(logo, color: color, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(fontSize: 12, color: Colors.black45, height: 1.3)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => setState(() {}),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isConnected ? Colors.grey[100] : color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  isConnected ? 'Disconnect' : 'Connect',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isConnected ? Colors.black54 : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dataTypeRow(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: const Text('Enabled', style: TextStyle(fontSize: 11, color: AppColors.success, fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}
