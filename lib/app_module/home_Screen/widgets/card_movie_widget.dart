import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final String imgUrl;
  final VoidCallback onPressed;

  const MovieCard({super.key, required this.imgUrl, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,

      margin: EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(imgUrl, fit: BoxFit.fitWidth),
      ),
    );
  }
}
