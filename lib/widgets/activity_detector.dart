import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/inactivity_provider.dart';

class ActivityDetector extends StatelessWidget {
  final Widget child;

  const ActivityDetector({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        // Detectar cualquier toque en la pantalla
        Provider.of<InactivityProvider>(context, listen: false).resetTimer();
      },
      onPointerMove: (_) {
        // Detectar movimiento del dedo
        Provider.of<InactivityProvider>(context, listen: false).resetTimer();
      },
      onPointerUp: (_) {
        // Detectar cuando se levanta el dedo
        Provider.of<InactivityProvider>(context, listen: false).resetTimer();
      },
      child: child,
    );
  }
}