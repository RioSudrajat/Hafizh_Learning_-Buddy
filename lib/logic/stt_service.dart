import 'package:speech_to_text/speech_to_text.dart' as stt;

class SttService {
  late stt.SpeechToText _speech;
  bool _isInitialized = false;

  Future<void> initialize({Function(String)? onStatus}) async {
    _speech = stt.SpeechToText();
    try {
      _isInitialized = await _speech.initialize(
        onStatus: (status) {
          print('STT Status: $status');
          // Kirim status ke UI biar tombol bisa berubah sendiri
          if (onStatus != null) onStatus(status);
        },
        onError: (errorNotification) => print('STT Error: $errorNotification'),
      );
    } catch (e) {
      print('Gagal inisialisasi STT: $e');
    }
  }

  Future<void> startListening(Function(String) onResult) async {
    if (!_isInitialized) return;

    await _speech.listen(
      onResult: (val) {
        // Kirim teks TERBARU ke UI
        onResult(val.recognizedWords);
      },
      localeId: 'id_ID',
      listenFor: const Duration(seconds: 60),
      pauseFor: const Duration(seconds: 5), // Auto stop kalau diem 5 detik
      partialResults: true, // WAJIB TRUE biar real-time
      cancelOnError: false, // Jangan stop kalau ada error kecil
      listenMode: stt.ListenMode.dictation,
    );
  }

  Future<void> stopListening() async {
    if (_isInitialized) {
      await _speech.stop();
    }
  }
}
