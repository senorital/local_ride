import 'package:flutter/material.dart';

class MapPlaceholder extends StatelessWidget {
  const MapPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    // Replace this with GoogleMap/Mapbox later
    return Container(
      color: const Color(0xFFE6F4F1),
      child: Stack(
        children: [
          // “map” texture
          Positioned.fill(
            child: Opacity(
              opacity: 0.10,
              child: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/8/80/World_map_-_low_resolution.svg/1200px-World_map_-_low_resolution.svg.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Fake cars markers
          ...[
            const Offset(0.18, 0.18),
            const Offset(0.75, 0.22),
            const Offset(0.30, 0.55),
            const Offset(0.82, 0.62),
            const Offset(0.55, 0.35),
          ].map((p) {
            return Positioned(
              left: MediaQuery.of(context).size.width * p.dx,
              top: MediaQuery.of(context).size.height * p.dy,
              child: Transform.rotate(
                angle: 0.6,
                child: const Icon(Icons.directions_car,
                    size: 26, color: Colors.black87),
              ),
            );
          }),
        ],
      ),
    );
  }
}
