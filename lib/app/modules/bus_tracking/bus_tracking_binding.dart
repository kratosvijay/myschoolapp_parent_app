import 'package:get/get.dart';
import 'bus_tracking_controller.dart';

class BusTrackingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BusTrackingController>(() => BusTrackingController());
  }
}
