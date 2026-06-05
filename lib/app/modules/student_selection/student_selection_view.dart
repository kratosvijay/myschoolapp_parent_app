import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'student_selection_controller.dart';

class StudentSelectionView extends GetView<StudentSelectionController> {
  const StudentSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const skyBlueAccent = Color(0xFF0EA5E9);
    const lavenderAccent = Color(0xFF8B5CF6);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Student Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_medium),
            onPressed: () => Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.children.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.child_care, size: 80, color: Colors.grey.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'No Linked Students Found',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your parent account has no linked student profiles. Please contact the school administrative desk to add your child\'s details.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: Get.isDarkMode
                  ? [theme.scaffoldBackgroundColor, theme.scaffoldBackgroundColor]
                  : [const Color(0xFFF0F9FF), const Color(0xFFFAF5FF)], // Subtle sky blue to lavender tint
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
            itemCount: controller.children.length,
            itemBuilder: (context, index) {
              final student = controller.children[index];

              return InkWell(
                onTap: () => controller.selectStudent(student),
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color ?? (Get.isDarkMode ? const Color(0xFF151B2C) : Colors.white),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Get.isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                      width: 1.5,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      // Child Avatar
                      Container(
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [skyBlueAccent, lavenderAccent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Child Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Class: ${student.classId}  •  Section: ${student.sectionId}',
                              style: TextStyle(
                                color: Get.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Admission No: ${student.admissionNumber}',
                              style: TextStyle(
                                color: Get.isDarkMode ? Colors.grey[500] : Colors.grey[500],
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Navigation Arrow Indicator
                      Icon(
                        Icons.chevron_right,
                        color: theme.colorScheme.primary,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
