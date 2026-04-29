import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';

class Ikan extends StatefulWidget {
  const Ikan({super.key});
  @override
  State<Ikan> createState() => _IkanState();
}

class _IkanState extends State<Ikan> {
  // Database Reference matching your ESP32 Host
  final DatabaseReference _dbRef = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: "https://untitled1-1afd8-default-rtdb.asia-southeast1.firebasedatabase.app")
      .ref();

  // Status Variables (From Status/ path)
  double distance = 0.0;
  bool rain = false;
  bool ldr = false;
  bool isLedOn = false;
  bool isBuzzPlaying = false;

  // Control Variables (From Control/ path)
  String currentMode = "auto";
  bool manualLed = false;
  bool manualBuzz = false;

  // Graph Data
  List<FlSpot> distancePoints = [];
  int xCounter = 0;

  @override
  void initState() {
    super.initState();
    _activateListeners();
  }

  void _activateListeners() {
    // 1. Listen to Sensor Status (Updates from ESP32)
    _dbRef.child("Status").onValue.listen((event) {
      if (event.snapshot.value != null) {
        final data = Map<dynamic, dynamic>.from(event.snapshot.value as Map);
        setState(() {
          distance = (data['distance'] ?? 0).toDouble();
          rain = data['rain'] ?? false;
          ldr = data['ldr'] ?? false;
          isLedOn = data['ledOn'] ?? false;
          isBuzzPlaying = data['buzzerPlaying'] ?? false;

          // Update Graph
          distancePoints.add(FlSpot(xCounter.toDouble(), distance));
          xCounter++;
          if (distancePoints.length > 15) distancePoints.removeAt(0);
        });
      }
    });

    // 2. Listen to Control States (Sync with App/Hardware)
    _dbRef.child("Control").onValue.listen((event) {
      if (event.snapshot.value != null) {
        final data = Map<dynamic, dynamic>.from(event.snapshot.value as Map);
        setState(() {
          currentMode = data['mode'] ?? "auto";
          manualLed = data['led'] ?? false;
          manualBuzz = data['buzzer'] ?? false;
        });
      }
    });
  }

  void _updateFirebaseControl(String key, dynamic value) {
    HapticFeedback.mediumImpact();
    _dbRef.child("Control/$key").set(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F13),
      appBar: AppBar(
        title: const Text("Room Monitoring", style: TextStyle(letterSpacing: 2, fontSize: 16)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.greenAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- DISTANCE GRAPH ---
            _buildSectionTitle("Distance History"),
            Container(
              height: 180,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E26),
                borderRadius: BorderRadius.circular(20),
              ),
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: distancePoints,
                      isCurved: true,
                      color: Colors.greenAccent,
                      barWidth: 4,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: Colors.greenAccent.withOpacity(0.1)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),

            // --- RADAR RADIAL ---
            _statusTile("Object Distance", "${distance.toStringAsFixed(0)}cm", Icons.radar,
                distance < 50 ? Colors.redAccent : Colors.greenAccent, fullWidth: true),
            const SizedBox(height: 15),

            // --- STATUS GRID ---
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _statusTile("Weather", rain ? "RAINING" : "DRY", Icons.umbrella, rain ? Colors.blueAccent : Colors.white24),
                _statusTile("LDR Sensor", ldr ? "DARK" : "BRIGHT", Icons.wb_sunny, ldr ? Colors.orangeAccent : Colors.white24),
                _statusTile("LED", isLedOn ? "ON" : "OFF", Icons.lightbulb, isLedOn ? Colors.yellowAccent : Colors.white24),
                _statusTile("Buzzer", isBuzzPlaying ? "PLAYING" : "SILENT", Icons.music_note, isBuzzPlaying ? Colors.pinkAccent : Colors.white24),
              ],
            ),
            const SizedBox(height: 30),

            // --- MODE SELECTOR ---
            _buildSectionTitle("System Mode"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _modeButton("Auto", "auto"),
                _modeButton("Manual", "manual"),
                _modeButton("Off", "off"),
              ],
            ),
            const SizedBox(height: 25),

            // --- MANUAL CONTROLS (Only visible in Manual Mode) ---
            if (currentMode == "manual") ...[
              _buildSectionTitle("Manual Overrides"),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E26),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _manualSwitch("Manual LED", manualLed, Icons.lightbulb_outline, (v) => _updateFirebaseControl("led", v)),
                    const Divider(color: Colors.white10, height: 1),
                    _manualSwitch("Manual Buzzer", manualBuzz, Icons.volume_up, (v) => _updateFirebaseControl("buzzer", v)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _manualSwitch(String title, bool val, IconData icon, Function(bool) onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: val ? Colors.greenAccent : Colors.white24),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      value: val,
      activeColor: Colors.greenAccent,
      onChanged: onChanged,
    );
  }

  Widget _modeButton(String label, String modeKey) {
    bool isSelected = currentMode == modeKey;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected ? Colors.greenAccent : const Color(0xFF1E1E26),
            foregroundColor: isSelected ? Colors.black : Colors.white54,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () => _updateFirebaseControl("mode", modeKey),
          child: Text(label),
        ),
      ),
    );
  }

  Widget _statusTile(String label, String value, IconData icon, Color color, {bool fullWidth = false}) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E26),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12, left: 5),
        child: Text(title, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
      ),
    );
  }
}