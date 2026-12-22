import 'dart:async';
import 'dart:convert';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const SafeRouteApp());
}

class SafeRouteApp extends StatelessWidget {
  const SafeRouteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeRoute AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A140E),
      ),
      home: const HomeQuoteScreen(),
    );
  }
}

// ==========================================
// 1. HOME / QUOTE SCREEN (Full Hindi + English UI)
// ==========================================
class HomeQuoteScreen extends StatefulWidget {
  const HomeQuoteScreen({super.key});

  @override
  State<HomeQuoteScreen> createState() => _HomeQuoteScreenState();
}

class _HomeQuoteScreenState extends State<HomeQuoteScreen> {
  String selectedLang = 'ENG';

  void _speakBrowser(String text, String langCode) {
    try {
      html.window.speechSynthesis?.cancel();
      final utterance = html.SpeechSynthesisUtterance(text);
      utterance.lang = langCode;
      utterance.rate = 0.95;
      utterance.volume = 1.0;
      html.window.speechSynthesis?.speak(utterance);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final bool isHin = selectedLang == 'HIN';

    return Scaffold(
      backgroundColor: const Color(0xFF0A140E),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4ADE80).withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF4ADE80), width: 1.5),
                ),
                child: const Icon(Icons.health_and_safety, size: 64, color: Color(0xFF4ADE80)),
              ),
              const SizedBox(height: 16),
              Text(
                isHin ? "सेफरूट एआई (SAFEROUTE AI)" : "SAFEROUTE AI",
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.white),
              ),
              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 480),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121814),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFD97706), width: 1.5),
                ),
                child: Text(
                  isHin
                      ? '"आज सतर्क रहें, कल सुरक्षित रहें। घर पर आपका परिवार आपका इंतज़ार कर रहा है।"'
                      : '"Alert Today, Alive Tomorrow. Your Family Is Waiting For You At Home."',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white, height: 1.5),
                ),
              ),
              const SizedBox(height: 28),

              Text(
                isHin ? "भाषा चुनें (Select Language):" : "Select Alert Language:",
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isHin ? const Color(0xFF6EE7B7) : const Color(0xFF262626),
                      foregroundColor: !isHin ? Colors.black : Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      setState(() => selectedLang = 'ENG');
                      _speakBrowser("English language selected", "en-IN");
                    },
                    child: const Text("English", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isHin ? const Color(0xFF6EE7B7) : const Color(0xFF262626),
                      foregroundColor: isHin ? Colors.black : Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      setState(() => selectedLang = 'HIN');
                      _speakBrowser("हिंदी भाषा चुनी गई है", "hi-IN");
                    },
                    child: const Text("हिंदी", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4ADE80),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      _speakBrowser(
                        isHin ? "सेफरूट सिस्टम चालू है" : "SafeRoute system active",
                        isHin ? "hi-IN" : "en-IN",
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CarHudMonitorScreen(initialLang: selectedLang),
                        ),
                      );
                    },
                    child: Text(
                      isHin ? "कार डिवाइस से कनेक्ट करें" : "CONNECT TO CAR DEVICE",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFBBF24),
                  side: const BorderSide(color: Color(0xFFD97706)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PhoneScannerScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.camera_alt, size: 18),
                label: Text(
                  isHin ? "कार फ़ोन कैमरा मोड (फ़ोन कनेक्ट करें)" : "Car Phone Camera Mode (Connect Phone)",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. PHONE CAMERA SCANNER SCREEN
// ==========================================
class PhoneScannerScreen extends StatefulWidget {
  const PhoneScannerScreen({super.key});

  @override
  State<PhoneScannerScreen> createState() => _PhoneScannerScreenState();
}

class _PhoneScannerScreenState extends State<PhoneScannerScreen> {
  final String dbUrl = "https://saferoute-ai-232e0-default-rtdb." + "asia-southeast1." + "firebasedatabase.app";
  late String videoViewId;
  late html.VideoElement _videoElement;
  html.MediaStream? _mediaStream;
  Timer? _scanTimer;

  bool isHazardDetected = false;
  String statusText = "⏳ Starting Camera...";
  String gpsText = "29.0035° N, 77.7661° E";
  double currentLat = 29.0035;
  double currentLng = 77.7661;
  int lastSentTime = 0;

  @override
  void initState() {
    super.initState();
    videoViewId = 'sr-cam-${DateTime.now().millisecondsSinceEpoch}';
    _videoElement = html.VideoElement()
      ..autoplay = true
      ..muted = true
      ..setAttribute('playsinline', 'true')
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.objectFit = 'cover';

    ui_web.platformViewRegistry.registerViewFactory(videoViewId, (int viewId) => _videoElement);
    _initGps();
    _initCameraAndAI();
  }

  void _initGps() {
    try {
      html.window.navigator.geolocation?.watchPosition().listen((pos) {
        if (pos.coords != null) {
          currentLat = pos.coords!.latitude?.toDouble() ?? 29.0035;
          currentLng = pos.coords!.longitude?.toDouble() ?? 77.7661;
          if (mounted) {
            setState(() {
              gpsText = "${currentLat.toStringAsFixed(4)}° N, ${currentLng.toStringAsFixed(4)}° E";
            });
          }
        }
      });
    } catch (_) {}
  }

  Future<void> _initCameraAndAI() async {
    try {
      final stream = await html.window.navigator.mediaDevices?.getUserMedia({
        'video': {'facingMode': 'environment'},
        'audio': false,
      });
      if (stream != null) {
        _mediaStream = stream;
        _videoElement.srcObject = stream;
        await _videoElement.play();
      }
    } catch (e) {
      if (mounted) setState(() => statusText = "⚠️ Camera Error: $e");
      return;
    }

    if (mounted) setState(() => statusText = "⏳ Starting AI Model...");

    _scanTimer = Timer.periodic(const Duration(milliseconds: 900), (_) {
      final ds = html.document.body?.dataset;
      if (ds == null) return;

      final st = ds['srStatus'] ?? '';
      if (st.startsWith('ERR:')) {
        if (mounted) setState(() => statusText = "❌ $st");
        return;
      }
      if (st != 'READY') {
        if (mounted && st.isNotEmpty) setState(() => statusText = "⏳ $st");
        return;
      }

      final cls = ds['srClass'] ?? '';
      final prob = double.tryParse(ds['srProb'] ?? '0') ?? 0.0;
      if (cls.isEmpty) {
        if (mounted) setState(() => statusText = "🤖 AI Active! Point camera at road...");
        return;
      }

      final int pct = (prob * 100).round();
      final String low = cls.toLowerCase();
      final bool isSafe = low.contains('normal') || low.contains('clear') || low.contains('safe') || low.contains('road');

      if (prob > 0.78 && !isSafe) {
        final int nowMs = DateTime.now().millisecondsSinceEpoch;
        if (nowMs - lastSentTime > 2500) {
          lastSentTime = nowMs;
          final canvas = html.CanvasElement(width: 320, height: 240);
          canvas.context2D.drawImageScaled(_videoElement, 0, 0, 320, 240);
          final String photoData = canvas.toDataUrl('image/jpeg', 0.6);
          _sendHazardToFirebase(cls, currentLat, currentLng, photoData);
        }
        if (mounted) {
          setState(() {
            isHazardDetected = true;
            statusText = "🚨 ALERT: $cls DETECTED! ($pct%)\n📡 Sent to Laptop!";
          });
        }
      } else {
        if (mounted) {
          setState(() {
            isHazardDetected = false;
            statusText = "✅ Monitoring Road: $cls ($pct%)";
          });
        }
      }
    });
  }

  Future<void> _sendHazardToFirebase(String hazard, double lat, double lng, String photo) async {
    final now = DateTime.now();
    final payload = {
      "hazard": hazard,
      "lat": lat,
      "lng": lng,
      "photo": photo,
      "timestamp": now.millisecondsSinceEpoch,
      "time": "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}",
    };
    await http.put(Uri.parse("$dbUrl/live_alert.json"), body: jsonEncode(payload));
    await http.post(Uri.parse("$dbUrl/hazard_logs.json"), body: jsonEncode(payload));
  }

  @override
  void dispose() {
    _scanTimer?.cancel();
    _mediaStream?.getTracks().forEach((t) => t.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isHazardDetected ? const Color(0xFFB91C1C) : const Color(0xFF0A140E),
      appBar: AppBar(
        backgroundColor: isHazardDetected ? const Color(0xFF991B1B) : const Color(0xFF0F291E),
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("📷 AI Car Dashcam Scanner", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isHazardDetected ? const Color(0xFF4ADE80) : const Color(0xFF2DD4BF),
                    width: 2.5,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: HtmlElementView(viewType: videoViewId),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: isHazardDetected ? Colors.redAccent : const Color(0xFF13382C),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF2DD4BF)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    "RED ALERT LIGHT: ${isHazardDetected ? 'ON' : 'OFF'}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              statusText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text("📍 GPS: $gpsText", style: const TextStyle(fontSize: 13, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class CarHudMonitorScreen extends StatefulWidget {
  final String initialLang;
  const CarHudMonitorScreen({super.key, required this.initialLang});

  @override
  State<CarHudMonitorScreen> createState() => _CarHudMonitorScreenState();
}

class _CarHudMonitorScreenState extends State<CarHudMonitorScreen> {
  final String dbUrl = "https://saferoute-ai-232e0-default-rtdb." + "asia-southeast1." + "firebasedatabase.app";

  late String currentLang;
  bool isRedAlert = false;
  bool isConnected = false;
  String currentHazard = "Monitoring Road (All Clear)...";
  String alertSubText = "Dashcam actively scanning road";
  String liveCoords = "29.0035, 77.7661";
  String? livePhotoBase64;
  int lastTimestamp = -1;

  Timer? _pollTimer;
  Timer? _resetTimer;
  List<Map<String, dynamic>> savedHazards = [];

  @override
  void initState() {
    super.initState();
    currentLang = widget.initialLang;
    _loadExistingHistory();
    _startRealtimeListener();
  }

  void _speakBrowser(String text) {
    try {
      html.window.speechSynthesis?.cancel();
      final utterance = html.SpeechSynthesisUtterance(text);
      utterance.lang = currentLang == 'HIN' ? 'hi-IN' : 'en-IN';
      utterance.rate = 0.95;
      utterance.volume = 1.0;
      html.window.speechSynthesis?.speak(utterance);
    } catch (_) {}
  }

  Future<void> _loadExistingHistory() async {
    try {
      final nocache = DateTime.now().millisecondsSinceEpoch;
      final res = await http.get(Uri.parse("$dbUrl/hazard_logs.json?t=$nocache"));
      if (res.statusCode == 200 && res.body != "null") {
        final Map<String, dynamic> mapData = jsonDecode(res.body);
        final List<Map<String, dynamic>> temp = [];
        mapData.forEach((key, value) {
          if (value is Map) temp.add(Map<String, dynamic>.from(value));
        });
        temp.sort((a, b) => (b['timestamp'] ?? 0).compareTo(a['timestamp'] ?? 0));
        if (mounted) setState(() => savedHazards = temp);
      }
    } catch (_) {}
  }

  void _startRealtimeListener() {
    _pollTimer = Timer.periodic(const Duration(milliseconds: 700), (_) async {
      try {
        final nocache = DateTime.now().millisecondsSinceEpoch;
        final res = await http.get(Uri.parse("$dbUrl/live_alert.json?t=$nocache"));
        if (res.statusCode == 200) {
          if (mounted && !isConnected) setState(() => isConnected = true);
          if (res.body != "null") {
            final data = jsonDecode(res.body);
            if (data is Map<String, dynamic>) {
              int ts = (data['timestamp'] is int)
                  ? data['timestamp']
                  : int.tryParse("${data['timestamp']}") ?? 0;

              if (lastTimestamp == -1) {
                lastTimestamp = ts;
                return;
              }

              if (ts > lastTimestamp) {
                lastTimestamp = ts;
                _onHazardDetected(data);
              }
            }
          }
        }
      } catch (_) {}
    });
  }

  String _translateHazardToHindi(String hazard) {
    String low = hazard.toLowerCase();
    if (low.contains("pothole")) return "सड़क पर गहरा गड्ढा";
    if (low.contains("water")) return "सड़क पर जलभराव";
    if (low.contains("construction")) return "निर्माण कार्य के कारण रास्ता बंद";
    if (low.contains("block") || low.contains("barricade")) return "रास्ता बंद";
    return hazard;
  }

  void _onHazardDetected(Map<String, dynamic> data) {
    String hazard = (data['hazard'] ?? "Road Hazard").toString();
    double lat = double.tryParse("${data['lat']}") ?? 29.0035;
    double lng = double.tryParse("${data['lng']}") ?? 77.7661;
    String timeStr = (data['time'] ?? TimeOfDay.now().format(context)).toString();
    String? photo = data['photo']?.toString();

    String hindiProblem = _translateHazardToHindi(hazard);
    String engAlert = "Alert! $hazard ahead, please slow down";
    String hinAlert = "सावधान! आगे $hindiProblem है, कृपया गाड़ी धीमी करें";
    String activeMessage = currentLang == 'HIN' ? hinAlert : engAlert;

    final newEntry = {
      "hazard": hazard,
      "lat": lat,
      "lng": lng,
      "time": timeStr,
      "timestamp": data['timestamp'] ?? DateTime.now().millisecondsSinceEpoch,
    };

    setState(() {
      isRedAlert = true;
      currentHazard = hazard.toUpperCase();
      alertSubText = activeMessage;
      liveCoords = "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
      if (photo != null && photo.startsWith("data:image")) {
        livePhotoBase64 = photo;
      }
      savedHazards.insert(0, newEntry);
    });
    _speakBrowser(activeMessage);

    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          isRedAlert = false;
          currentHazard = "Monitoring Road (All Clear)...";
          alertSubText = "Dashcam actively scanning road";
        });
      }
    });
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _resetTimer?.cancel();
    html.window.speechSynthesis?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isRedAlert ? const Color(0xFF7F1D1D) : const Color(0xFF0A140E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F291E), Color(0xFF13382C), Color(0xFF0D2626)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF2DD4BF), width: 1.5),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 12)],
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: const Icon(Icons.home, color: Colors.white, size: 22),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "🛡️ SAFEROUTE AI DASHBOARD",
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Colors.white),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isConnected ? "● Connected to Car Device" : "● Connecting to Firebase...",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isConnected ? const Color(0xFF5EEAD4) : const Color(0xFFFBBF24),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isRedAlert ? const Color(0xFFEF4444) : const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: isRedAlert ? Colors.redAccent : const Color(0xFF334155)),
                      ),
                      child: Text(
                        "CAR RED LIGHT: ${isRedAlert ? 'ON' : 'OFF'}",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                          color: isRedAlert ? Colors.white : const Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF2DD4BF).withOpacity(0.4)),
                      ),
                      child: Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: Text("🔊 Voice:", style: TextStyle(fontSize: 12, color: Color(0xFF99F6E4))),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() => currentLang = 'ENG');
                              _speakBrowser("English voice alert active");
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: currentLang == 'ENG' ? const Color(0xFF2DD4BF) : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "English",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: currentLang == 'ENG' ? const Color(0xFF042F2E) : Colors.white70,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() => currentLang = 'HIN');
                              _speakBrowser("हिंदी वॉइस अलर्ट सक्रिय है");
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: currentLang == 'HIN' ? const Color(0xFF2DD4BF) : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "हिंदी",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: currentLang == 'HIN' ? const Color(0xFF042F2E) : Colors.white70,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (isRedAlert)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF991B1B),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.redAccent, width: 2),
                  ),
                  child: Column(
                    children: [
                      Text("⚠️ $currentHazard", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(alertSubText, style: const TextStyle(fontSize: 14, color: Colors.yellowAccent)),
                    ],
                  ),
                ),

              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF112118),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF234231)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "📸 LIVE CAR CAMERA FEED",
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFFA7F3D0)),
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0D1A12),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFF2D5A40), width: 1.5),
                                ),
                                child: livePhotoBase64 != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.memory(
                                          base64Decode(livePhotoBase64!.split(',').last),
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.satellite_alt, size: 42, color: Color(0xFF6EE7B7)),
                                          SizedBox(height: 10),
                                          Text("Waiting for Hazard Snapshot...", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                                          SizedBox(height: 4),
                                          Text("Dashcam actively scanning road", style: TextStyle(fontSize: 12, color: Colors.white60)),
                                        ],
                                      ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              isRedAlert ? "🚨 Detected: $currentHazard | GPS: $liveCoords" : "Status: $currentHazard",
                              style: const TextStyle(fontSize: 13, color: Color(0xFFA7F3D0)),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF112118),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF234231)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "🗺️ LIVE HAZARD MAP & GPS PINS",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFFA7F3D0)),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEF4444),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "${savedHazards.length} Hazards",
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF16261D),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFF2D5A40)),
                                ),
                                child: savedHazards.isEmpty
                                    ? const Center(
                                        child: Text(
                                          "📍 No hazards pinned yet.\nScanning road GPS telemetry...",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: Colors.white60),
                                        ),
                                      )
                                    : ListView.builder(
                                        itemCount: savedHazards.length,
                                        itemBuilder: (context, idx) {
                                          final item = savedHazards[idx];
                                          return Container(
                                            margin: const EdgeInsets.only(bottom: 8),
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF0D1A12),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: const Color(0xFF2DD4BF).withOpacity(0.3)),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(Icons.location_on, color: Colors.redAccent, size: 20),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    "${item['hazard']}  •  GPS: ${item['lat']}, ${item['lng']}",
                                                    style: const TextStyle(fontSize: 12, color: Colors.white),
                                                  ),
                                                ),
                                                Text(
                                                  "${item['time'] ?? ''}",
                                                  style: const TextStyle(fontSize: 11, color: Color(0xFF5EEAD4)),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
