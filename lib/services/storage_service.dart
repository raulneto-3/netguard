import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:netguard/models/wifi_network.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _scanHistoryKey = 'scan_history';
  static const String _settingsKey = 'app_settings';
  static const int _maxHistoryEntries = 50;

  Future<void> saveScanResult(List<WiFiNetwork> networks) async {
    if (networks.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final history = await getScanHistory();

    // Create new scan entry
    final scanEntry = ScanHistoryEntry(
      timestamp: DateTime.now(),
      networks: networks,
      networkCount: networks.length,
    );

    // Add to beginning of list
    history.insert(0, scanEntry);

    // Keep only the most recent entries
    if (history.length > _maxHistoryEntries) {
      history.removeRange(_maxHistoryEntries, history.length);
    }

    // Save to preferences
    final jsonList = history.map((entry) => entry.toJson()).toList();
    await prefs.setString(_scanHistoryKey, jsonEncode(jsonList));
  }

  Future<List<ScanHistoryEntry>> getScanHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_scanHistoryKey);
    
    if (jsonString == null) return [];

    try {
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((json) => ScanHistoryEntry.fromJson(json))
          .toList();
    } catch (e) {
      // If parsing fails, return empty list
      return [];
    }
  }

  Future<void> clearScanHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_scanHistoryKey);
  }

  Future<AppSettings> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_settingsKey);

    if (jsonString == null) {
      return AppSettings.defaultSettings();
    }

    try {
      final json = jsonDecode(jsonString);
      return AppSettings.fromJson(json);
    } catch (e) {
      return AppSettings.defaultSettings();
    }
  }

  Future<void> saveSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }
}

class ScanHistoryEntry {
  final DateTime timestamp;
  final List<WiFiNetwork> networks;
  final int networkCount;

  ScanHistoryEntry({
    required this.timestamp,
    required this.networks,
    required this.networkCount,
  });

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Agora mesmo';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m atrás';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h atrás';
    } else {
      return '${timestamp.day}/${timestamp.month} ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }

  Map<String, dynamic> toJson() => {
    'timestamp': timestamp.toIso8601String(),
    'networks': networks.map((n) => n.toJson()).toList(),
    'networkCount': networkCount,
  };

  factory ScanHistoryEntry.fromJson(Map<String, dynamic> json) => ScanHistoryEntry(
    timestamp: DateTime.parse(json['timestamp']),
    networks: (json['networks'] as List)
        .map((n) => WiFiNetwork.fromJson(n))
        .toList(),
    networkCount: json['networkCount'],
  );
}

class AppSettings {
  final bool autoScan;
  final bool showHiddenNetworks;
  final bool vibrationFeedback;
  final int scanInterval; // in seconds

  AppSettings({
    required this.autoScan,
    required this.showHiddenNetworks,
    required this.vibrationFeedback,
    required this.scanInterval,
  });

  factory AppSettings.defaultSettings() => AppSettings(
    autoScan: false,
    showHiddenNetworks: true,
    vibrationFeedback: true,
    scanInterval: 30,
  );

  AppSettings copyWith({
    bool? autoScan,
    bool? showHiddenNetworks,
    bool? vibrationFeedback,
    int? scanInterval,
  }) => AppSettings(
    autoScan: autoScan ?? this.autoScan,
    showHiddenNetworks: showHiddenNetworks ?? this.showHiddenNetworks,
    vibrationFeedback: vibrationFeedback ?? this.vibrationFeedback,
    scanInterval: scanInterval ?? this.scanInterval,
  );

  Map<String, dynamic> toJson() => {
    'autoScan': autoScan,
    'showHiddenNetworks': showHiddenNetworks,
    'vibrationFeedback': vibrationFeedback,
    'scanInterval': scanInterval,
  };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
    autoScan: json['autoScan'] ?? false,
    showHiddenNetworks: json['showHiddenNetworks'] ?? true,
    vibrationFeedback: json['vibrationFeedback'] ?? true,
    scanInterval: json['scanInterval'] ?? 30,
  );
}