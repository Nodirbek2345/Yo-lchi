import 'package:flutter/material.dart';

/// Possible states for taxi call flow
enum TaxiStatus { idle, searching, found }

/// State management for the Home screen
class HomeProvider extends ChangeNotifier {
  // ── State ──
  TaxiStatus _status = TaxiStatus.idle;
  TaxiStatus get status => _status;

  // ── Text Controllers ──
  final pickupController = TextEditingController(text: "Mening joylashuvim");
  final destinationController = TextEditingController();

  // ── Service options
  String _selectedService = 'Ekonomi';
  String get selectedService => _selectedService;

  void selectService(String service) {
    _selectedService = service;
    notifyListeners();
  }

  double get serviceMultiplier {
    switch (_selectedService) {
      case 'Standart':
        return 1.35;
      case 'Comfort':
        return 1.65;
      case 'Xamir':
        return 2.0;
      case 'Ekonomi':
      default:
        return 1.0;
    }
  }

  int get baseFare => 9000;

  int get distanceFare {
    if (destinationController.text.trim().isEmpty) return 0;
    // Static fare model for the demo.
    return 14000;
  }

  int get estimatedPrice =>
      ((baseFare + distanceFare) * serviceMultiplier).round();

  String get routeText {
    final from = pickupController.text.trim();
    final to = destinationController.text.trim();
    if (from.isEmpty || to.isEmpty) return 'Yoʻnalish hali tanlanmagan';
    return '$from → $to';
  }

  // ── Computed Helpers ──
  bool get isSearching => _status == TaxiStatus.searching;
  bool get isFound => _status == TaxiStatus.found;

  String get buttonText {
    switch (_status) {
      case TaxiStatus.idle:
        return "🚕 Mashina chaqirish";
      case TaxiStatus.searching:
        return "⏳ Qidirilmoqda...";
      case TaxiStatus.found:
        return "🚖 Taxi topildi!";
    }
  }

  String get statusMessage {
    switch (_status) {
      case TaxiStatus.idle:
        return "Qayerga jo'naymiz? 📍";
      case TaxiStatus.searching:
        return "Haydovchi qidirilmoqda... 🔍";
      case TaxiStatus.found:
        return "Haydovchi yetib keldi! 🎉";
    }
  }

  String get subtitle {
    switch (_status) {
      case TaxiStatus.idle:
        return "Atrofda 5 ta mashina bor · $_selectedService";
      case TaxiStatus.searching:
        return "Iltimos, biroz kuting...";
      case TaxiStatus.found:
        return "Chevrolet Cobalt · 01 A 777 AA · Oq rang";
    }
  }

  // ── Actions ──
  Future<void> callTaxi() async {
    if (_status != TaxiStatus.idle) return;

    _status = TaxiStatus.searching;
    notifyListeners();

    // Simulate driver search (3 seconds)
    await Future.delayed(const Duration(seconds: 3));

    _status = TaxiStatus.found;
    notifyListeners();
  }

  void startTripTo(String destination) {
    destinationController.text = destination;
    notifyListeners();
  }

  void resetSearch() {
    _status = TaxiStatus.idle;
    destinationController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    pickupController.dispose();
    destinationController.dispose();
    super.dispose();
  }
}
