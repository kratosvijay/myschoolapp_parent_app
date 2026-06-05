import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:school_core/school_core.dart';

class DashboardController extends GetxController {
  final FirebaseAuthService _authService = Get.find<FirebaseAuthService>();
  final FirestoreService _firestoreService = Get.find<FirestoreService>();

  final RxBool isLoading = true.obs;

  // Cached data lists
  final RxList<Student> children = <Student>[].obs;
  final Rxn<Student> selectedStudent = Rxn<Student>();

  // Selected Student Metrics
  final RxDouble attendancePercentage = 0.0.obs;
  final RxList<Homework> homeworkList = <Homework>[].obs;
  final RxList<Period> todayPeriods = <Period>[].obs;
  final Rxn<Mark> examMark = Rxn<Mark>();
  final RxList<Fee> pendingFees = <Fee>[].obs;
  final RxList<Announcement> announcements = <Announcement>[].obs;

  // Tab Navigation
  final RxInt currentTabIndex = 0.obs;

  // Mock Notices / Circulars (Screenshot 3)
  final RxList<Map<String, dynamic>> noticesList = <Map<String, dynamic>>[
    {
      'type': 'Urgent',
      'title': 'Parent-Teacher Meeting — June 10',
      'content': 'All parents are requested to attend the quarterly PTM on Tuesday, June 10 between 9 AM and 1 PM. Please book your 15-minute slot via EduConnect by June 8.',
      'date': 'Jun 3, 2026',
      'sender': "Principal's Office",
      'color': 0xFFE11D48, // Rose Red
    },
    {
      'type': 'Fee reminder',
      'title': 'Term 2 fee due by June 15',
      'content': 'Parents are reminded that the Term 2 fee of ₹18,500 must be paid by June 15. A penalty of ₹200 per week will be applied for late payments. Use the Payments section.',
      'date': 'Jun 1, 2026',
      'sender': 'Accounts Department',
      'color': 0xFF0284C7, // Sky Blue
    },
    {
      'type': 'Announcement',
      'title': 'Half-yearly exam schedule released',
      'content': 'The half-yearly timetable for Grades 6–10 is now published under Dashboard → Exam Timetable. Hall tickets will be distributed on September 10, 2026.',
      'date': 'Jun 2, 2026',
      'sender': 'Exam Cell',
      'color': 0xFF10B981, // Emerald Green
    },
    {
      'type': 'Annual day',
      'title': '32nd Annual Day — July 20, 2026',
      'content': 'All parents and students are cordially invited to the Annual Day celebrations at the school auditorium. Programme begins at 5:30 PM. RSVP by July 12.',
      'date': 'Jun 1, 2026',
      'sender': "Principal's Office",
      'color': 0xFFD97706, // Amber
    },
  ].obs;

  // Mock Results Data (Screenshot 5)
  final RxString selectedExam = '2nd Mid Term'.obs;
  final RxList<Map<String, dynamic>> subjectMarks = <Map<String, dynamic>>[
    {'subject': 'Mathematics', 'max': 100, 'marks': 92, 'grade': 'A+'},
    {'subject': 'Science', 'max': 100, 'marks': 87, 'grade': 'A'},
    {'subject': 'English', 'max': 100, 'marks': 83, 'grade': 'A'},
    {'subject': 'Social Studies', 'max': 100, 'marks': 76, 'grade': 'B+'},
    {'subject': 'Tamil', 'max': 100, 'marks': 91, 'grade': 'A+'},
    {'subject': 'Comp. Science', 'max': 50, 'marks': 46, 'grade': 'A+'},
  ].obs;

  final RxList<double> scoreHistory = <double>[81.5, 79.2, 86.4].obs; // 1st Mid, Quarterly, 2nd Mid

