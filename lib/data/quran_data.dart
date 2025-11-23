// Data sederhana untuk simulasi (Golden Standard)
// Format: Map<NamaSurat, List<Ayat>>

const Map<String, List<Map<String, String>>> quranData = {
  'Al-Fatihah': [
    {
      'arabic': 'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
      'latin': 'bismillaahir rahmaanir rahiim',
    },
    {
      'arabic': 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَـٰلَمِينَ',
      'latin': 'alhamdulillaahi rabbil aalamiin',
    },
    {
      'arabic': 'ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
      'latin': 'arrahmaanir rahiim',
    },
    {
      'arabic': 'مَـٰلِكِ يَوْمِ ٱلدِّينِ',
      'latin': 'maaliki yaumiddin',
    },
    {
      'arabic': 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
      'latin': 'iyyaaka nabudu wa iyyaaka nastaiin',
    },
    {
      'arabic': 'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ',
      'latin': 'ihdinash shiraathal mustaqiim',
    },
    {
      'arabic':
          'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ',
      'latin':
          'shiraathal ladziina an amta alaihim ghairil maghdhuubi alaihim waladh dhaalliin',
    },
  ],
  'Al-Ikhlas': [
    {
      'arabic': 'قُلْ هُوَ ٱللَّهُ أَحَدٌ',
      'latin': 'qul huwallahu ahad',
    },
    {
      'arabic': 'ٱللَّهُ ٱلصَّمَدُ',
      'latin': 'allahus shamad',
    },
    {
      'arabic': 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
      'latin': 'lam yalid walam yuulad',
    },
    {
      'arabic': 'وَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌۢ',
      'latin': 'walam yakul lahu kufuwan ahad',
    },
  ],
  // Tambahkan An-Nas jika perlu
};
