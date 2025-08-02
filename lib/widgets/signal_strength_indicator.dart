import 'package:flutter/material.dart';

class SignalStrengthIndicator extends StatelessWidget {
  final int signalStrength; // in dBm
  final double size;
  final Color? color;

  const SignalStrengthIndicator({
    super.key,
    required this.signalStrength,
    this.size = 24.0,
    this.color,
  });

  int get _signalBars {
    if (signalStrength >= -30) return 4;
    if (signalStrength >= -50) return 3;
    if (signalStrength >= -60) return 2;
    if (signalStrength >= -70) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = color ?? theme.colorScheme.primary;
    final inactiveColor = theme.colorScheme.onSurface.withValues(alpha: 0.3);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(4, (index) {
        final isActive = index < _signalBars;
        final barHeight = (index + 1) * (size / 4);
        
        return Container(
          width: size / 6,
          height: barHeight,
          margin: EdgeInsets.only(right: size / 12),
          decoration: BoxDecoration(
            color: isActive ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(1),
          ),
        );
      }),
    );
  }
}