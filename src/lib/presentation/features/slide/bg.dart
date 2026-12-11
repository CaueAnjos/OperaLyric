import 'package:flutter/material.dart';
import 'package:operalyric/domain/domain.dart';

final class Glow extends StatelessWidget {
  const Glow({
    super.key,
    required this.slide,
  });

  final Slide slide;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0,
      width: 0,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: slide.theme.accent,
            blurRadius: 300.0,
            spreadRadius: 150.0,
          ),
        ],
        shape: BoxShape.circle,
      ),
    );
  }
}

final class SlideBackGround extends StatelessWidget {
  const SlideBackGround({
    super.key,
    required this.slide,
  });

  final Slide slide;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: slide.theme.gradient,
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
          ),
          Positioned(
            top: 60,
            left: 60,
            child: Glow(slide: slide),
          ),
          Positioned(
            bottom: 60,
            right: 60,
            child: Glow(slide: slide),
          ),
        ],
      ),
    );
  }
}
