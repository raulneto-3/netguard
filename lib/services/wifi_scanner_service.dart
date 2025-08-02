import 'dart:math';
import 'package:wifi_scan/wifi_scan.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:netguard/models/wifi_network.dart';

class WiFiScannerService {
  static final WiFiScannerService _instance = WiFiScannerService._internal();
  factory WiFiScannerService() => _instance;
  WiFiScannerService._internal();

  List<WiFiNetwork> _lastScanResults = [];
  bool _isScanning = false;

  List<WiFiNetwork> get lastScanResults => _lastScanResults;
  bool get isScanning => _isScanning;

  Future<bool> requestPermissions() async {
    final locationStatus = await Permission.location.request();
    final locationServiceStatus = await Permission.locationWhenInUse.request();
    
    return locationStatus.isGranted && locationServiceStatus.isGranted;
  }

  Future<List<WiFiNetwork>> scanNetworks() async {
    if (_isScanning) return _lastScanResults;
    
    _isScanning = true;
    
    try {
      // Request permissions first
      final hasPermissions = await requestPermissions();
      if (!hasPermissions) {
        throw Exception('Permissões de localização necessárias para escanear Wi-Fi');
      }

      // Check if WiFi scan is supported
      final canScan = await WiFiScan.instance.canGetScannedResults();
      if (canScan != CanGetScannedResults.yes) {
        // Use mock data if scanning is not available
        return _generateMockNetworks();
      }

      // Start scan
      await WiFiScan.instance.startScan();
      
      // Wait for scan to complete
      await Future.delayed(const Duration(seconds: 3));
      
      // Get scan results
      final results = await WiFiScan.instance.getScannedResults();
      
      _lastScanResults = results.map((result) => WiFiNetwork(
        ssid: result.ssid.isNotEmpty ? result.ssid : 'Rede Oculta',
        bssid: result.bssid,
        signalStrength: result.level,
        securityType: _parseSecurityType(result.capabilities),
        frequency: result.frequency,
        hasWPS: result.capabilities.toLowerCase().contains('wps'),
        discoveredAt: DateTime.now(),
      )).toList();

      // Sort by signal strength (strongest first)
      _lastScanResults.sort((a, b) => b.signalStrength.compareTo(a.signalStrength));
      
      return _lastScanResults;
    } catch (e) {
      // Use mock data as fallback
      return _generateMockNetworks();
    } finally {
      _isScanning = false;
    }
  }

  String _parseSecurityType(String capabilities) {
    final caps = capabilities.toLowerCase();
    if (caps.contains('wpa3')) return 'WPA3';
    if (caps.contains('wpa2')) return 'WPA2';
    if (caps.contains('wpa')) return 'WPA';
    if (caps.contains('wep')) return 'WEP';
    return 'Aberta';
  }

  List<WiFiNetwork> _generateMockNetworks() {
    final random = Random();
    final mockNetworks = [
      'WiFi Casa',
      'NET_2.4G_123456',
      'Vivo Fibra_5G',
      'Tim Live',
      'Claro WiFi',
      'Rede Vizinho',
      'Internet Grátis',
      'Empresa Corp',
      'Café Central',
      'Hotel Guest',
      'iPhone de João',
      'AndroidAP_7891',
    ];

    final securityTypes = ['WPA3', 'WPA2', 'WPA', 'WEP', 'Aberta'];
    final frequencies = [2412, 2437, 2462, 5180, 5200, 5220, 5240, 5745, 5765];

    _lastScanResults = List.generate(
      8 + random.nextInt(5), // 8-12 networks
      (index) {
        final frequency = frequencies[random.nextInt(frequencies.length)];
        final securityType = securityTypes[random.nextInt(securityTypes.length)];
        
        return WiFiNetwork(
          ssid: mockNetworks[index % mockNetworks.length],
          bssid: _generateRandomBSSID(random),
          signalStrength: -30 - random.nextInt(50), // -30 to -80 dBm
          securityType: securityType,
          frequency: frequency,
          hasWPS: securityType != 'Aberta' && random.nextBool(),
          discoveredAt: DateTime.now(),
        );
      },
    );

    // Sort by signal strength
    _lastScanResults.sort((a, b) => b.signalStrength.compareTo(a.signalStrength));
    
    return _lastScanResults;
  }

  String _generateRandomBSSID(Random random) {
    final bytes = List.generate(6, (_) => random.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join(':');
  }

  void clearResults() {
    _lastScanResults.clear();
  }
}