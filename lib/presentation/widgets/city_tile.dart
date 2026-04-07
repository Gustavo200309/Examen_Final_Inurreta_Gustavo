import 'package:flutter/material.dart';

import '../../data/models/city.dart';

class CityTile extends StatelessWidget {
  const CityTile({
    super.key,
    required this.city,
    required this.onTap,
    required this.onFavorite,
    required this.isFavorite,
  });

  final City city;
  final VoidCallback onTap;
  final VoidCallback onFavorite;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white24),
      ),
      child: ListTile(
        title: Text(city.name, style: const TextStyle(color: Colors.white)),
        subtitle: Text(city.fullName, style: const TextStyle(color: Colors.white70)),
        trailing: IconButton(
          onPressed: onFavorite,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? const Color(0xFFFFC44D) : Colors.white70,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
