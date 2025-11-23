class ComparatorLogic {
  final List<String> _goldenStandard;
  int _currentWordIndex = 0;

  // Variable untuk mencegah spam trigger (biar gak getar trus menerus pas user mikir)
  String _lastProcessedInput = "";

  ComparatorLogic(String latinText)
    : _goldenStandard = _cleanText(latinText).split(' ');

  // Fungsi pembantu bersihin teks (biar gak bingung sama tanda baca)
  static String _cleanText(String text) {
    return text.toLowerCase().replaceAll(RegExp(r'[^a-z ]'), '').trim();
  }

  // Reset otak biar gak nyangkut pas retry
  void reset() {
    _currentWordIndex = 0;
    _lastProcessedInput = "";
    print("Comparator Reset: Siap dari awal.");
  }

  void processSttOutput(String sttOutput, Function(int) onFeedback) {
    // Jangan proses kalau teks belum berubah (biar gak spam)
    if (sttOutput == _lastProcessedInput) return;
    _lastProcessedInput = sttOutput;

    if (_currentWordIndex >= _goldenStandard.length) return;

    // Pecah input user jadi list kata
    List<String> userWords = _cleanText(sttOutput).split(' ');

    // Kita cuma peduli sama kata terakhir yang diucapkan user
    // untuk dibandingkan dengan target saat ini.
    if (userWords.isNotEmpty) {
      // Ambil kata sesuai posisi index kita sekarang
      if (userWords.length > _currentWordIndex) {
        String userWord = userWords[_currentWordIndex];
        String targetWord = _goldenStandard[_currentWordIndex];

        print("Cek: User[$userWord] vs Target[$targetWord]"); // Debug

        if (userWord == targetWord) {
          // BENAR: Maju ke kata berikutnya
          _currentWordIndex++;
          print("-> Benar! Lanjut ke kata ${_currentWordIndex}");
        } else {
          // SALAH: Trigger Feedback & Jangan Maju
          // Cek biar gak trigger kalau user baru ngomong separo (misal 'bis' vs 'bismillah')
          // Kita trigger kalau panjang katanya udah mirip atau lebih
          if (userWord.length >= 2) {
            onFeedback(_currentWordIndex);
            print("-> SALAH! Trigger Feedback.");
          }
        }
      }
    }
  }

  String getCurrentTargetWord() {
    if (_currentWordIndex < _goldenStandard.length) {
      return _goldenStandard[_currentWordIndex];
    }
    return 'Selesai';
  }

  int getCurrentIndex() => _currentWordIndex;
}
