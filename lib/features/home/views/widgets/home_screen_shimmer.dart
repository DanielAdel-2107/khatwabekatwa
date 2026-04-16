import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class HomeScreenShimmer extends StatelessWidget {
  const HomeScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          _buildHeaderShimmer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
            child: Column(
              children: [
                SizedBox(height: SizeConfig.height * 0.04),
                _buildCardShimmer(height: 250),
                SizedBox(height: SizeConfig.height * 0.04),
                _buildGridShimmer(),
                SizedBox(height: SizeConfig.height * 0.04),
                _buildCardShimmer(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderShimmer() {
    return Container(
      padding: EdgeInsets.only(
        top: SizeConfig.height * 0.08,
        left: SizeConfig.width * 0.05,
        right: SizeConfig.width * 0.05,
        bottom: SizeConfig.height * 0.04,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _shimmerBox(width: 120, height: 16),
              const SizedBox(height: 10),
              _shimmerBox(width: 180, height: 28),
            ],
          ),
          _shimmerCircle(radius: 30),
        ],
      ),
    );
  }

  Widget _buildCardShimmer({double height = 200}) {
    return _shimmerBox(width: double.infinity, height: height, radius: 24);
  }

  Widget _buildGridShimmer() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 1.4,
      ),
      itemCount: 4,
      itemBuilder: (_, __) => _shimmerBox(width: double.infinity, height: 100, radius: 24),
    );
  }

  Widget _shimmerBox({required double width, required double height, double radius = 8}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  Widget _shimmerCircle({required double radius}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
