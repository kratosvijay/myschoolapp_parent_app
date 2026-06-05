import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../dashboard_controller.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.find<DashboardController>();

    final primaryColor = isDark ? const Color(0xFF60A5FA) : const Color(0xFF1E3A8A); // Adaptive blue
    final accentColor = isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706); // Adaptive gold

    return Obx(() {
      final currentChild = controller.selectedStudent.value;
      if (currentChild == null) {
        return const Center(child: Text("No child selected."));
      }

      // Hardcode Priya Suresh details for the high-fidelity demo if name matches or fallback
      final isDemoChild = currentChild.name == 'Sarah Connor' || currentChild.name.toLowerCase().contains('priya');
      final displayName = isDemoChild ? 'Priya Suresh' : currentChild.name;
      final displaySchool = isDemoChild ? 'Springfield Public School, Chennai' : 'Greenwood Global School';
      final displayGrade = isDemoChild ? 'Grade 8' : 'Grade ${currentChild.classId}';
      final displaySection = isDemoChild ? 'Section B' : 'Section ${currentChild.sectionId}';
      final displayRoll = isDemoChild ? 'Roll No. 14' : 'Adm: ${currentChild.admissionNumber}';

      final attendancePercentage = isDemoChild ? 91.0 : controller.attendancePercentage.value;

      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student Profile Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, const Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Avatar
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: accentColor, width: 2.5),
                          color: Colors.white24,
                        ),
                        child: const Center(
                          child: Icon(Icons.person, size: 36, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Student Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              displaySchool,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Grade Chip
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: accentColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '$displayGrade – $displaySection • $displayRoll',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24, color: Colors.white24),
                  // View ID & Details Button
                  InkWell(
                    onTap: () => _showStudentIdCard(context, displayName, displayGrade, displaySection, displayRoll, displaySchool),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.badge_outlined, color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          const Text(
                            'View student ID & full details',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.7), size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // KPI Metrics Row
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Attendance',
                            style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${attendancePercentage.toStringAsFixed(0)}%',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'This term',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Class rank',
                            style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '4 / 38',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Last exam',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Monthly Attendance Bar Chart Card
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Monthly attendance',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '2025–26',
                          style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildMonthlyAttendanceChart(primaryColor),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Subject Performance Radar Chart Card
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subject performance',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Avg %',
                          style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: SizedBox(
                        width: 250,
                        height: 250,
                        child: CustomPaint(
                          painter: RadarChartPainter(
                            marks: const {
                              'Maths': 0.92,
                              'Science': 0.87,
                              'English': 0.83,
                              'Soc. St.': 0.76,
                              'Tamil': 0.91,
                              'Comp.': 0.92,
                            },
                            color: primaryColor,
                            textColor: isDark ? Colors.grey.shade400 : Colors.blueGrey.shade800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Today's Glance Section
            const Text(
              'TODAY AT A GLANCE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),

            // Timetable summary list
            if (controller.todayPeriods.isEmpty)
              _buildEmptyCard('No classes scheduled for today.')
            else
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: controller.todayPeriods.take(2).map((period) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: primaryColor.withValues(alpha: 0.1),
                          foregroundColor: primaryColor,
                          child: const Icon(Icons.schedule, size: 20),
                        ),
                        title: Text(
                          period.subjectId,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        subtitle: Text(
                          '${period.startTime} - ${period.endTime} • ${period.teacherId}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }

  Widget _buildEmptyCard(String msg) {
    return Card(
      elevation: 1,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        child: Text(msg, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
      ),
    );
  }

  // Monthly Attendance bar chart component
  Widget _buildMonthlyAttendanceChart(Color primaryColor) {
    final months = ['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov'];
    final rates = [95, 88, 92, 90, 96, 91];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(months.length, (index) {
        final percentage = rates[index];
        return Column(
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Base background column
                Container(
                  width: 32,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                // Filled column representation
                Container(
                  width: 32,
                  height: 120 * (percentage / 100),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              months[index],
              style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ],
        );
      }),
    );
  }

  // Pop-up student ID card
  void _showStudentIdCard(BuildContext context, String name, String grade, String section, String roll, String school) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF60A5FA) : const Color(0xFF1E3A8A);

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F172A) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'STUDENT ID CARD',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              // Card Details Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryColor, const Color(0xFF1E293B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      '$grade – $section',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildIdDetailField('Roll/Adm', roll.replaceAll('Roll No. ', '').replaceAll('Adm: ', '')),
                        _buildIdDetailField('Blood Group', 'O+'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildIdDetailField('Emergency', '+91 98765 43210'),
                        _buildIdDetailField('DOB', '12 May 2012'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Barcode design
              Container(
                height: 48,
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(24, (idx) {
                      final thickness = (idx % 3 == 0) ? 3.5 : (idx % 2 == 0 ? 1.0 : 2.0);
                      return Container(
                        width: thickness,
                        height: 36,
                        color: Colors.black87,
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                school,
                style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(120, 40),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildIdDetailField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// Radar/Spider Performance Custom Painter
class RadarChartPainter extends CustomPainter {
  final Map<String, double> marks;
  final Color color;
  final Color textColor;

  RadarChartPainter({required this.marks, required this.color, required this.textColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2) * 0.8;
    final keys = marks.keys.toList();
    final count = keys.length;
    final angleStep = 2 * math.pi / count;

    final linePaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.3)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final axisPaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.2)
      ..strokeWidth = 1.0;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // 1. Draw concentric hexagon backgrounds (5 layers representing 20% to 100%)
    for (int i = 1; i <= 5; i++) {
      final fractionRadius = radius * (i / 5);
      final path = Path();
      for (int j = 0; j < count; j++) {
        final angle = j * angleStep - math.pi / 2;
        final point = Offset(
          center.dx + fractionRadius * math.cos(angle),
          center.dy + fractionRadius * math.sin(angle),
        );
        if (j == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, linePaint);
    }

    // 2. Draw axes spokes & Text Labels
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (int j = 0; j < count; j++) {
      final angle = j * angleStep - math.pi / 2;
      final axisEnd = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, axisEnd, axisPaint);

      // Draw Subject Label
      textPainter.text = TextSpan(
        text: keys[j],
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      );
      textPainter.layout();

      // Position text slightly offset from the axis endpoint
      const double textOffsetDistance = 14.0;
      final labelX = center.dx + (radius + textOffsetDistance) * math.cos(angle) - textPainter.width / 2;
      final labelY = center.dy + (radius + textOffsetDistance) * math.sin(angle) - textPainter.height / 2;

      textPainter.paint(canvas, Offset(labelX, labelY));
    }

    // 3. Draw marks filled polygon
    final polyPath = Path();
    final List<Offset> points = [];

    for (int j = 0; j < count; j++) {
      final score = marks[keys[j]] ?? 0.0;
      final angle = j * angleStep - math.pi / 2;
      final point = Offset(
        center.dx + (radius * score) * math.cos(angle),
        center.dy + (radius * score) * math.sin(angle),
      );
      points.add(point);

      if (j == 0) {
        polyPath.moveTo(point.dx, point.dy);
      } else {
        polyPath.lineTo(point.dx, point.dy);
      }
    }
    polyPath.close();

    canvas.drawPath(polyPath, fillPaint);
    canvas.drawPath(polyPath, borderPaint);

    // 4. Draw points circular handles
    for (var point in points) {
      canvas.drawCircle(point, 4.0, pointPaint);
      canvas.drawCircle(point, 2.5, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
