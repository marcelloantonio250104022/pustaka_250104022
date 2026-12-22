import 'package:flutter/material.dart';

class KontenTerpusat extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const KontenTerpusat({super.key, required this.child, this.maxWidth = 1000});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
