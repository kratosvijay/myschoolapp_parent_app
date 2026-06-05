import 'dart:async';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:school_core/school_core.dart';

class BusTrackingController extends GetxController {
  final FirebaseAuthService _authService = Get.find<FirebaseAuthService>();
  final FirestoreService _firestoreService = Get.find<FirestoreService>();

  final RxBool isLoading = true.obs;
  final Rxn<Vehicle> vehicle = Rxn<Vehicle>();
  final Rxn<VehicleLocation> liveLocation = Rxn<VehicleLocation>();
  final RxString eta = "Calculating...".obs;

  StreamSubscription? _locationSubscription;

  @override
  void onInit() {
    super.onInit();
    loadVehicleDetails();
  }

  @override
  void onClose() {
    _locationSubscription?.cancel();
    super.onClose();
  }

  Future<void> loadVehicleDetails() async {
    final schoolId = _authService.schoolId;
    if (schoolId == null) {
      isLoading.value = false;
      return;
    }

    try {
      isLoading.value = true;
      // In production, we find which bus the logged-in parent's child is allocated to.
      // We search 'vehicles' for allocating conditions or query.
      // We will perform a search or query. Let's look for vehicles:
      final vehiclesSnap = await FirebaseFirestore.instance
          .collection('vehicles')
          .where('schoolId', isEqualTo: schoolId)
          .limit(1)
          .get();

      if (vehiclesSnap.docs.isNotEmpty) {
        final veh = Vehicle.fromMap(vehiclesSnap.docs.first.data(), vehiclesSnap.docs.first.id);
        vehicle.value = veh;
        _startStreamingLocation(veh.id);
      } else {
        // Mock fallback vehicle details if not exists
        final mockVeh = Vehicle(
          id: 'bus_route_12',
          schoolId: schoolId,
          vehicleNumber: 'TN-01-AX-1234',
          driverId: 'driver_bob',
          capacity: 40,
          routeId: 'Route 12 - Kovilpatti',
        );
        vehicle.value = mockVeh;
        _startStreamingLocation(mockVeh.id);
      }
    } catch (e) {
      Get.log("Error loading vehicle: $e");
      isLoading.value = false;
    }
  }

  void _startStreamingLocation(String vehicleId) {
    _locationSubscription?.cancel();
    
    // Listen to firestore stream for changes
    _locationSubscription = _firestoreService
        .streamDocument(collection: 'vehicle_locations', id: vehicleId)
        .listen((doc) {
          isLoading.value = false;
          if (doc.exists && doc.data() != null) {
            final loc = VehicleLocation.fromMap(doc.data()!, doc.id);
            liveLocation.value = loc;
            
            // Recalculate ETA (mock calculation)
            if (loc.isActive) {
              eta.value = "12 mins";
            } else {
              eta.value = "Bus Inactive";
            }
          } else {
            // Mock dynamic path simulation if document doesn't exist yet
            _simulateMockMovement(vehicleId);
          }
        }, onError: (e) {
          Get.log("Error streaming location: $e");
          isLoading.value = false;
        });
  }

  // Fallback simulator to show active movement on the map for demonstration
  Timer? _simulationTimer;
  double _simLat = 13.0827; // Chennai defaults
  double _simLng = 80.2707;
  int _simStep = 0;

  void _simulateMockMovement(String vehicleId) {
    _simulationTimer?.cancel();
    isLoading.value = false;

    // Default static position
    liveLocation.value = VehicleLocation(
      id: vehicleId,
      schoolId: _authService.schoolId ?? '',
      latitude: _simLat,
      longitude: _simLng,
      bearing: 45.0,
      speed: 25.0,
      isActive: true,
      lastUpdated: DateTime.now(),
    );
    eta.value = "15 mins";

    // Update location coordinate points on a slow timer
    _simulationTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      _simStep++;
      _simLat += 0.0005; // Move north-east slowly
      _simLng += 0.0005;
      
      liveLocation.value = VehicleLocation(
        id: vehicleId,
        schoolId: _authService.schoolId ?? '',
        latitude: _simLat,
        longitude: _simLng,
        bearing: 45.0,
        speed: 35.0,
        isActive: true,
        lastUpdated: DateTime.now(),
      );
      
      int remMinutes = 15 - _simStep;
      if (remMinutes <= 0) {
        eta.value = "Arrived at pickup point";
        timer.cancel();
      } else {
        eta.value = "$remMinutes mins";
      }
    });
  }
}
