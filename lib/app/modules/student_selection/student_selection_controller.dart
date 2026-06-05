import 'package:get/get.dart';
import 'package:school_core/school_core.dart';
import '../../routes/app_pages.dart';

class StudentSelectionController extends GetxController {
  final FirebaseAuthService _authService = Get.find<FirebaseAuthService>();
  final FirestoreService _firestoreService = Get.find<FirestoreService>();

  final RxBool isLoading = true.obs;
  final RxList<Student> children = <Student>[].obs;

  @override
  void onInit() {
    super.onInit();
    // React to user profile updates dynamically
    ever(_authService.currentUser, (_) => loadChildren());
    // Load immediately if already resolved
    loadChildren();
  }

  Future<void> loadChildren() async {
    try {
      final role = _authService.userRole;
      if (role != null && role != UserRole.parent) {
        Get.offAllNamed(Routes.UNAUTHORIZED);
        return;
      }

      final parentUid = _authService.currentUser.value?.id;
      final schoolId = _authService.schoolId;
      if (parentUid == null || schoolId == null) {
        isLoading.value = _authService.isAuthenticated && _authService.currentUser.value == null;
        return;
      }

      isLoading.value = true;

      // Fetch parent document to get linked student IDs
      final parentDoc = await _firestoreService.getDocument(collection: 'parents', id: parentUid);
      if (parentDoc.exists && parentDoc.data() != null) {
        final parent = Parent.fromMap(parentDoc.data()!, parentDoc.id);

        final studentList = <Student>[];
        for (var studentId in parent.studentIds) {
          final studentDoc = await _firestoreService.getDocument(collection: 'students', id: studentId);
          if (studentDoc.exists && studentDoc.data() != null) {
            studentList.add(Student.fromMap(studentDoc.data()!, studentDoc.id));
          }
        }
        children.value = studentList;
      }
    } catch (e) {
      Get.log("Error loading children profiles: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void selectStudent(Student student) {
    // Navigate to dashboard, passing the selected student as argument
    Get.toNamed(Routes.DASHBOARD, arguments: student);
  }

  void logout() {
    _authService.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}
