class WiFiNetwork {
  final String ssid;
  final String bssid;
  final int signalStrength; // in dBm
  final String securityType;
  final int frequency; // in MHz
  final bool hasWPS;
  final DateTime discoveredAt;

  WiFiNetwork({
    required this.ssid,
    required this.bssid,
    required this.signalStrength,
    required this.securityType,
    required this.frequency,
    required this.hasWPS,
    required this.discoveredAt,
  });

  SecurityLevel get securityLevel {
    if (securityType.toLowerCase().contains('open')) {
      return SecurityLevel.critical;
    } else if (hasWPS) {
      return SecurityLevel.high;
    } else if (securityType.toLowerCase().contains('wep')) {
      return SecurityLevel.high;
    } else if (securityType.toLowerCase().contains('wpa3')) {
      return SecurityLevel.low;
    } else if (securityType.toLowerCase().contains('wpa2')) {
      return SecurityLevel.medium;
    }
    return SecurityLevel.medium;
  }

  String get signalQuality {
    if (signalStrength >= -30) return 'Excelente';
    if (signalStrength >= -50) return 'Bom';
    if (signalStrength >= -60) return 'Regular';
    if (signalStrength >= -70) return 'Fraco';
    return 'Muito Fraco';
  }

  int get signalBars {
    if (signalStrength >= -30) return 4;
    if (signalStrength >= -50) return 3;
    if (signalStrength >= -60) return 2;
    if (signalStrength >= -70) return 1;
    return 0;
  }

  String get frequencyBand => frequency > 4000 ? '5GHz' : '2.4GHz';

  Map<String, dynamic> toJson() => {
    'ssid': ssid,
    'bssid': bssid,
    'signalStrength': signalStrength,
    'securityType': securityType,
    'frequency': frequency,
    'hasWPS': hasWPS,
    'discoveredAt': discoveredAt.toIso8601String(),
  };

  factory WiFiNetwork.fromJson(Map<String, dynamic> json) => WiFiNetwork(
    ssid: json['ssid'],
    bssid: json['bssid'],
    signalStrength: json['signalStrength'],
    securityType: json['securityType'],
    frequency: json['frequency'],
    hasWPS: json['hasWPS'],
    discoveredAt: DateTime.parse(json['discoveredAt']),
  );
}

enum SecurityLevel {
  low,
  medium,
  high,
  critical,
}