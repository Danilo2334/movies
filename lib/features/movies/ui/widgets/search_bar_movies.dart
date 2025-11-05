import 'package:flutter/material.dart';

class MoviesSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  const MoviesSearchBar({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle: const TextStyle(
          color: Color(0xFFB7BCCE),
          fontWeight: FontWeight.w500,
        ),
        prefixIcon: null,
        suffixIconConstraints: const BoxConstraints(
          minHeight: 40,
          minWidth: 40,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF4F5A),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.search,
              size: 18,
              color: Colors.white,
            ),
          ),
        ),
        filled: true,
        fillColor: const Color(0xFFF4F5FA),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 0,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
