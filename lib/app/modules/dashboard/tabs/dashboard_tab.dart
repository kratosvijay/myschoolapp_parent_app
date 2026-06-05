import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../dashboard_controller.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ACADEMIC section
          _buildSectionHeader('ACADEMIC'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
            children: [
              _buildGridItem(
                label: 'Homework',
                icon: Icons.book_outlined,
                bgColor: Colors.green.withValues(alpha: 0.08),
                iconColor: Colors.green.shade600,
                onTap: () => Get.toNamed('/homework'),
              ),
              _buildGridItem(
                label: 'Timetable',
                icon: Icons.calendar_month_outlined,
                bgColor: Colors.blue.withValues(alpha: 0.08),
                iconColor: Colors.blue.shade600,
                onTap: () => _showTimetableModal(context),
              ),
              _buildGridItem(
                label: 'Exam table',
                icon: Icons.assignment_outlined,
                bgColor: Colors.red.withValues(alpha: 0.08),
                iconColor: Colors.red.shade600,
                onTap: () => Get.toNamed('/exams'),
              ),
              _buildGridItem(
                label: 'Syllabus',
                icon: Icons.list_alt_outlined,
                bgColor: Colors.purple.withValues(alpha: 0.08),
                iconColor: Colors.purple.shade600,
                onTap: () => _showSyllabusModal(context),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // ADMINISTRATION section
          _buildSectionHeader('ADMINISTRATION'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
            children: [
              _buildGridItem(
                label: 'Leave request',
                icon: Icons.description_outlined,
                bgColor: Colors.orange.withValues(alpha: 0.08),
                iconColor: Colors.orange.shade700,
                onTap: () => Get.toNamed('/leaves'),
              ),
              _buildGridItem(
                label: 'Circular',
                icon: Icons.campaign_outlined,
                bgColor: Colors.pink.withValues(alpha: 0.08),
                iconColor: Colors.pink.shade600,
                onTap: () {
                  // Switch to Notices tab
                  controller.currentTabIndex.value = 2;
                },
              ),
              _buildGridItem(
                label: 'Gate pass',
                icon: Icons.output_outlined,
                bgColor: Colors.teal.withValues(alpha: 0.08),
                iconColor: Colors.teal.shade600,
                onTap: () => _showGatePassModal(context),
              ),
              _buildGridItem(
                label: 'Calendar',
                icon: Icons.date_range_outlined,
                bgColor: Colors.indigo.withValues(alpha: 0.08),
                iconColor: Colors.indigo.shade600,
                onTap: () => _showCalendarModal(context),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // FINANCE & TRANSPORT section
          _buildSectionHeader('FINANCE & TRANSPORT'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
            children: [
              _buildGridItem(
                label: 'Payments',
                icon: Icons.credit_card_outlined,
                bgColor: Colors.blue.withValues(alpha: 0.08),
                iconColor: Colors.blue.shade800,
                onTap: () => Get.toNamed('/fees'),
              ),
              _buildGridItem(
                label: 'Fee receipt',
                icon: Icons.receipt_long_outlined,
                bgColor: const Color(0xFF10B981).withValues(alpha: 0.08),
                iconColor: const Color(0xFF047857),
                onTap: () => _showReceiptModal(context),
              ),
              _buildGridItem(
                label: 'Transport',
                icon: Icons.directions_bus_filled_outlined,
                bgColor: Colors.purple.withValues(alpha: 0.08),
                iconColor: Colors.purple.shade700,
                onTap: () => Get.toNamed('/bus-tracking'),
              ),
              _buildGridItem(
                label: 'Gallery',
                icon: Icons.image_outlined,
                bgColor: const Color(0xFFF43F5E).withValues(alpha: 0.08),
                iconColor: const Color(0xFFE11D48),
                onTap: () => _showGalleryModal(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildGridItem({
    required String label,
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color displayIconColor = iconColor;
    Color displayBgColor = bgColor;

    if (isDark) {
      if (iconColor == Colors.green.shade600) {
        displayIconColor = Colors.greenAccent.shade200;
        displayBgColor = Colors.greenAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.blue.shade600) {
        displayIconColor = Colors.blueAccent.shade100;
        displayBgColor = Colors.blueAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.red.shade600) {
        displayIconColor = Colors.redAccent.shade100;
        displayBgColor = Colors.redAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.purple.shade600) {
        displayIconColor = Colors.purpleAccent.shade100;
        displayBgColor = Colors.purpleAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.orange.shade700) {
        displayIconColor = Colors.orangeAccent.shade100;
        displayBgColor = Colors.orangeAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.pink.shade600) {
        displayIconColor = Colors.pinkAccent.shade100;
        displayBgColor = Colors.pinkAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.teal.shade600) {
        displayIconColor = Colors.tealAccent.shade100;
        displayBgColor = Colors.tealAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.indigo.shade600) {
        displayIconColor = Colors.indigoAccent.shade100;
        displayBgColor = Colors.indigoAccent.withValues(alpha: 0.15);
      } else if (iconColor == Colors.blue.shade800) {
        displayIconColor = Colors.blueAccent.shade100;
        displayBgColor = Colors.blueAccent.withValues(alpha: 0.15);
      } else if (iconColor == const Color(0xFF047857)) {
        displayIconColor = const Color(0xFF34D399);
        displayBgColor = const Color(0xFF34D399).withValues(alpha: 0.15);
      } else if (iconColor == Colors.purple.shade700) {
        displayIconColor = Colors.purpleAccent.shade100;
        displayBgColor = Colors.purpleAccent.withValues(alpha: 0.15);
      } else if (iconColor == const Color(0xFFE11D48)) {
        displayIconColor = Colors.pinkAccent.shade100;
        displayBgColor = Colors.pinkAccent.withValues(alpha: 0.15);
      }
    }

    return Card(
      elevation: 0,
      color: isDark ? const Color(0xFF151B2C) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade100),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 3D Embossed Icon Container
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [
                            displayBgColor,
                            displayBgColor.withValues(alpha: 0.05),
                          ]
                        : [
                            displayBgColor,
                            displayBgColor.withValues(alpha: 0.35),
                          ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark
                        ? displayIconColor.withValues(alpha: 0.25)
                        : displayIconColor.withValues(alpha: 0.15),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isDark ? Colors.black.withValues(alpha: 0.45) : Colors.black.withValues(alpha: 0.08),
                      offset: const Offset(2, 3),
                      blurRadius: 4,
                    ),
                    BoxShadow(
                      color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.white.withValues(alpha: 0.9),
                      offset: const Offset(-1.5, -1.5),
                      blurRadius: 2,
                    ),
                  ],
                ),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Subtly offset black shadow to give the icon itself a 3D float
                      Positioned(
                        left: 1.0,
                        top: 1.0,
                        child: Icon(
                          icon,
                          color: isDark ? Colors.black.withValues(alpha: 0.5) : Colors.black.withValues(alpha: 0.12),
                          size: 24,
                        ),
                      ),
                      // Metallic vertical gradient shader overlay for the icon
                      ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return LinearGradient(
                            colors: [
                              displayIconColor,
                              isDark ? displayIconColor.withValues(alpha: 0.75) : displayIconColor.withValues(alpha: 0.8),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ).createShader(bounds);
                        },
                        child: Icon(
                          icon,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.grey.shade300 : Colors.blueGrey.shade800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- MODALS / STUBS ----------------

  void _showTimetableModal(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F172A) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Weekly Timetable',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Monday Periods schedule:', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 12),
            ...controller.todayPeriods.map((p) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('P${p.periodNumber}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text('${p.subjectId} (${p.teacherId})', style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      Text('${p.startTime} - ${p.endTime}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showSyllabusModal(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Academic Syllabus Progress'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSyllabusProgressRow('Mathematics', 0.82),
            _buildSyllabusProgressRow('Science & Biology', 0.75),
            _buildSyllabusProgressRow('English Literature', 0.90),
            _buildSyllabusProgressRow('Social Studies', 0.64),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  Widget _buildSyllabusProgressRow(String subject, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subject, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Text('${(progress * 100).toInt()}% completed', style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.grey.shade800 : Colors.grey.shade200,
            color: Colors.teal,
          ),
        ],
      ),
    );
  }

  void _showGatePassModal(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24.0),
          color: isDark ? const Color(0xFF0F172A) : Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'STUDENT SECURITY GATE PASS',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.1, color: Colors.teal),
              ),
              const SizedBox(height: 16),
              const CircleAvatar(
                radius: 32,
                backgroundColor: Colors.teal,
                child: Icon(Icons.security, size: 36, color: Colors.white),
              ),
              const SizedBox(height: 12),
              const Text('QR Code for Gate Release Check-in/out', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 20),
              // Dummy QR Code matrix representation
              Container(
                height: 140,
                width: 140,
                color: Colors.white,
                padding: const EdgeInsets.all(8),
                child: Center(
                  child: Image.network(
                    'https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=GatePass_${controller.selectedStudent.value?.admissionNumber}',
                    errorBuilder: (c, e, s) => const Icon(Icons.qr_code, size: 100, color: Colors.black87),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Child: ${controller.selectedStudent.value?.name}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCalendarModal(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Academic Calendar'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Upcoming Term Schedule:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text('• Jun 10: Parent-Teacher Association Meeting'),
            Text('• Jun 15: Term 2 Fee Payment Due Date'),
            Text('• Jul 20: 32nd Annual Day celebrations'),
            Text('• Oct 12: Half-yearly term examination starts'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  void _showReceiptModal(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Fee Receipts History'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildReceiptRow('Receipt #1024', '₹15,000', 'Paid 15 Apr 2026'),
            const Divider(),
            _buildReceiptRow('Receipt #0987', '₹18,500', 'Paid 10 Jan 2026'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('OK'))
        ],
      ),
    );
  }

  Widget _buildReceiptRow(String ref, String amt, String date) {
    return ListTile(
      leading: const Icon(Icons.check_circle, color: Colors.green),
      title: Text(ref, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      subtitle: Text(date, style: const TextStyle(fontSize: 11)),
      trailing: Text(amt, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
    );
  }

  void _showGalleryModal(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('School Event Gallery'),
        content: SizedBox(
          width: double.maxFinite,
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: List.generate(4, (index) {
              final isDarkGrid = Theme.of(context).brightness == Brightness.dark;
              return Container(
                decoration: BoxDecoration(
                  color: isDarkGrid ? const Color(0xFF1E293B) : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    Icons.photo_library_outlined,
                    color: isDarkGrid ? Colors.grey.shade600 : Colors.grey.shade400,
                    size: 36,
                  ),
                ),
              );
            }),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Close'))
        ],
      ),
    );
  }
}
