import 'package:flutter/material.dart';

import '../../models/trailer.dart';

class TrailerCard extends StatelessWidget {
  final Trailer trailer;
  const TrailerCard({super.key, required this.trailer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned.fill(
              child: trailer.thumbUrl != null
                  ? Image.network(
                      trailer.thumbUrl!,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: Colors.white,
                      child: const Center(child: Icon(Icons.play_circle)),
                    ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Color(0xFFFF4F5A),
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
