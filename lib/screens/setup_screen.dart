import 'package:flutter/material.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  // Mode A (Visual) adalah default
  String _selectedMode = 'MODE_A';
  String _selectedSurah = 'Al-Fatihah';

  // Daftar surah sesuai yang ada di quran_data.dart
  final List<String> surahList = ['Al-Fatihah', 'Al-Ikhlas'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setup Eksperimen IMK')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Konfigurasi Tes",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // --- PILIHAN SURAH ---
            const Text("Pilih Materi Uji (Golden Standard):"),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedSurah,
                  items: surahList.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() => _selectedSurah = val!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- PILIHAN MODE FEEDBACK (INTI IMK) ---
            const Text("Pilih Mode Feedback:"),
            const SizedBox(height: 8),

            // Card untuk Mode A (Visual ONLY)
            _buildModeOption(
              value: 'MODE_A',
              title: 'Mode A: Visual Only',
              subtitle: 'Hanya Popup Toast.\nTanpa suara, tanpa getaran.',
              icon: Icons.visibility,
              color: Colors.orange.shade100,
            ),

            const SizedBox(height: 12),

            // Card untuk Mode B (Haptic ONLY)
            _buildModeOption(
              value: 'MODE_B',
              title: 'Mode B: Haptic Only',
              subtitle:
                  'Hanya Getaran (Blind Alert).\nTanpa indikator visual apapun.',
              icon: Icons.vibration,
              color: Colors.green.shade100,
            ),

            const Spacer(), // Spacer UTAMA (Mendorong tombol ke bawah)
            // --- TOMBOL MULAI ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Pindah ke layar simulasi bawa data
                  Navigator.pushNamed(
                    context,
                    '/simulation',
                    arguments: {'mode': _selectedMode, 'surah': _selectedSurah},
                  );
                },
                child: const Text(
                  "MULAI SIMULASI",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    bool isSelected = _selectedMode == value;

    return GestureDetector(
      onTap: () => setState(() => _selectedMode = value),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.teal.withOpacity(0.2), blurRadius: 8)]
              : [],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.teal),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[800]),
                  ),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.teal),
          ],
        ),
      ),
    );
  }
}
