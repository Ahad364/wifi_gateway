import 'package:flutter/material.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WiFi Gateway',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GatewayPage(),
    );
  }
}

class GatewayPage extends StatefulWidget {
  const GatewayPage({super.key});
  @override
  State<GatewayPage> createState() => _GatewayPageState();
}

class _GatewayPageState extends State<GatewayPage> {
  final _info = NetworkInfo();
  String _gateway = 'লোড হচ্ছে...';
  String _ip = '-';
  String _ssid = '-';
  String _bssid = '-';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await Permission.location.request();
    final gw = await _info.getWifiGatewayIP() ?? 'পাওয়া যায়নি';
    final ip = await _info.getWifiIP() ?? 'পাওয়া যায়নি';
    final ssid = await _info.getWifiName() ?? 'পাওয়া যায়নি';
    final bssid = await _info.getWifiBSSID() ?? 'পাওয়া যায়নি';
    if (!mounted) return;
    setState(() {
      _gateway = gw;
      _ip = ip;
      _ssid = ssid;
      _bssid = bssid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WiFi Gateway')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _row('Gateway', _gateway),
            _row('Device IP', _ip),
            _row('WiFi নাম (SSID)', _ssid),
            _row('BSSID', _bssid),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _load,
              child: const Text('আবার চেক করুন'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text('$label: $value', style: const TextStyle(fontSize: 18)),
    );
  }
}
