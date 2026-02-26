import '../../domain/promo.dart';

sealed class RideHomeState {
  const RideHomeState();
}

class RideHomeLoading extends RideHomeState {
  const RideHomeLoading();
}

class RideHomeReady extends RideHomeState {
  final Promo promo;
  final int selectedTabIndex;

  // 🔽 NEW FIELDS (added safely)
  final bool isFindingDrivers;
  final List<Map<String, dynamic>> drivers;
  final String? errorMessage;

  const RideHomeReady({
    required this.promo,
    required this.selectedTabIndex,
    this.isFindingDrivers = false,
    this.drivers = const [],
    this.errorMessage,
  });

  RideHomeReady copyWith({
    Promo? promo,
    int? selectedTabIndex,
    bool? isFindingDrivers,
    List<Map<String, dynamic>>? drivers,
    String? errorMessage,
  }) {
    return RideHomeReady(
      promo: promo ?? this.promo,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isFindingDrivers: isFindingDrivers ?? this.isFindingDrivers,
      drivers: drivers ?? this.drivers,
      errorMessage: errorMessage,
    );
  }
}
