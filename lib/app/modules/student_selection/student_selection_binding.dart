import 'package:get/get.dart';
import 'student_selection_controller.dart';

class StudentSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentSelectionController>(() => StudentSelectionController());
  }
}