  // Mock Feed Posts (Screenshot 4)
  final RxList<Map<String, dynamic>> feedPosts = <Map<String, dynamic>>[
    {
      'author': 'Sports Department',
      'time': '3 hours ago',
      'avatarColor': 0xFFDCFCE7, // Light Green
      'avatarIconColor': 0xFF22C55E, // Green
      'avatarIcon': 0xe58b, // Icons.run_circle_outlined or directions_run
      'text': 'Congratulations to our U-14 cricket team for winning the inter-school tournament at Nehru Stadium! Special thanks to Coach Vijay and all parents for their support.',
      'bannerColor': 0xFFFEF9C3, // Soft yellow
      'bannerIcon': 0xf424, // Icons.emoji_events
      'bannerIconColor': 0xFFCA8A04, // Gold
      'likes': 203,
      'comments': 34,
      'isLiked': false,
    },
    {
      'author': 'Music & Arts Club',
      'time': 'Yesterday',
      'avatarColor': 0xFFF3E8FF, // Light Purple
      'avatarIconColor': 0xFFA855F7, // Purple
      'avatarIcon': 0xe406, // Icons.music_note
      'text': 'Annual cultural fest rehearsals are in full swing! Students from Grades 6–10 preparing dance, music, and drama acts. Save the date — July 20 at the school auditorium.',
      'bannerColor': 0xFFE0F2FE, // Soft Blue
      'bannerIcon': 0xf00ad, // Icons.piano / music_video / album
      'bannerIconColor': 0xFF0284C7, // Blue
      'likes': 89,
      'comments': 12,
      'isLiked': false,
    },
    {
      'author': 'Science Club',
      'time': '2 days ago',
      'avatarColor': 0xFFE0F2FE, // Soft blue
      'avatarIconColor': 0xFF0EA5E9,
      'avatarIcon': 0xf33c, // Icons.science
      'text': 'The Science Exhibition was a grand success! Thanks to all parents for visiting and encouraging our young inventors with their smart automation models.',
      'bannerColor': 0xFFF0FDF4, // Soft green
      'bannerIcon': 0xf37d, // Icons.biotech
      'bannerIconColor': 0xFF16A34A,
      'likes': 142,
      'comments': 28,
      'isLiked': true,
    },
  ].obs;

  void togglePostLike(int index) {
    var post = Map<String, dynamic>.from(feedPosts[index]);
    bool isLiked = post['isLiked'] as bool;
    post['isLiked'] = !isLiked;
    post['likes'] = (post['likes'] as int) + (isLiked ? -1 : 1);
    feedPosts[index] = post;
  }

  @override
  void onInit() {
    super.onInit();
    loadParentProfile();
  }

  Future<void> loadParentProfile() async {
    try {
      isLoading.value = true;
      final parentUid = _authService.currentUser.value?.id;
      final schoolId = _authService.schoolId;
      if (parentUid == null || schoolId == null) return;

      // Fetch parent data mapping
      final parentDoc = await _firestoreService.getDocument(collection: 'parents', id: parentUid);
      if (parentDoc.exists && parentDoc.data() != null) {
        final parent = Parent.fromMap(parentDoc.data()!, parentDoc.id);

        // Fetch details of all associated studentIds
        final studentList = <Student>[];
        for (var studentId in parent.studentIds) {
          final studentDoc = await _firestoreService.getDocument(collection: 'students', id: studentId);
          if (studentDoc.exists && studentDoc.data() != null) {
            studentList.add(Student.fromMap(studentDoc.data()!, studentDoc.id));
          }
        }

        children.value = studentList;
        if (studentList.isNotEmpty) {
          final Student? argStudent = Get.arguments as Student?;
          final targetStudent = argStudent ?? studentList.first;
          selectedStudent.value = targetStudent;
          await loadStudentDetails(targetStudent);
        }
      } else {
        // Mock fallback values if parent document hasn't been created yet
        _loadMockData();
      }
    } catch (e) {
      Get.log("Error loading parent dashboard: $e");
      _loadMockData();
    } finally {
      isLoading.value = false;
    }
  }

