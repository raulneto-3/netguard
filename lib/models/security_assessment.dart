import 'package:netguard/models/wifi_network.dart';

class SecurityAssessment {
  final WiFiNetwork network;
  final List<SecurityVulnerability> vulnerabilities;
  final List<String> recommendations;
  final SecurityLevel overallRisk;

  SecurityAssessment({
    required this.network,
    required this.vulnerabilities,
    required this.recommendations,
    required this.overallRisk,
  });

  factory SecurityAssessment.analyze(WiFiNetwork network) {
    final vulnerabilities = <SecurityVulnerability>[];
    final recommendations = <String>[];

    // Analyze open networks
    if (network.securityType.toLowerCase().contains('open')) {
      vulnerabilities.add(SecurityVulnerability.openNetwork);
      recommendations.add('Evite redes abertas para dados sensíveis');
    }

    // Analyze WPS
    if (network.hasWPS) {
      vulnerabilities.add(SecurityVulnerability.wpsEnabled);
      recommendations.add('WPS pode ser vulnerável a ataques de força bruta');
    }

    // Analyze encryption type
    if (network.securityType.toLowerCase().contains('wep')) {
      vulnerabilities.add(SecurityVulnerability.weakEncryption);
      recommendations.add('WEP é facilmente quebrado, use WPA2/WPA3');
    }

    // Analyze signal strength for security implications
    if (network.signalStrength >= -30) {
      recommendations.add('Sinal forte pode indicar proximidade excessiva');
    }

    // Default recommendations
    if (recommendations.isEmpty) {
      recommendations.add('Esta rede parece segura para uso');
    }

    return SecurityAssessment(
      network: network,
      vulnerabilities: vulnerabilities,
      recommendations: recommendations,
      overallRisk: network.securityLevel,
    );
  }

  String get riskLabel {
    switch (overallRisk) {
      case SecurityLevel.low:
        return 'Baixo Risco';
      case SecurityLevel.medium:
        return 'Risco Médio';
      case SecurityLevel.high:
        return 'Alto Risco';
      case SecurityLevel.critical:
        return 'Risco Crítico';
    }
  }

  String get riskEmoji {
    switch (overallRisk) {
      case SecurityLevel.low:
        return '🟢';
      case SecurityLevel.medium:
        return '🟡';
      case SecurityLevel.high:
        return '🟠';
      case SecurityLevel.critical:
        return '🔴';
    }
  }
}

enum SecurityVulnerability {
  openNetwork,
  wpsEnabled,
  weakEncryption,
  weakSignal,
}