import 'package:flutter/material.dart';
import 'package:hafizh_learning_buddy/logic/stt_service.dart';
import 'package:hafizh_learning_buddy/logic/comparator.dart';
import '../data/quran_data.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:vibration/vibration.dart';
import 'package:permission_handler/permission_handler.dart';

class SimulationScreen extends StatefulWidget {
  const SimulationScreen({super.key});

  @override
  State<SimulationScreen> createState() => _SimulationScreenState();
}

class _SimulationScreenState extends State<SimulationScreen> {
  late String mode;
  late String surahName;
  List<Map<String, String>> verses = [];

  bool isRecording = false;
  String sttTranscript = '';

  final SttService _sttService = SttService();
  ComparatorLogic? _comparator;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    mode = args['mode'];
    surahName = args['surah'];
    verses = quranData[surahName] ?? [];

    final fullLatinText = verses.map((v) => v['latin']!).join(' ');
    _comparator = ComparatorLogic(fullLatinText);

    // Init STT dengan Listener Status biar tombol sinkron
    _sttService.initialize(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          setState(() => isRecording = false); // Matikan tombol otomatis
        }
      },
    );
  }

  void _triggerFeedback(int wordIndex) {
    if (mode == 'MODE_A') {
      // Mode Visual
      Fluttertoast.showToast(
        msg: "SALAH! ULANGI.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 20.0,
      );
    } else {
      // Mode Haptic
      Vibration.vibrate(duration: 300);
    }
  }

  Future<void> _toggleRecording() async {
    if (isRecording) {
      // Matikan Manual
      await _sttService.stopListening();
      setState(() => isRecording = false);
    } else {
      // Nyalakan Manual
      var status = await Permission.microphone.request();
      if (status.isGranted) {
        // RESET LOGIC SEBELUM MULAI (Biar gak nyangkut di error lama)
        setState(() {
          sttTranscript = "";
          isRecording = true;
        });
        _comparator?.reset(); // <--- INI PENTING BIAR GAK NYANGKUT

        await _sttService.startListening((newText) {
          setState(() {
            sttTranscript = newText;
            // Kirim ke otak pembanding
            _comparator!.processSttOutput(sttTranscript, _triggerFeedback);
          });
        });
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Izin mikrofon wajib!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // BARIS YANG BIKIN WARNING SUDAH DIHAPUS DI SINI

    return Scaffold(
      appBar: AppBar(
        title: Text('Tes: $surahName'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                mode == 'MODE_A' ? 'VISUAL' : 'HAPTIC',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Debugging: Liat apa yang didenger HP
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            color: Colors.grey[200],
            child: Text(
              "Input: $sttTranscript",
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: verses.length,
              itemBuilder: (context, index) {
                final verse = verses[index];
                // Logic tampilan teks biasa

                return Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        verse['arabic']!,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        verse['latin']!,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Tombol Mic
          GestureDetector(
            onTap: _toggleRecording,
            child: Container(
              margin: const EdgeInsets.all(20),
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                // Warna berubah real-time sesuai status isRecording
                color: isRecording ? Colors.red : Colors.teal,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
              ),
              child: Icon(
                isRecording ? Icons.stop : Icons.mic,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
