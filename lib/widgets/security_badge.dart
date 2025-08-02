import 'package:flutter/material.dart';
import 'package:netguard/models/wifi_network.dart';
import 'package:netguard/theme.dart';

class SecurityBadge extends StatelessWidget {
  final SecurityLevel securityLevel;
  final String? customText;
  final bool showIcon;
  final bool compact;

  const SecurityBadge({
    super.key,
    required this.securityLevel,
    this.customText,
    this.showIcon = true,
    this.compact = false,
  });

  Color _getSecurityColor(BuildContext context, SecurityLevel level) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    switch (level) {
      case SecurityLevel.low:
        return isDark ? DarkModeColors.securityLow : LightModeColors.securityLow;
      case SecurityLevel.medium:
        return isDark ? DarkModeColors.securityMedium : LightModeColors.securityMedium;
      case SecurityLevel.high:
        return isDark ? DarkModeColors.securityHigh : LightModeColors.securityHigh;
      case SecurityLevel.critical:
        return isDark ? DarkModeColors.securityCritical : LightModeColors.securityCritical;
    }
  }

  IconData _getSecurityIcon(SecurityLevel level) {
    switch (level) {
      case SecurityLevel.low:
        return Icons.shield;
      case SecurityLevel.medium:
        return Icons.warning_amber;
      case SecurityLevel.high:
        return Icons.error_outline;
      case SecurityLevel.critical:
        return Icons.dangerous;
    }
  }

  String _getSecurityText(SecurityLevel level) {
    if (customText != null) return customText!;
    
    switch (level) {
      case SecurityLevel.low:
        return 'Seguro';
      case SecurityLevel.medium:
        return 'Moderado';
      case SecurityLevel.high:
        return 'Alto Risco';
      case SecurityLevel.critical:
        return 'Crítico';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _getSecurityColor(context, securityLevel);
    final text = _getSecurityText(securityLevel);
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(
              _getSecurityIcon(securityLevel),
              size: compact ? 14 : 16,
              color: color,
            ),
            SizedBox(width: compact ? 4 : 6),
          ],
          Text(
            text,
            style: (compact ? theme.textTheme.labelSmall : theme.textTheme.labelMedium)?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}