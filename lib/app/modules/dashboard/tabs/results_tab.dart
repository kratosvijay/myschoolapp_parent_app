import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../dashboard_controller.dart';

class ResultsTab extends StatelessWidget {
  const ResultsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.find<DashboardController>();

    final primaryColor = isDark ? const Color(0xFF60A5FA) : const Color(0xFF1E3A8A); // Adaptive blue
    final accentColor = isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706); // Adaptive gold

    // Available exams
    final exams = ['1st Mid Term', 'Quarterly', '2nd Mid Term'];

    return Obx(() {
      final currentChild = controller.selectedStudent.value;
      if (currentChild == null) {
        return const Center(child: Text("No child selected."));
      }

      final exam = controller.selectedExam.value;

      // Mock marks mapper for different terms to demonstrate interactivity
      List<Map<String, dynamic>> activeMarks;
      double overallPercentage;
      String overallGrade;

      if (exam == '1st Mid Term') {
        activeMarks = [
          {'subject': 'Mathematics', 'max': 100, 'marks': 84, 'grade': 'A'},
          {'subject': 'Science', 'max': 100, 'marks': 82, 'grade': 'A'},
          {'subject': 'English', 'max': 100, 'marks': 80, 'grade': 'B+'},
          {'subject': 'Social Studies', 'max': 100, 'marks': 75, 'grade': 'B'},
          {'subject': 'Tamil', 'max': 100, 'marks': 88, 'grade': 'A'},
          {'subject': 'Comp. Science', 'max': 50, 'marks': 40, 'grade': 'A'},
        ];
        overallPercentage = 81.5;
        overallGrade = 'A';
      } else if (exam == 'Quarterly') {
        activeMarks = [
          {'subject': 'Mathematics', 'max': 100, 'marks': 78, 'grade': 'B+'},
          {'subject': 'Science', 'max': 100, 'marks': 81, 'grade': 'A'},
          {'subject': 'English', 'max': 100, 'marks': 76, 'grade': 'B+'},
          {'subject': 'Social Studies', 'max': 100, 'marks': 72, 'grade': 'B'},
          {'subject': 'Tamil', 'max': 100, 'marks': 85, 'grade': 'A'},
          {'subject': 'Comp. Science', 'max': 50, 'marks': 43, 'grade': 'A'},
        ];
        overallPercentage = 79.2;
        overallGrade = 'B+';
      } else {
        // Default / 2nd Mid Term
        activeMarks = controller.subjectMarks;
        overallPercentage = 86.4;
        overallGrade = 'A';
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dropdown Selector & Title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Report Card',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Academic Session 2025-26',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: exams.contains(exam) ? exam : '2nd Mid Term',
                      icon: Icon(Icons.arrow_drop_down, color: primaryColor),
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      dropdownColor: isDark ? const Color(0xFF0F172A) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          controller.selectedExam.value = newValue;
                        }
                      },
                      items: exams.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Overview Summary Card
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
                    color: primaryColor.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSummaryItem('OVERALL SCORE', '${overallPercentage.toStringAsFixed(1)}%', Colors.white),
                  Container(width: 1.5, height: 40, color: Colors.white24),
                  _buildSummaryItem('GRADE OBTAINED', overallGrade, accentColor),
                  Container(width: 1.5, height: 40, color: Colors.white24),
                  _buildSummaryItem('RESULT STATUS', 'PASSED', Colors.greenAccent),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Score Progression Line Chart Card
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
                    const Text(
                      'Score Progression Trend',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Performance across terms in current standard',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: SizedBox(
                        height: 160,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: LineChartPainter(
                            dataPoints: const [81.5, 79.2, 86.4],
                            labels: const ['1st Mid', 'Quarterly', '2nd Mid'],
                            lineColor: primaryColor,
                            glowColor: accentColor,
                            textColor: isDark ? Colors.grey.shade400 : Colors.blueGrey.shade800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Subject-wise Marks Table Header
            const Row(
              children: [
                Icon(Icons.assignment_outlined, size: 20, color: Colors.grey),
                SizedBox(width: 8),
                Text(
                  'SUBJECT MARKS BREAKDOWN',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Subject Marks List View (Highly Refined Table Layout)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activeMarks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final markItem = activeMarks[index];
                final String subject = markItem['subject'] as String;
                final int maxMarks = markItem['max'] as int;
                final int marksObtained = markItem['marks'] as int;
                final String grade = markItem['grade'] as String;
                final double ratio = maxMarks > 0 ? marksObtained / maxMarks : 0.0;

                final Color progressColor = isDark
                    ? (ratio >= 0.85
                        ? Colors.greenAccent.shade200
                        : ratio >= 0.70
                            ? Colors.blueAccent.shade100
                            : Colors.orangeAccent.shade100)
                    : (ratio >= 0.85
                        ? Colors.green.shade600
                        : ratio >= 0.70
                            ? Colors.blue.shade600
                            : Colors.orange.shade700);

                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? const Color(0xFF334155) : Colors.grey.shade200,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  subject,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Score: $marksObtained / $maxMarks',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: progressColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: progressColor.withValues(alpha: 0.4), width: 1),
                            ),
                            child: Text(
                              grade,
                              style: TextStyle(
                                color: progressColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Custom linear progress indicator
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: ratio,
                          backgroundColor: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
                          color: progressColor,
                          minHeight: 6,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSummaryItem(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(color: valueColor, fontSize: 22, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> dataPoints;
  final List<String> labels;
  final Color lineColor;
  final Color glowColor;
  final Color textColor;

  LineChartPainter({
    required this.dataPoints,
    required this.labels,
    required this.lineColor,
    required this.glowColor,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final double width = size.width;
    final double height = size.height;
    const double paddingLeft = 40.0;
    const double paddingRight = 20.0;
    const double paddingTop = 20.0;
    const double paddingBottom = 30.0;

    final double chartWidth = width - paddingLeft - paddingRight;
    final double chartHeight = height - paddingTop - paddingBottom;

    const double minVal = 60.0; // Restrict scale focus between 60% and 100%
    const double maxVal = 100.0;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    // 1. Draw horizontal reference grid lines and Y-axis scale labels
    final gridLevels = [60.0, 80.0, 100.0];
    final gridPaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.15)
      ..strokeWidth = 1.0;

    for (var level in gridLevels) {
      double relativeY = 1.0 - ((level - minVal) / (maxVal - minVal));
      double y = paddingTop + chartHeight * relativeY;

      // Draw grid line
      canvas.drawLine(Offset(paddingLeft, y), Offset(width - paddingRight, y), gridPaint);

      // Draw Y label
      textPainter.text = TextSpan(
        text: '${level.toInt()}%',
        style: TextStyle(color: Colors.grey.shade500, fontSize: 10, fontWeight: FontWeight.w500),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(paddingLeft - textPainter.width - 8, y - textPainter.height / 2));
    }

    // 2. Map coordinates of the data points
    final List<Offset> points = [];
    final double xStep = chartWidth / (dataPoints.length - 1);

    for (int i = 0; i < dataPoints.length; i++) {
      double relativeX = i * xStep;
      double val = dataPoints[i].clamp(minVal, maxVal);
      double relativeY = 1.0 - ((val - minVal) / (maxVal - minVal));

      double px = paddingLeft + relativeX;
      double py = paddingTop + chartHeight * relativeY;
      points.add(Offset(px, py));
    }

    // 3. Draw area gradient path (fill under the line)
    if (points.isNotEmpty) {
      final fillPath = Path()
        ..moveTo(points.first.dx, paddingTop + chartHeight) // bottom left
        ..lineTo(points.first.dx, points.first.dy);

      for (int i = 1; i < points.length; i++) {
        fillPath.lineTo(points[i].dx, points[i].dy);
      }

      fillPath
        ..lineTo(points.last.dx, paddingTop + chartHeight) // bottom right
        ..close();

      final fillPaint = Paint()
        ..shader = LinearGradient(
          colors: [lineColor.withValues(alpha: 0.3), lineColor.withValues(alpha: 0.0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTRB(paddingLeft, paddingTop, width - paddingRight, height - paddingBottom))
        ..style = PaintingStyle.fill;

      canvas.drawPath(fillPath, fillPaint);
    }

    // 4. Draw connection line
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    // 5. Draw glowing nodes & value text
    final nodePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = glowColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < points.length; i++) {
      final pt = points[i];

      // Draw large transparent glow circle
      canvas.drawCircle(pt, 10.0, glowPaint);
      canvas.drawCircle(pt, 6.0, Paint()..color = glowColor.withValues(alpha: 0.4));

      // Draw solid center circle
      canvas.drawCircle(pt, 4.0, nodePaint);
      canvas.drawCircle(pt, 2.5, Paint()..color = Colors.white);

      // Draw Value label above the node
      textPainter.text = TextSpan(
        text: '${dataPoints[i]}%',
        style: TextStyle(color: lineColor, fontSize: 11, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(pt.dx - textPainter.width / 2, pt.dy - textPainter.height - 6));

      // Draw X-axis Label below the node
      textPainter.text = TextSpan(
        text: labels[i],
        style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(pt.dx - textPainter.width / 2, paddingTop + chartHeight + 8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) => true;
}