  void _loadMockData() {
    final mockStudent = Student(
      id: 'mock_student_1',
      schoolId: 'mock_school',
      admissionNumber: 'SCH9876',
      name: 'Sarah Connor',
      classId: 'class_11',
      sectionId: 'section_A',
      parentId: _authService.currentUser.value?.id ?? 'mock_parent',
      gender: 'Female',
      dob: DateTime(2010, 5, 12),
      bloodGroup: 'O+',
      medicalInfo: {'allergies': 'Peanuts'},
      documents: [],
      timeline: [],
    );
    children.value = [mockStudent];
    selectedStudent.value = mockStudent;

    // Load mock metrics
    attendancePercentage.value = 94.6;
    homeworkList.value = [
      Homework(
        id: 'hw_1',
        schoolId: 'mock_school',
        classId: 'class_11',
        sectionId: 'section_A',
        subjectId: 'math_101',
        teacherId: 'teacher_1',
        title: 'Calculus Assignment 3',
        description: 'Complete questions 1 to 10 on page 245 of your textbooks.',
        attachments: [],
        dueDate: DateTime.now().add(const Duration(days: 2)),
        createdAt: DateTime.now(),
      )
    ];
    todayPeriods.value = [
      Period(day: 'Monday', periodNumber: 1, subjectId: 'Mathematics', teacherId: 'Mr. Stark', startTime: '08:30', endTime: '09:15'),
      Period(day: 'Monday', periodNumber: 2, subjectId: 'Physics', teacherId: 'Dr. Banner', startTime: '09:15', endTime: '10:00'),
    ];
    pendingFees.value = [
      Fee(id: 'fee_1', schoolId: 'mock_school', studentId: 'mock_student_1', category: 'Term 2 Tuition', amount: 1500.0, dueDate: DateTime.now().add(const Duration(days: 15)), status: FeeStatus.unpaid)
    ];
    announcements.value = [
      Announcement(id: 'ann_1', schoolId: 'mock_school', title: 'Sports Day Postponed', content: 'Annual Sports Day has been postponed to next Friday due to rain predictions.', targetType: AnnouncementTarget.school, targetId: '', senderId: 'principal_1', createdAt: DateTime.now().subtract(const Duration(days: 1)))
    ];
  }

  Future<void> loadStudentDetails(Student student) async {
    final schoolId = _authService.schoolId;
    if (schoolId == null) return;

    try {
      // 1. Fetch attendance percentage (number of present / total marked days)
      final attendanceSnap = await FirebaseFirestore.instance
          .collection('attendance')
          .where('schoolId', isEqualTo: schoolId)
          .where('studentId', isEqualTo: student.id)
          .get();

      if (attendanceSnap.docs.isNotEmpty) {
        int presentCount = attendanceSnap.docs
            .where((doc) => doc.data()['status'] == 'present')
            .length;
        attendancePercentage.value = (presentCount / attendanceSnap.docs.length) * 100;
      } else {
        attendancePercentage.value = 95.0; // Fallback
      }

      // 2. Fetch homework
      final homeworkSnap = await FirebaseFirestore.instance
          .collection('homework')
          .where('schoolId', isEqualTo: schoolId)
          .where('classId', isEqualTo: student.classId)
          .where('sectionId', isEqualTo: student.sectionId)
          .get();
      homeworkList.value = homeworkSnap.docs
          .map((doc) => Homework.fromMap(doc.data(), doc.id))
          .toList();

      // 3. Fetch announcements
      final announcementsSnap = await _firestoreService.getPaginated(
        collection: 'announcements',
        schoolId: schoolId,
        limit: 5,
        orderByField: 'createdAt',
        descending: true,
      );
      announcements.value = announcementsSnap.docs
          .map((doc) => Announcement.fromMap(doc.data(), doc.id))
          .toList();

      // 4. Fetch unpaid fees
      final feesSnap = await FirebaseFirestore.instance
          .collection('fees')
          .where('schoolId', isEqualTo: schoolId)
          .where('studentId', isEqualTo: student.id)
          .where('status', isNotEqualTo: 'paid')
          .get();
      pendingFees.value = feesSnap.docs
          .map((doc) => Fee.fromMap(doc.data(), doc.id))
          .toList();

      // 5. Fetch today's Periods timetable
      final todayName = _getCurrentDayName();
      final timetableSnap = await FirebaseFirestore.instance
          .collection('timetables')
          .where('schoolId', isEqualTo: schoolId)
          .where('classId', isEqualTo: student.classId)
          .where('sectionId', isEqualTo: student.sectionId)
          .limit(1)
          .get();

      if (timetableSnap.docs.isNotEmpty) {
        final timetable = Timetable.fromMap(timetableSnap.docs.first.data(), timetableSnap.docs.first.id);
        todayPeriods.value = timetable.periods.where((p) => p.day.toLowerCase() == todayName.toLowerCase()).toList();
      }

    } catch (e) {
      Get.log("Error loading child details: $e");
    }
  }

  void changeSelectedStudent(Student student) {
    selectedStudent.value = student;
    loadStudentDetails(student);
  }

  String _getCurrentDayName() {
    int dayCode = DateTime.now().weekday;
    switch (dayCode) {
      case 1: return 'Monday';
      case 2: return 'Tuesday';
      case 3: return 'Wednesday';
      case 4: return 'Thursday';
      case 5: return 'Friday';
      case 6: return 'Saturday';
      case 7: return 'Sunday';
      default: return 'Monday';
    }
  }
}
