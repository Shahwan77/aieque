import 'package:aieque/controller.dart';
import 'package:aieque/utils/app_typography.dart';
import 'package:aieque/widgets/home_widgets.dart';
import 'package:aieque/widgets/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomePage extends GetView<DashboardController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xff356C8A),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: false, // 🔥 important

        title: Obx(() {
          return Row(
            children: [
              Expanded(
                child: Text(
                  authController.currentUser.value?.companyName ?? 'Dashboard',
                  style: AppTypography.appbarText,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        }),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.white,
            ),
            onPressed: () {
              print("Notification clicked");
            },
          ),
        ],
      ),

      drawer: Drawer(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Obx(() {
                      return UserAccountsDrawerHeader(
                        accountName: Text(
                          authController.currentUser.value?.fullName ?? 'User Name',
                          style: AppTypography.DrawerText,
                        ),
                        accountEmail: Text(
                          authController.currentUser.value?.email ?? 'user@email.com',
                          style: AppTypography.DrawerText,
                        ),
                        decoration: const BoxDecoration(
                          color: Color(0xff356C8A),
                        ),
                      );
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Logout'),
                    onTap: () {
                      Get.back(); // Close the drawer
                      _showLogoutDialog(authController);
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Obx(() => Text('Version: ${authController.appVersion.value}')),
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const ShimmerLoading();
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Text('Dashboard', style: AppTypography.heading1),
              SizedBox(height: 10.h),
              const DashboardSummaryCards(),
              SizedBox(height: 5.h),
              Text('Trademark Portfolio', style: AppTypography.heading1),
              SizedBox(height: 5.h),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (value) => controller.updateSearchQuery(value),
                      decoration: InputDecoration(
                        hintText: 'Search...',
                        hintStyle: const TextStyle(color: Color(0xff356C8A)),
                        prefixIcon: const Icon(Icons.search, size: 20,color: Color(0xff356C8A),),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_alt_sharp, size: 18,color: Color(0xff356C8A),),
                    label: const Text('Filter',style: TextStyle(color: Color(0xff356C8A)),),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                      minimumSize: Size(0, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              const TrademarkDataTable(),
              const Divider(),
              SizedBox(height: 10.h),
               Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(child: RenewalTrackerCard()),
                  SizedBox(width: 16.w),
                  const Expanded(child: CountrySummaryCard()),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }

  void _showLogoutDialog(AuthController authController) {
    Get.defaultDialog(
      title: "Logout Confirmation",
      titleStyle: AppTypography.heading1,
      middleText: "Are you sure you want to logout?",
      middleTextStyle: AppTypography.smallBodyText,
      backgroundColor: Colors.white,
      radius: 20,
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: 16)),
        ),
        ElevatedButton(
          onPressed: () {
            authController.logout();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff356C8A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text("Logout", style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ],
    );
  }
}
