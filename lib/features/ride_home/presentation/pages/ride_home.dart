import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/ride_home_controller.dart';
import '../state/ride_home_state.dart';
import '../widgets/map_placeholder.dart';

class RideHomePage extends ConsumerStatefulWidget {
  const RideHomePage({super.key});

  @override
  ConsumerState<RideHomePage> createState() => _RideHomePageState();
}

class _RideHomePageState extends ConsumerState<RideHomePage> {
  final _pickupCtrl = TextEditingController();
  final _dropCtrl = TextEditingController();

  @override
  void dispose() {
    _pickupCtrl.dispose();
    _dropCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(rideHomeControllerProvider);
    final controller = ref.read(rideHomeControllerProvider.notifier);

    return Scaffold(
      body: switch (state) {
        RideHomeLoading() => const Center(child: CircularProgressIndicator()),

        // ✅ capture RideHomeReady as a variable so you don't cast again & again
        RideHomeReady ready => LayoutBuilder(
            builder: (context, constraints) {
              final size = MediaQuery.of(context).size;
              final bottomInset = MediaQuery.of(context).viewInsets.bottom;
              final safeBottom = MediaQuery.of(context).padding.bottom;

              final maxPanelWidth =
                  constraints.maxWidth >= 700 ? 520.0 : constraints.maxWidth;

              final mapHeight = (size.height * 0.20).clamp(200.0, 420.0);

              const fareCardHeight = 120.0;
              final reservedBottomSpace = fareCardHeight + safeBottom + 16;

              final panelHeight = (size.height - mapHeight).clamp(260.0, 360.0);

              return Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: mapHeight,
                    child: const MapPlaceholder(),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SafeArea(
                      top: false,
                      child: Padding(
                        padding: EdgeInsets.only(
                            bottom: bottomInset > 0 ? bottomInset : 0),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: maxPanelWidth),
                          child: Container(
                            height: panelHeight,
                            width: double.infinity,
                            padding: EdgeInsets.fromLTRB(
                                16, 14, 16, reservedBottomSpace),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(18),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.10),
                                  blurRadius: 18,
                                  offset: const Offset(0, -6),
                                ),
                              ],
                            ),
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    "Book a Ride",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  const SizedBox(height: 12),

                                  TextField(
                                    controller: _pickupCtrl,
                                    textInputAction: TextInputAction.next,
                                    decoration: const InputDecoration(
                                      labelText: "Pickup",
                                      hintText: "Enter pickup location",
                                      prefixIcon: Icon(Icons.my_location),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  TextField(
                                    controller: _dropCtrl,
                                    textInputAction: TextInputAction.done,
                                    decoration: const InputDecoration(
                                      labelText: "Drop-off",
                                      hintText: "Enter destination",
                                      prefixIcon: Icon(Icons.location_on),
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  SizedBox(
                                    height: 48,
                                    child: FilledButton(
                                      onPressed: ready.isFindingDrivers
                                          ? null
                                          : () {
                                              FocusScope.of(context).unfocus();
                                              controller.findRide(
                                                pickupText: _pickupCtrl.text,
                                                dropText: _dropCtrl.text,
                                              );
                                            },
                                      child: ready.isFindingDrivers
                                          ? const SizedBox(
                                              height: 18,
                                              width: 18,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2),
                                            )
                                          : const Text("Find Ride"),
                                    ),
                                  ),

                                  // ✅ show error message (so you know if geocoding fails)
                                  if (ready.errorMessage != null) ...[
                                    const SizedBox(height: 10),
                                    Text(
                                      ready.errorMessage!,
                                      style: const TextStyle(color: Colors.red),
                                    ),
                                  ],

                                  // ✅ show success message (drivers found)
                                  if (ready.drivers.isNotEmpty) ...[
                                    const SizedBox(height: 10),
                                    Text(
                                      "Nearby drivers found: ${ready.drivers.length}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: maxPanelWidth),
                          child: SizedBox(
                            height: fareCardHeight,
                            child: Card(
                              elevation: 6,
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  children: [
                                    Icon(Icons.receipt_long,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "Fare Estimate",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            ready.drivers.isNotEmpty
                                                ? "Drivers found. Tap to continue."
                                                : "Enter locations and tap Find Ride",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
      },
    );
  }
}
