import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildShimmerBox(height: 30.h, width: 200.w),
            SizedBox(height: 20.h),
            SizedBox(
              height: 120.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: _buildShimmerBox(height: 120.h, width: 120.w),
                  );
                },
              ),
            ),
            SizedBox(height: 30.h),
            _buildShimmerBox(height: 25.h, width: 250.w),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(child: _buildShimmerBox(height: 50.h)),
                SizedBox(width: 16.w),
                _buildShimmerBox(height: 50.h, width: 100.w),
              ],
            ),
            SizedBox(height: 20.h),
            _buildShimmerBox(height: 200.h, width: double.infinity),
            SizedBox(height: 30.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildShimmerBox(height: 200.h)),
                SizedBox(width: 16.w),
                Expanded(child: _buildShimmerBox(height: 200.h)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerBox({required double height, double? width}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
    );
  }
}
