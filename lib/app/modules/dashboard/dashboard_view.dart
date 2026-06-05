import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:school_core/school_core.dart';
import 'dashboard_controller.dart';
import 'tabs/home_tab.dart';
import 'tabs/dashboard_tab.dart';
import 'tabs/notices_tab.dart';
import 'tabs/results_tab.dart';
import 'tabs/feed_tab.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF60A5FA) : const Color(0xFF1E3A8A); // Bright blue in dark, deep navy in light

    return Obx(() {
      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (didPop) return;
          // If not on the first tab (Home), switch to it
          if (controller.currentTabIndex.value != 0) {
            controller.currentTabIndex.value = 0;
          } else {
            // If on the Home tab, prompt to exit
            final exitApp = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Exit App'),
                content: const Text('Do you want to exit the app?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('No'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Yes'),
                  ),
                ],
              ),
            );
            if (exitApp == true) {
              await SystemNavigator.pop();
            }
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text('app_title'.tr),
            actions: [
              // Dynamic Child swapper dropdown in the AppBar
              if (controller.children.length > 1)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: controller.selectedStudent.value?.id,
                          icon: Icon(Icons.arrow_drop_down, color: primaryColor, size: 18),
                          dropdownColor: isDark ? const Color(0xFF0F172A) : Colors.white,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          onChanged: (String? studentId) {
                            if (studentId != null) {
                              final student = controller.children.firstWhere((child) => child.id == studentId);
                              controller.changeSelectedStudent(student);
                            }
                          },
                          items: controller.children.map((child) {
                            return DropdownMenuItem<String>(
                              value: child.id,
                              child: Text(child.name.split(' ').first),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.brightness_medium),
                onPressed: () {
                  Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
                },
              ),
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Get.find<FirebaseAuthService>().signOut();
                  Get.offAllNamed('/login');
                },
              ),
            ],
          ),
          body: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.selectedStudent.value == null) {
              return const Center(child: Text("No linked student accounts found."));
            }

            return IndexedStack(
              index: controller.currentTabIndex.value,
              children: const [
                HomeTab(),
                DashboardTab(),
                NoticesTab(),
                ResultsTab(),
                FeedTab(),
              ],
            );
          }),
          bottomNavigationBar: Obx(() {
            return BottomNavigationBar(
              currentIndex: controller.currentTabIndex.value,
              onTap: (index) => controller.currentTabIndex.value = index,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: primaryColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              unselectedLabelStyle: const TextStyle(fontSize: 11),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.grid_view_outlined),
                  activeIcon: Icon(Icons.grid_view),
                  label: 'Dashboard',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.campaign_outlined),
                  activeIcon: Icon(Icons.campaign),
                  label: 'Notices',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.analytics_outlined),
                  activeIcon: Icon(Icons.analytics),
                  label: 'Results',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.newspaper_outlined),
                  activeIcon: Icon(Icons.newspaper),
                  label: 'Feed',
                ),
              ],
            );
          }),
        ),
      );
    });
  }
}

