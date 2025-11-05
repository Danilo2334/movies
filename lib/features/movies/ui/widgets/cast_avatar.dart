import 'package:flutter/material.dart';

import '../../models/movie_cast.dart';

class CastAvatar extends StatelessWidget {
  final MovieCast cast;
  const CastAvatar({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      margin: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              backgroundImage:
                  cast.avatarUrl != null ? NetworkImage(cast.avatarUrl!) : null,
              child: cast.avatarUrl == null
                  ? const Icon(
                      Icons.person,
                      color: Color(0xFF8891A5),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            cast.actorName,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C2340),
            ),
          ),
        ],
      ),
    );
  }
}
