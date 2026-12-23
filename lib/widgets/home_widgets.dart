import 'package:aieque/controller.dart';
import 'package:aieque/utils/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DashboardSummaryCards extends StatelessWidget {
  const DashboardSummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find();
    return SizedBox(
      height: 80.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          InfoCard(value: controller.dashboardData['total_trademarks']?.toString() ?? '0', label: 'Trademark'),
          SizedBox(width: 3.w),
          InfoCard(value: controller.dashboardData['pending_applications']?.toString() ?? '0', label: 'Pending'),
          SizedBox(width: 3.w),
          InfoCard(value: controller.dashboardData['approved_marks']?.toString() ?? '0', label: 'Approved'),
          SizedBox(width: 3.w),
          InfoCard(value: controller.dashboardData['renewals_due']?.toString() ?? '0', label: 'Renewals'),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String value;
  final String label;

  const InfoCard({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80.w,
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: AppTypography.cardValue),
                  SizedBox(height: 8.h),
                  Text(label, style: AppTypography.cardText),
                ],
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: CustomPaint(size: Size(20.w, 20.h), painter: CurvePainter()),
            ),
          ],
        ),
      ),
    );
  }
}

class TrademarkDataTable extends StatelessWidget {
  const TrademarkDataTable({super.key});

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'Registered':
        return Colors.green;
      case 'Under Examination':
        return Colors.orange;
      case 'Published':
        return Colors.blue;
      case 'Filed':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find();

    return Obx(() {
      if (controller.filteredTrademarks.isEmpty) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Center(
            child: Text(
              'No trademarks found',
              style: AppTypography.smallBodyText,
            ),
          ),
        );
      }
      final isTablet = MediaQuery.of(context).size.width >= 600;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: isTablet ? 31 : 20,
          horizontalMargin: isTablet ? 20 : 12,
          dataRowMinHeight: isTablet ? 50 : 42,
          dataRowMaxHeight: isTablet ? 56 : 48,
          headingRowHeight: isTablet ? 52 : 44,
          dividerThickness: 0.7,
          headingRowColor:
          MaterialStateProperty.all(Colors.grey.shade100),

          columns: const [
            DataColumn(label: Text('Trademark')),
            DataColumn(label: Text('Class')),
            DataColumn(label: Text('Country')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('Application Date')),
            DataColumn(label: Text('Renewal Date')),
          ].map((c) {
            return DataColumn(
              label: DefaultTextStyle(
                style: AppTypography.tableheadText,
                child: c.label!,
              ),
            );
          }).toList(),

          rows: controller.filteredTrademarks.map((trademark) {
            final statusColor = _getStatusColor(trademark['status']);

            return DataRow(
              cells: [
                DataCell(Text(
                  trademark['name'] ?? '',
                  style: AppTypography.smallBodyText,
                )),

                DataCell(Text(
                  trademark['class_number'] ?? '',
                  style: AppTypography.smallBodyText,
                )),

                DataCell(Text(
                  trademark['country'] ?? '',
                  style: AppTypography.smallBodyText,
                )),

                // ✅ Status Chip (compact)
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      trademark['status'] ?? '',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ),

                DataCell(Text(
                  trademark['application_date'] ?? '',
                  style: AppTypography.smallBodyText,
                )),

                DataCell(Text(
                  trademark['renewal_date'] ?? '',
                  style: AppTypography.smallBodyText,
                )),
              ],
            );
          }).toList(),
        ),
      );
    });
  }
}


class RenewalTrackerCard extends StatelessWidget {
  const RenewalTrackerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Renewal Tracker', style: AppTypography.heading1),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.4), spreadRadius: 2, blurRadius: 5, offset: const Offset(0, 3))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('3', style: AppTypography.cardValue),
                  SizedBox(width: 10.w),
                  Flexible(child: Text('Trademark Due\nfor Renewal', style: AppTypography.smallBodyText)),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  LegendItem(color: Colors.yellow.shade700, text: '90 days'),
                  LegendItem(color: Colors.orange.shade700, text: '60 days'),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [LegendItem(color: Colors.red.shade700, text: '30 days')],
              )
            ], 
          ),
        ),
      ],
    );
  }
}

class CountrySummaryCard extends StatelessWidget {
  const CountrySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find();
    return Column(
      children: [
        Text('Country-Wise Summary', style: AppTypography.heading1),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Center(
                child: Image.network(
                  'https://img.freepik.com/free-vector/clean-black-world-map-silhouette-style-template-design_1017-46154.jpg?semt=ais_hybrid&w=740&q=80',
                  fit: BoxFit.cover,
                  height: 70.h,
                  width: 280.w,
                ),
              ),
              SizedBox(height: 20.h),
              Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: controller.countrySummary.map((summary) {
                    return Text(summary['label'] ?? '', style: AppTypography.tableheadText);
                  }).toList(),
                );
              })
            ],
          ),
        ),
      ],
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const LegendItem({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 5.r, backgroundColor: color),
        SizedBox(width: 8.w),
        Text(text, style: AppTypography.smallBodyText),
      ],
    );
  }
}

class CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    path.moveTo(size.width, size.height * 0.2);
    path.quadraticBezierTo(size.width, size.height, size.width * 0.2, size.height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
