enum SongEra {
  all,
  classic, // 1977-1989
  nineties, // 1990-1999
  twothousands, // 2000-2009
  modern, // 2010-2025
}

enum BioCategory {
  all,
  roots,
  rise,
  cinema,
  global,
  farewell,
}

class MounirSong {
  const MounirSong({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    this.youtubeId,
    this.channel,
    this.yearOverride,
    this.noteAr,
    this.noteEn,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String? youtubeId;
  final String? channel;
  final String? yearOverride;
  final String? noteAr;
  final String? noteEn;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
  String? note(bool isArabic) => isArabic ? noteAr : noteEn;

  bool get hasClip => youtubeId != null && youtubeId!.isNotEmpty;

  String? get thumbnailUrl =>
      hasClip ? 'https://i.ytimg.com/vi/$youtubeId/hqdefault.jpg' : null;

  String get youtubeWatchUrl => hasClip
      ? 'https://www.youtube.com/watch?v=$youtubeId'
      : 'https://www.youtube.com/results?search_query=${Uri.encodeQueryComponent('محمد منير $titleAr')}';

  String get youtubeEmbedUrl => hasClip
      ? 'https://www.youtube-nocookie.com/embed/$youtubeId?autoplay=1&rel=0&playsinline=1&enablejsapi=1'
      : '';

  String get youtubeMobileWatchUrl => hasClip
      ? 'https://m.youtube.com/watch?v=$youtubeId'
      : youtubeWatchUrl;
}

class MounirAlbum {
  const MounirAlbum({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.year,
    required this.era,
    required this.songs,
    this.isCollection = false,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String year;
  final SongEra era;
  final List<MounirSong> songs;
  final bool isCollection;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
}

class ClipEntry {
  const ClipEntry({required this.song, required this.album});

  final MounirSong song;
  final MounirAlbum album;

  String get displayYear => song.yearOverride ?? album.year;

  SongEra get era {
    final int? y = int.tryParse(displayYear.replaceAll(RegExp(r'[^0-9]'), ''));
    if (y == null) return album.era;
    if (y < 1990) return SongEra.classic;
    if (y < 2000) return SongEra.nineties;
    if (y < 2010) return SongEra.twothousands;
    return SongEra.modern;
  }
}

class BioChapter {
  const BioChapter({
    required this.id,
    required this.category,
    required this.periodAr,
    required this.periodEn,
    required this.titleAr,
    required this.titleEn,
    required this.summaryAr,
    required this.summaryEn,
    required this.detailsAr,
    required this.detailsEn,
  });

  final String id;
  final BioCategory category;
  final String periodAr;
  final String periodEn;
  final String titleAr;
  final String titleEn;
  final String summaryAr;
  final String summaryEn;
  final String detailsAr;
  final String detailsEn;

  String period(bool isArabic) => isArabic ? periodAr : periodEn;
  String title(bool isArabic) => isArabic ? titleAr : titleEn;
  String summary(bool isArabic) => isArabic ? summaryAr : summaryEn;
  String details(bool isArabic) => isArabic ? detailsAr : detailsEn;
}

class LifeMilestone {
  const LifeMilestone({
    required this.year,
    required this.category,
    required this.titleAr,
    required this.titleEn,
    required this.descriptionAr,
    required this.descriptionEn,
  });

  final String year;
  final BioCategory category;
  final String titleAr;
  final String titleEn;
  final String descriptionAr;
  final String descriptionEn;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
  String description(bool isArabic) => isArabic ? descriptionAr : descriptionEn;
}

const List<MounirAlbum> kMounirAlbums = <MounirAlbum>[
  // 1977
  MounirAlbum(
    id: 'alemony_eneeki',
    titleAr: 'علموني عنيكي',
    titleEn: 'Alemony Eneeki',
    year: '1977',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'alemony_eneeki_1',
        titleAr: 'علموني عنيكي',
        titleEn: 'Alemony Eneeki',
        youtubeId: 'r8ilE3-RnKY',
        channel: 'Mohamed Mounir Official',
      ),
      MounirSong(
        id: 'alemony_eneeki_2',
        titleAr: 'أمانة يا بحر',
        titleEn: 'Amana Ya Bahr',
        youtubeId: 'h4lr3izSOwU',
        channel: 'Sonar Slam!',
      ),
      MounirSong(
        id: 'alemony_eneeki_3',
        titleAr: 'دنيا رايحة',
        titleEn: 'Donya Rayha',
      ),
      MounirSong(
        id: 'alemony_eneeki_4',
        titleAr: 'يا صبية',
        titleEn: 'Ya Sabeya',
      ),
      MounirSong(
        id: 'alemony_eneeki_5',
        titleAr: 'قول للغريب',
        titleEn: 'Oul Lel Ghareeb',
      ),
      MounirSong(
        id: 'alemony_eneeki_6',
        titleAr: 'في عينيكي غربة',
        titleEn: 'Fi Enaiki Ghorba',
      ),
      MounirSong(
        id: 'alemony_eneeki_7',
        titleAr: 'يا عذاب نفسي',
        titleEn: 'Ya Azab Nafsy',
      ),
      MounirSong(
        id: 'alemony_eneeki_8',
        titleAr: 'إيه يا بلاد يا غريبة',
        titleEn: 'Eh Ya Blad Ya Ghareeba',
      ),
      MounirSong(
        id: 'alemony_eneeki_9',
        titleAr: 'ياماه',
        titleEn: 'Yammah',
      ),
      MounirSong(
        id: 'alemony_eneeki_10',
        titleAr: 'الرزق على الله',
        titleEn: 'El Rezq Ala Allah',
      ),
    ],
  ),

  // 1978
  MounirAlbum(
    id: 'bnetweled',
    titleAr: 'بنتولد',
    titleEn: 'Bnetweled (We Are Born)',
    year: '1978',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'bnetweled_1',
        titleAr: 'بنتولد',
        titleEn: 'Bnetweled',
      ),
      MounirSong(
        id: 'bnetweled_2',
        titleAr: 'أكلم القمر',
        titleEn: 'Akalem El Amar',
      ),
      MounirSong(
        id: 'bnetweled_3',
        titleAr: 'عروسة النيل',
        titleEn: 'Arouset El Nile',
      ),
      MounirSong(
        id: 'bnetweled_4',
        titleAr: 'غريبة',
        titleEn: 'Ghareeba',
      ),
      MounirSong(
        id: 'bnetweled_5',
        titleAr: 'سيلي',
        titleEn: 'Seely',
      ),
      MounirSong(
        id: 'bnetweled_6',
        titleAr: 'سؤال',
        titleEn: 'Soaal',
      ),
      MounirSong(
        id: 'bnetweled_7',
        titleAr: 'بافتح زرار قميصي',
        titleEn: 'Baftah Zorar Ameesy',
      ),
      MounirSong(
        id: 'bnetweled_8',
        titleAr: 'حلّي ضفايرك',
        titleEn: 'Hally Dafayrek',
      ),
      MounirSong(
        id: 'bnetweled_9',
        titleAr: 'سهيرة ليالي',
        titleEn: 'Saheera Layaly',
      ),
      MounirSong(
        id: 'bnetweled_10',
        titleAr: 'مدي إيدك',
        titleEn: 'Meddy Eedek',
      ),
    ],
  ),

  // 1981
  MounirAlbum(
    id: 'shababeek',
    titleAr: 'شبابيك',
    titleEn: 'Shababeek (Windows)',
    year: '1981',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'shababeek_1',
        titleAr: 'الليلة يا سمرا',
        titleEn: 'El Leila Ya Samra',
        youtubeId: 'awTBcoBRJzk',
        channel: 'Sonar Slam!',
      ),
      MounirSong(
        id: 'shababeek_2',
        titleAr: 'شبابيك',
        titleEn: 'Shababeek',
        youtubeId: 'YsOpzN9lfiE',
        channel: 'Mohamed Mounir Official',
      ),
      MounirSong(
        id: 'shababeek_3',
        titleAr: 'شجر الليمون',
        titleEn: 'Shagar El Lamoon',
        youtubeId: '8joKek5WbSw',
        channel: 'Mohamed Mounir Official',
      ),
      MounirSong(
        id: 'shababeek_4',
        titleAr: 'كريشندو',
        titleEn: 'Crescendo',
      ),
      MounirSong(
        id: 'shababeek_5',
        titleAr: 'أشكي لمين',
        titleEn: 'Ashky Lemeen',
      ),
      MounirSong(
        id: 'shababeek_6',
        titleAr: 'يا زماني',
        titleEn: 'Ya Zamany',
      ),
      MounirSong(
        id: 'shababeek_7',
        titleAr: 'ع المدينة',
        titleEn: 'Al-Madina',
      ),
      MounirSong(
        id: 'shababeek_8',
        titleAr: 'الكون كله بيدور',
        titleEn: 'El Koun Kolo Beydour',
      ),
    ],
  ),

  // 1982
  MounirAlbum(
    id: 'hadootah_masreya_ost',
    titleAr: 'حدوتة مصرية (فيلم)',
    titleEn: 'Hadootah Masreya (Film Soundtrack)',
    year: '1982',
    era: SongEra.classic,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_1',
        titleAr: 'حدوتة مصرية',
        titleEn: 'Hadootah Masreya',
        youtubeId: 'o_1rOmtuK7k',
        channel: 'Mohamed Mounir Official',
        yearOverride: '1982',
        noteAr: 'فيلم حدوتة مصرية (1982)',
        noteEn: 'An Egyptian Story Film (1982)',
      ),
      MounirSong(
        id: 'hadootah_2',
        titleAr: 'المريلة الكحلي',
        titleEn: 'El Mareela El Kohly',
        yearOverride: '1982',
      ),
      MounirSong(
        id: 'hadootah_3',
        titleAr: 'إزاي تحبي',
        titleEn: 'Ezzay Tehebby',
        yearOverride: '1982',
      ),
    ],
  ),

  // 1983
  MounirAlbum(
    id: 'etkalemy',
    titleAr: 'اتكلمي',
    titleEn: 'Etkalemy (Speak)',
    year: '1983',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'etkalemy_1',
        titleAr: 'اتكلمي',
        titleEn: 'Etkalemy',
        youtubeId: 'NS7OTtgJxXQ',
        channel: 'Sonar Slam!',
      ),
      MounirSong(
        id: 'etkalemy_2',
        titleAr: 'الطريق',
        titleEn: 'El Tareeq',
      ),
      MounirSong(
        id: 'etkalemy_3',
        titleAr: 'يا ليلة عودي تاني',
        titleEn: 'Ya Leila Oudy Tany',
      ),
      MounirSong(
        id: 'etkalemy_4',
        titleAr: 'عقد الفل والياسمين',
        titleEn: 'Oqd El Fol Wel Yasmeen',
      ),
      MounirSong(
        id: 'etkalemy_5',
        titleAr: 'باعتب عليكي',
        titleEn: 'Baateb Aleiky',
      ),
      MounirSong(
        id: 'etkalemy_6',
        titleAr: 'قمر الرحيل',
        titleEn: 'Amar El Raheel',
      ),
      MounirSong(
        id: 'etkalemy_7',
        titleAr: 'أم الضفاير',
        titleEn: 'Om El Dafayer',
      ),
      MounirSong(
        id: 'etkalemy_8',
        titleAr: 'الحقيقة والميلاد',
        titleEn: 'El Haqeeqa Wel Meelad',
      ),
      MounirSong(
        id: 'etkalemy_9',
        titleAr: 'الأوتار',
        titleEn: 'El Awtar',
      ),
      MounirSong(
        id: 'etkalemy_10',
        titleAr: 'هيلا هيلا',
        titleEn: 'Heila Heila',
      ),
    ],
  ),

  // 1986
  MounirAlbum(
    id: 'bareea',
    titleAr: 'بريء',
    titleEn: 'Bareea (Innocent)',
    year: '1986',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'bareea_1',
        titleAr: 'بريء (الألبوم كامل)',
        titleEn: 'Bareea (Full Album)',
        youtubeId: 'tITOH7A-LW0',
        channel: 'Sonar Slam!',
      ),
      MounirSong(
        id: 'bareea_2',
        titleAr: 'عطشان',
        titleEn: 'Atshan',
      ),
      MounirSong(
        id: 'bareea_3',
        titleAr: 'الجيرة والعشرة',
        titleEn: 'El Geera Wel Eshra',
      ),
      MounirSong(
        id: 'bareea_4',
        titleAr: 'الحياة للحياة',
        titleEn: 'El Hayah Lel Hayah',
      ),
      MounirSong(
        id: 'bareea_5',
        titleAr: 'القدس',
        titleEn: 'El Qods',
      ),
      MounirSong(
        id: 'bareea_6',
        titleAr: 'شبك',
        titleEn: 'Shabak',
      ),
      MounirSong(
        id: 'bareea_7',
        titleAr: 'يا غربتي',
        titleEn: 'Ya Ghorbaty',
      ),
      MounirSong(
        id: 'bareea_8',
        titleAr: 'يا مراكبي',
        titleEn: 'Ya Marakby',
      ),
    ],
  ),

  // 1987
  MounirAlbum(
    id: 'west_el_dayra',
    titleAr: 'وسط الدايرة',
    titleEn: 'West El Dayra',
    year: '1987',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'west_el_dayra_1',
        titleAr: 'وسط الدايرة',
        titleEn: 'West El Dayra',
        youtubeId: 'LBiXwwxy6fs',
        channel: 'Sonar Slam!',
      ),
      MounirSong(
        id: 'west_el_dayra_2',
        titleAr: 'أتحدى لياليك',
        titleEn: 'Atahadda Layaleek',
      ),
      MounirSong(
        id: 'west_el_dayra_3',
        titleAr: 'حتى حتى',
        titleEn: 'Hatta Hatta',
      ),
      MounirSong(
        id: 'west_el_dayra_4',
        titleAr: 'حكمت الأقدار',
        titleEn: 'Hakamat El Aqdar',
      ),
      MounirSong(
        id: 'west_el_dayra_5',
        titleAr: 'الناس نامت',
        titleEn: 'El Nas Namet',
      ),
      MounirSong(
        id: 'west_el_dayra_6',
        titleAr: 'صفصافة',
        titleEn: 'Safsafa',
      ),
      MounirSong(
        id: 'west_el_dayra_7',
        titleAr: 'عشقك ندى',
        titleEn: 'Eshqek Nada',
      ),
      MounirSong(
        id: 'west_el_dayra_8',
        titleAr: 'ووه بابا',
        titleEn: 'Woh Baba',
      ),
    ],
  ),

  // 1988
  MounirAlbum(
    id: 'el_malek_1988',
    titleAr: 'الملك هو الملك / مقدرش',
    titleEn: 'El Malek Howa El Malek / Ma\'darsh',
    year: '1988',
    era: SongEra.classic,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'malek_1',
        titleAr: 'الملك هو الملك',
        titleEn: 'El Malek Howa El Malek',
        noteAr: 'مسرحية الملك هو الملك (1988)',
        noteEn: 'El Malek Howa El Malek Play (1988)',
      ),
      MounirSong(
        id: 'malek_2',
        titleAr: 'علي عليوة',
        titleEn: 'Ali Elewa',
      ),
      MounirSong(
        id: 'malek_3',
        titleAr: 'حادي بادي',
        titleEn: 'Hady Bady',
      ),
      MounirSong(
        id: 'malek_4',
        titleAr: 'السبوع',
        titleEn: 'El Seboua',
      ),
      MounirSong(
        id: 'malek_5',
        titleAr: 'مقدرش',
        titleEn: 'Ma\'darsh',
      ),
    ],
  ),

  // 1989
  MounirAlbum(
    id: 'shokolata',
    titleAr: 'شوكولاتة',
    titleEn: 'Shokolata (Chocolate)',
    year: '1989',
    era: SongEra.classic,
    songs: <MounirSong>[
      MounirSong(
        id: 'shokolata_1',
        titleAr: 'شوكولاتة',
        titleEn: 'Shokolata',
        youtubeId: 'pdCvNrNC_Uw',
        channel: 'King Mounir Lovers',
      ),
      MounirSong(
        id: 'shokolata_2',
        titleAr: 'برة الشبابيك',
        titleEn: 'Barra El Shababeek',
      ),
      MounirSong(
        id: 'shokolata_3',
        titleAr: 'العمارة',
        titleEn: 'El Emara',
      ),
      MounirSong(
        id: 'shokolata_4',
        titleAr: 'مش جريء',
        titleEn: 'Mesh Garee\'',
      ),
      MounirSong(
        id: 'shokolata_5',
        titleAr: 'شمس المغيب',
        titleEn: 'Shams El Magheeb',
      ),
      MounirSong(
        id: 'shokolata_6',
        titleAr: 'كل الحاجات',
        titleEn: 'Kol El Hagat',
      ),
      MounirSong(
        id: 'shokolata_7',
        titleAr: 'مزامير',
        titleEn: 'Mazameer',
      ),
      MounirSong(
        id: 'shokolata_8',
        titleAr: 'يا طير',
        titleEn: 'Ya Teer',
      ),
    ],
  ),

  // 1990
  MounirAlbum(
    id: 'ya_eskenderia',
    titleAr: 'يا إسكندرية',
    titleEn: 'Ya Eskenderia (O Alexandria)',
    year: '1990',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'ya_eskenderia_1',
        titleAr: 'يا إسكندرية',
        titleEn: 'Ya Eskenderia',
        youtubeId: 'ivbvU0dH8b0',
        channel: 'Mohamed Mounir - Topic',
      ),
      MounirSong(
        id: 'ya_eskenderia_2',
        titleAr: 'كُدوده',
        titleEn: 'Kododa',
      ),
      MounirSong(
        id: 'ya_eskenderia_3',
        titleAr: 'طيور بلا أجنحة',
        titleEn: 'Toyour Bela Agneha',
      ),
    ],
  ),

  // 1991
  MounirAlbum(
    id: 'meshwar_asamina',
    titleAr: 'مشوار / أسامينا',
    titleEn: 'Meshwar & Asamina',
    year: '1991',
    era: SongEra.nineties,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'meshwar_1',
        titleAr: 'مشوار',
        titleEn: 'Meshwar',
        noteAr: 'إعادة توزيع لأعمال سابقة (1991)',
        noteEn: 'Re-arranged Classics (1991)',
      ),
      MounirSong(
        id: 'meshwar_2',
        titleAr: 'أسامينا',
        titleEn: 'Asamina',
      ),
    ],
  ),

  // 1992
  MounirAlbum(
    id: 'el_tool_wel_loon',
    titleAr: 'الطول واللون والحرية',
    titleEn: 'El Tool We El Loon We El Horya',
    year: '1992',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'el_tool_1',
        titleAr: 'الطول واللون والحرية',
        titleEn: 'El Tool We El Loon We El Horya',
        youtubeId: 'RvZN1iJHoOc',
        channel: 'Full Album',
      ),
      MounirSong(
        id: 'el_tool_2',
        titleAr: 'سحر المغنى',
        titleEn: 'Sehr El Maghna',
        youtubeId: 'FPoXtf5on0w',
        channel: 'Moniren',
      ),
      MounirSong(
        id: 'el_tool_3',
        titleAr: 'صغير السن',
        titleEn: 'Soghayar El Sen',
      ),
      MounirSong(
        id: 'el_tool_4',
        titleAr: 'تعلالي',
        titleEn: "Ta'alali",
      ),
      MounirSong(
        id: 'el_tool_5',
        titleAr: 'نانا',
        titleEn: 'Nana',
      ),
      MounirSong(
        id: 'el_tool_6',
        titleAr: 'جدو',
        titleEn: 'Geddo',
      ),
      MounirSong(
        id: 'el_tool_7',
        titleAr: 'عصفور',
        titleEn: 'Asfour',
      ),
      MounirSong(
        id: 'el_tool_8',
        titleAr: 'هيا',
        titleEn: 'Heya',
      ),
    ],
  ),

  // 1994
  MounirAlbum(
    id: 'eftah_albak',
    titleAr: 'افتح قلبك',
    titleEn: 'Eftah Albak (Open Your Heart)',
    year: '1994',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'eftah_albak_1',
        titleAr: 'افتح قلبك',
        titleEn: 'Eftah Albak',
        youtubeId: 'lzUJSLeBo3s',
        channel: 'King Mounir Lovers',
      ),
      MounirSong(
        id: 'eftah_albak_2',
        titleAr: 'لو بطلنا نحلم',
        titleEn: 'Law Battalna Nehlam',
      ),
      MounirSong(
        id: 'eftah_albak_3',
        titleAr: 'يابا يابا',
        titleEn: 'Yaba Yaba',
      ),
      MounirSong(
        id: 'eftah_albak_4',
        titleAr: 'يا هل ترى',
        titleEn: 'Ya Hal Tara',
      ),
      MounirSong(
        id: 'eftah_albak_5',
        titleAr: 'جنني طول البعاد',
        titleEn: 'Gannenny Toul El Boad',
      ),
      MounirSong(
        id: 'eftah_albak_6',
        titleAr: 'ساح يا بداح',
        titleEn: 'Sah Ya Baddah',
      ),
      MounirSong(
        id: 'eftah_albak_7',
        titleAr: 'عينيكي تحت القمر',
        titleEn: 'Enaiki Taht El Amar',
      ),
      MounirSong(
        id: 'eftah_albak_8',
        titleAr: 'قلب الوطن مجروح',
        titleEn: 'Alb El Watan Magrouh',
      ),
    ],
  ),

  // 1995
  MounirAlbum(
    id: 'momken',
    titleAr: 'ممكن',
    titleEn: 'Momken (Maybe)',
    year: '1995',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'momken_1',
        titleAr: 'ممكن',
        titleEn: 'Momken',
      ),
      MounirSong(
        id: 'momken_2',
        titleAr: 'شتا',
        titleEn: 'Sheta',
        youtubeId: 'iQGHLBwQDE8',
        channel: 'High Mix',
      ),
      MounirSong(
        id: 'momken_3',
        titleAr: 'حواديت',
        titleEn: 'Hawadeet',
      ),
      MounirSong(
        id: 'momken_4',
        titleAr: 'الليلة ديا',
        titleEn: 'El Leila Deya',
      ),
      MounirSong(
        id: 'momken_5',
        titleAr: 'نظرة واحدة',
        titleEn: 'Nazra Wahda',
      ),
      MounirSong(
        id: 'momken_6',
        titleAr: 'برج حمام',
        titleEn: 'Borg Hamam',
      ),
      MounirSong(
        id: 'momken_7',
        titleAr: 'يا بنت ياللي',
        titleEn: 'Ya Bent Yally',
      ),
      MounirSong(
        id: 'momken_8',
        titleAr: 'أجمل حكاية',
        titleEn: 'Agmal Hekaya',
      ),
    ],
  ),

  // 1996
  MounirAlbum(
    id: 'men_awel_lamsa',
    titleAr: 'من أول لمسة',
    titleEn: 'Men Awel Lamsa',
    year: '1996',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'men_awel_1',
        titleAr: 'من أول لمسة',
        titleEn: 'Men Awel Lamsa',
        youtubeId: 'vciUujXXicI',
        channel: 'Mohamed Mounir - Topic',
      ),
      MounirSong(
        id: 'men_awel_2',
        titleAr: 'قلبك على قلبي',
        titleEn: 'Albak Ala Albi',
      ),
      MounirSong(
        id: 'men_awel_3',
        titleAr: 'عمر عيني',
        titleEn: 'Omr Einy',
      ),
      MounirSong(
        id: 'men_awel_4',
        titleAr: 'قبل ما تحلم',
        titleEn: 'Abl Ma Tehlam',
      ),
      MounirSong(
        id: 'men_awel_5',
        titleAr: 'بالحظ والصدف',
        titleEn: 'Bel Haz Wel Sodaf',
      ),
      MounirSong(
        id: 'men_awel_6',
        titleAr: 'يا حبيبي عودلي تاني',
        titleEn: 'Ya Habibi Oudy Tany',
      ),
      MounirSong(
        id: 'men_awel_7',
        titleAr: 'يا أنا',
        titleEn: 'Ya Ana',
      ),
      MounirSong(
        id: 'men_awel_8',
        titleAr: 'قلبك الشاطر',
        titleEn: 'Albak El Shater',
      ),
      MounirSong(
        id: 'men_awel_9',
        titleAr: 'سر الحياة',
        titleEn: 'Ser El Hayah',
      ),
    ],
  ),

  // 1997
  MounirAlbum(
    id: 'al_maseer_ost',
    titleAr: 'المصير (فيلم)',
    titleEn: 'Al-Maseer / Destiny (Soundtrack)',
    year: '1997',
    era: SongEra.nineties,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_2',
        titleAr: 'علي صوتك بالغنا',
        titleEn: 'Ali Sotak Bel Ghena',
        youtubeId: 'jhZf9hjE5DQ',
        channel: 'Moniren',
        yearOverride: '1997',
        noteAr: 'فيلم المصير (1997)',
        noteEn: 'Destiny Film (1997)',
      ),
    ],
  ),

  // 1998
  MounirAlbum(
    id: 'habebty_bakkar_1998',
    titleAr: 'حبيبتي وبكار (مسلسلات)',
    titleEn: 'Habebty & Bakkar (TV Themes)',
    year: '1998',
    era: SongEra.nineties,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_3',
        titleAr: 'بكار',
        titleEn: 'Bakkar',
        youtubeId: 'Eghm22Vy6PE',
        channel: 'National Media Authority',
        yearOverride: '1998',
        noteAr: 'تتر مسلسل بكار (1998)',
        noteEn: 'Bakkar TV Series Theme (1998)',
      ),
      MounirSong(
        id: 'habebty_1',
        titleAr: 'حبيبتي',
        titleEn: 'Habebty',
        noteAr: 'مسلسل جمهورية زفتى (1998)',
        noteEn: 'Gomhoreyat Zefta TV Series (1998)',
      ),
    ],
  ),

  // 1999
  MounirAlbum(
    id: 'el_farha',
    titleAr: 'الفرحة',
    titleEn: 'El Farha (The Joy)',
    year: '1999',
    era: SongEra.nineties,
    songs: <MounirSong>[
      MounirSong(
        id: 'farha_1',
        titleAr: 'الفرحة',
        titleEn: 'El Farha',
      ),
      MounirSong(
        id: 'farha_2',
        titleAr: 'الفرصة',
        titleEn: 'El Forsa',
      ),
      MounirSong(
        id: 'farha_3',
        titleAr: 'أم الخدود',
        titleEn: 'Om El Khodoud',
      ),
      MounirSong(
        id: 'farha_4',
        titleAr: 'أنتي',
        titleEn: 'Enty',
      ),
      MounirSong(
        id: 'farha_5',
        titleAr: 'بقينا لبعض',
        titleEn: 'Ba\'eena Le Baad',
      ),
      MounirSong(
        id: 'farha_6',
        titleAr: 'حاضر',
        titleEn: 'Hader',
      ),
      MounirSong(
        id: 'farha_7',
        titleAr: 'سيه سيه',
        titleEn: 'Seya Seya',
      ),
      MounirSong(
        id: 'farha_8',
        titleAr: 'عنقود العنب',
        titleEn: 'Anqoud El Enab',
      ),
      MounirSong(
        id: 'farha_9',
        titleAr: 'فين الحقيقة',
        titleEn: 'Feen El Haqeeqa',
      ),
      MounirSong(
        id: 'farha_10',
        titleAr: 'يا لا للي',
        titleEn: 'Ya La Lally',
      ),
    ],
  ),

  // 2000
  MounirAlbum(
    id: 'fi_eshg_el_banat',
    titleAr: 'في عشق البنات',
    titleEn: 'Fi Eshg El Banat',
    year: '2000',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'fi_eshg_1',
        titleAr: 'في عشق البنات',
        titleEn: 'Fi Eshg El Banat',
        youtubeId: 'dRh-XXDfe_M',
        channel: 'Free Music',
      ),
      MounirSong(
        id: 'fi_eshg_2',
        titleAr: 'واشري',
        titleEn: 'Washri',
      ),
      MounirSong(
        id: 'fi_eshg_3',
        titleAr: 'أنا بعشق البحر',
        titleEn: 'Ana Ba\'sha\' El Bahr',
      ),
      MounirSong(
        id: 'fi_eshg_4',
        titleAr: 'خايف',
        titleEn: 'Khayef',
      ),
      MounirSong(
        id: 'fi_eshg_5',
        titleAr: 'دور على الناس',
        titleEn: 'Dawwar Ala El Nas',
      ),
      MounirSong(
        id: 'fi_eshg_6',
        titleAr: 'ربك لما يريد',
        titleEn: 'Rabbak Lamma Yereed',
      ),
      MounirSong(
        id: 'fi_eshg_7',
        titleAr: 'سيدي',
        titleEn: 'Seedy',
      ),
      MounirSong(
        id: 'fi_eshg_8',
        titleAr: 'طلب السماح',
        titleEn: 'Talab El Samah',
      ),
      MounirSong(
        id: 'fi_eshg_9',
        titleAr: 'هون يا ليل',
        titleEn: 'Hawwen Ya Leil',
      ),
      MounirSong(
        id: 'fi_eshg_10',
        titleAr: 'يا طير يا طاير',
        titleEn: 'Ya Teer Ya Tayer',
      ),
    ],
  ),

  // 2001
  MounirAlbum(
    id: 'ana_alby_masaken',
    titleAr: 'أنا قلبي مساكن شعبية',
    titleEn: 'Ana Alby Masaken Shabya',
    year: '2001',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'masaken_1',
        titleAr: 'أنا قلبي مساكن شعبية',
        titleEn: 'Ana Alby Masaken Shabya',
        youtubeId: '0ib8O8cVT_M',
        channel: 'Free Music',
      ),
      MounirSong(
        id: 'masaken_2',
        titleAr: 'لما النسيم',
        titleEn: 'Lamma El Nasim',
        youtubeId: 'qgko7i3piKM',
        channel: 'Free Music',
      ),
      MounirSong(
        id: 'masaken_3',
        titleAr: 'سو يا سو',
        titleEn: 'So Ya So',
        youtubeId: 'lW_avqFfN-o',
        channel: 'Free Music',
      ),
      MounirSong(
        id: 'masaken_4',
        titleAr: 'اخرج من البيبان',
        titleEn: 'Okhrog Men El Biban',
      ),
      MounirSong(
        id: 'masaken_5',
        titleAr: 'النواصي',
        titleEn: 'El Nawasy',
      ),
      MounirSong(
        id: 'masaken_6',
        titleAr: 'بتبعديني',
        titleEn: 'Beteb\'edeeny',
      ),
      MounirSong(
        id: 'masaken_7',
        titleAr: 'حكايتي مع الزمان',
        titleEn: 'Hekayty Ma\'a El Zaman',
      ),
      MounirSong(
        id: 'masaken_8',
        titleAr: 'شيء من بعيد',
        titleEn: 'Shei\' Men Ba\'eed',
      ),
      MounirSong(
        id: 'masaken_9',
        titleAr: 'عينيك حلوين',
        titleEn: 'Enaik Helween',
      ),
      MounirSong(
        id: 'masaken_10',
        titleAr: 'في دايرة الرحلة',
        titleEn: 'Fi Dayret El Rehla',
      ),
    ],
  ),

  // 2002
  MounirAlbum(
    id: 'el_ard_el_salam',
    titleAr: 'الأرض... السلام',
    titleEn: 'El Ard... El Salam',
    year: '2002',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'el_ard_1',
        titleAr: 'مدد يا رسول الله',
        titleEn: 'Madad Ya Rasoul Allah',
        youtubeId: 'q4CStLlEqa0',
        channel: 'Mazzika',
      ),
      MounirSong(
        id: 'el_ard_2',
        titleAr: 'أبشروا يا شباب',
        titleEn: 'Absherou Ya Shabab',
      ),
      MounirSong(
        id: 'el_ard_3',
        titleAr: 'أشرق البدر',
        titleEn: 'Ashraqa El Badr',
      ),
      MounirSong(
        id: 'el_ard_4',
        titleAr: 'صلاة في سري وجهري',
        titleEn: 'Salah Fi Serry We Gahry',
      ),
      MounirSong(
        id: 'el_ard_5',
        titleAr: 'صلاة الله يا مولاي',
        titleEn: 'Salat Allah Ya Mawlay',
      ),
      MounirSong(
        id: 'el_ard_6',
        titleAr: 'صلي يا واهب الصفا',
        titleEn: 'Sally Ya Waheb El Safa',
      ),
    ],
  ),

  // 2003
  MounirAlbum(
    id: 'ahmar_shafayef',
    titleAr: 'أحمر شفايف',
    titleEn: 'Ahmar Shafayef',
    year: '2003',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'ahmar_1',
        titleAr: 'شمندورة',
        titleEn: 'Shamandora',
        youtubeId: '-gn2mo7t5hM',
        channel: 'Mohamed Mounir Official',
      ),
      MounirSong(
        id: 'ahmar_2',
        titleAr: 'إبكي',
        titleEn: 'Ebky',
      ),
      MounirSong(
        id: 'ahmar_3',
        titleAr: 'أحمر شفايف',
        titleEn: 'Ahmar Shafayef',
      ),
      MounirSong(
        id: 'ahmar_4',
        titleAr: 'إقرار',
        titleEn: 'Eqrar',
      ),
      MounirSong(
        id: 'ahmar_5',
        titleAr: 'آه يا أسمراني',
        titleEn: 'Ah Ya Asmarany',
      ),
      MounirSong(
        id: 'ahmar_6',
        titleAr: 'بحر الحياة',
        titleEn: 'Bahr El Hayah',
      ),
      MounirSong(
        id: 'ahmar_7',
        titleAr: 'بنات',
        titleEn: 'Banat',
      ),
      MounirSong(
        id: 'ahmar_8',
        titleAr: 'حبيبي لولا السهر',
        titleEn: 'Habibi Lawla El Sahar',
      ),
      MounirSong(
        id: 'ahmar_9',
        titleAr: 'حرية',
        titleEn: 'Horreya',
      ),
      MounirSong(
        id: 'ahmar_10',
        titleAr: 'حنينة',
        titleEn: 'Henayena',
      ),
    ],
  ),

  // 2005
  MounirAlbum(
    id: 'embareh_kan_omry',
    titleAr: 'إمبارح كان عمري عشرين',
    titleEn: 'Embareh Kan Omry Eshren',
    year: '2005',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'embareh_1',
        titleAr: 'إمبارح كان عمري عشرين',
        titleEn: 'Embareh Kan Omry Eshren',
        youtubeId: 'XenpWdNX3KI',
        channel: 'Mazzika',
      ),
      MounirSong(
        id: 'embareh_2',
        titleAr: 'أمر الهوى',
        titleEn: 'Amr El Hawa',
      ),
      MounirSong(
        id: 'embareh_3',
        titleAr: 'إيديا في جيوبي',
        titleEn: 'Edeya Fi Gyouby',
      ),
      MounirSong(
        id: 'embareh_4',
        titleAr: 'بننجرح',
        titleEn: 'Benengerah',
      ),
      MounirSong(
        id: 'embareh_5',
        titleAr: 'حاضر يا زهر',
        titleEn: 'Hader Ya Zahr',
      ),
      MounirSong(
        id: 'embareh_6',
        titleAr: 'حكايته حكاية',
        titleEn: 'Hekayto Hekaya',
      ),
      MounirSong(
        id: 'embareh_7',
        titleAr: 'صوتك',
        titleEn: 'Soutak',
      ),
      MounirSong(
        id: 'embareh_8',
        titleAr: 'صياد',
        titleEn: 'Sayyad',
      ),
      MounirSong(
        id: 'embareh_9',
        titleAr: 'قلب فاضي',
        titleEn: 'Alb Fady',
      ),
      MounirSong(
        id: 'embareh_10',
        titleAr: 'ويلي',
        titleEn: 'Weily',
      ),
    ],
  ),

  // 2008
  MounirAlbum(
    id: 'taam_el_beyout',
    titleAr: 'طعم البيوت',
    titleEn: "Ta'm El Beyout (Taste of Homes)",
    year: '2008',
    era: SongEra.twothousands,
    songs: <MounirSong>[
      MounirSong(
        id: 'taam_1',
        titleAr: 'يونس',
        titleEn: 'Younes',
        youtubeId: 'nCguISRrR4E',
        channel: 'YouTube Lyrics',
      ),
      MounirSong(
        id: 'taam_2',
        titleAr: 'طعم البيوت',
        titleEn: "Ta'm El Beyout",
      ),
      MounirSong(
        id: 'taam_3',
        titleAr: 'أبو الطاقية',
        titleEn: 'Abo El Tageya',
      ),
      MounirSong(
        id: 'taam_4',
        titleAr: 'تحت الياسمينة',
        titleEn: 'Taht El Yasmina',
      ),
      MounirSong(
        id: 'taam_5',
        titleAr: 'كان فاضل',
        titleEn: 'Kan Fadel',
      ),
      MounirSong(
        id: 'taam_6',
        titleAr: 'لو كان لزامًا',
        titleEn: 'Law Kan Lezaman',
      ),
      MounirSong(
        id: 'taam_7',
        titleAr: 'مش محتاج أتوب',
        titleEn: 'Mesh Mehtag Atoob',
      ),
      MounirSong(
        id: 'taam_8',
        titleAr: 'معاكي',
        titleEn: 'Ma\'aky',
      ),
      MounirSong(
        id: 'taam_9',
        titleAr: 'من غير كسوف',
        titleEn: 'Men Gheir Kesouf',
      ),
      MounirSong(
        id: 'taam_10',
        titleAr: 'نيجري بيه',
        titleEn: 'Negery Beeh',
      ),
    ],
  ),

  // 2009
  MounirAlbum(
    id: 'robaeyat_2009',
    titleAr: 'رباعيات في حب الله',
    titleEn: "Roba'eyat Fi Hob Allah",
    year: '2009',
    era: SongEra.twothousands,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'robaeyat_1',
        titleAr: 'رباعيات في حب الله',
        titleEn: "Roba'eyat Fi Hob Allah",
      ),
      MounirSong(
        id: 'robaeyat_2',
        titleAr: 'ياسمين (مع عادل الطويل)',
        titleEn: 'Yasmine (feat. Adel Tawil / Ich + Ich)',
        noteAr: 'تعاون عالمي (2009)',
        noteEn: 'International Collaboration (2009)',
      ),
    ],
  ),

  // 2011
  MounirAlbum(
    id: 'singles_2011',
    titleAr: 'إزاي (أغنية منفردة)',
    titleEn: 'Ezzay (Single)',
    year: '2011',
    era: SongEra.modern,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_4',
        titleAr: 'إزاي',
        titleEn: 'Ezzay',
        youtubeId: '4GETehyPo2Y',
        channel: 'Mohamed Mounir',
        yearOverride: '2011',
        noteAr: 'أغنية منفردة (2011)',
        noteEn: 'Single (2011)',
      ),
    ],
  ),

  // 2012
  MounirAlbum(
    id: 'ahl_el_arab',
    titleAr: 'يا أهل العرب والطرب',
    titleEn: 'Ya Ahl El Arab Wel Tarab',
    year: '2012',
    era: SongEra.modern,
    songs: <MounirSong>[
      MounirSong(
        id: 'ahl_all',
        titleAr: 'ألبوم يا أهل العرب والطرب (كامل)',
        titleEn: 'Ya Ahl El Arab Wel Tarab (Full Album)',
        youtubeId: 'QJ8c8avgMUE',
        channel: 'iMediaMusicRecords',
      ),
      MounirSong(
        id: 'ahl_1',
        titleAr: 'عيون',
        titleEn: 'Eyoon',
      ),
      MounirSong(
        id: 'ahl_2',
        titleAr: 'رمان',
        titleEn: 'Romman',
      ),
      MounirSong(
        id: 'ahl_3',
        titleAr: 'يا أهل العرب والطرب',
        titleEn: 'Ya Ahl El Arab Wel Tarab',
      ),
      MounirSong(
        id: 'ahl_4',
        titleAr: 'قلبي مايشبهنيش',
        titleEn: 'Alby Mayeshbehneesh',
        youtubeId: 'YFNe6EcuN24',
        channel: 'Mohamed Mounir - Topic',
      ),
      MounirSong(
        id: 'ahl_5',
        titleAr: 'حارة السقايين',
        titleEn: 'Hara El Saqueen',
      ),
      MounirSong(
        id: 'ahl_6',
        titleAr: 'البعد نار',
        titleEn: 'Elboaad Nar',
      ),
      MounirSong(
        id: 'ahl_7',
        titleAr: 'يا أبو طاقية شبيكة',
        titleEn: 'Ya Abo Tageya Shabeeka',
      ),
      MounirSong(
        id: 'ahl_8',
        titleAr: 'في عينيكي غربة (توزيع جديد)',
        titleEn: 'Fe Eeneki Ghorba (New Version)',
      ),
      MounirSong(
        id: 'ahl_9',
        titleAr: 'يا حمام',
        titleEn: 'Ya Hamaam',
      ),
      MounirSong(
        id: 'ahl_10',
        titleAr: 'افتحوا يا حمام (السلام)',
        titleEn: 'Eftaho Ya Hamaam (Peace)',
      ),
      MounirSong(
        id: 'ahl_11',
        titleAr: 'إليا',
        titleEn: 'Eleya',
      ),
      MounirSong(
        id: 'ahl_12',
        titleAr: 'أمجاد يا عرب (يجي زمان)',
        titleEn: 'Amgad Ya Arab',
      ),
      MounirSong(
        id: 'ahl_13',
        titleAr: 'بلادي يا عرب',
        titleEn: 'Belady Ya Arab',
      ),
      MounirSong(
        id: 'ahl_14',
        titleAr: 'ليالي',
        titleEn: 'Layaly',
      ),
    ],
  ),

  // 2015–2016
  MounirAlbum(
    id: 'singles_2015_2016',
    titleAr: 'أنا منك اتعلمت والقاهرة',
    titleEn: 'Ana Mennak Etallemt & Al Qahira',
    year: '2015–2016',
    era: SongEra.modern,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_2015_1',
        titleAr: 'أنا منك اتعلمت',
        titleEn: 'Ana Mennak Etallemt',
        yearOverride: '2015',
        noteAr: 'بمشاركة فرقة كايرو ستيبس (2015)',
        noteEn: 'With Cairo Steps (2015)',
      ),
      MounirSong(
        id: 'single_5',
        titleAr: 'القاهرة',
        titleEn: 'Al Qahira',
        youtubeId: 'lixPaFt3VV0',
        channel: 'Amr Diab Official',
        yearOverride: '2016',
        noteAr: 'أغنية منفردة مع عمرو دياب (2016)',
        noteEn: 'Featuring Amr Diab (2016)',
      ),
    ],
  ),

  // 2017
  MounirAlbum(
    id: 'el_rooh_lel_rooh_2017',
    titleAr: 'الروح للروح دايم بتحن',
    titleEn: "El Rooh Lel Rooh Dayman Bet'hen",
    year: '2017',
    era: SongEra.modern,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'rooh_1',
        titleAr: 'الروح للروح دايم بتحن',
        titleEn: "El Rooh Lel Rooh Dayman Bet'hen",
        noteAr: 'أغاني مسلسل المغني (2017)',
        noteEn: 'Al-Moghani Series Songs (2017)',
      ),
      MounirSong(
        id: 'rooh_2',
        titleAr: 'عالم واحد (Eine Welt eine Heimat)',
        titleEn: 'One World (feat. Adel Tawil & Youssou N\'Dour)',
        yearOverride: '2017',
      ),
    ],
  ),

  // 2018–2019
  MounirAlbum(
    id: 'watan_2018',
    titleAr: 'وطن',
    titleEn: 'Watan (Homeland)',
    year: '2018–2019',
    era: SongEra.modern,
    songs: <MounirSong>[
      MounirSong(
        id: 'watan_1',
        titleAr: 'طاق طاقية',
        titleEn: 'Taq Taqeya',
        yearOverride: '2018',
      ),
      MounirSong(
        id: 'watan_2',
        titleAr: 'لو باقي في عمري',
        titleEn: 'Law Baqy Fi Omry',
        yearOverride: '2018',
      ),
      MounirSong(
        id: 'watan_3',
        titleAr: 'أهل أول',
        titleEn: 'Ahl Awwal',
        yearOverride: '2019',
      ),
      MounirSong(
        id: 'watan_4',
        titleAr: 'روح',
        titleEn: 'Rooh',
        yearOverride: '2019',
      ),
      MounirSong(
        id: 'watan_5',
        titleAr: 'ابعد عنيك عني',
        titleEn: 'Eb\'ed Enaik Anny',
        yearOverride: '2019',
      ),
    ],
  ),

  // 2021
  MounirAlbum(
    id: 'bab_el_jamal',
    titleAr: 'باب الجمال',
    titleEn: 'Bab El Jamal (Door of Beauty)',
    year: '2021',
    era: SongEra.modern,
    songs: <MounirSong>[
      MounirSong(
        id: 'bab_1',
        titleAr: 'باب الجمال',
        titleEn: 'Bab El Jamal',
        youtubeId: 'O1Ek7jGHzXg',
        channel: 'Mohamed Mounir Official',
      ),
      MounirSong(
        id: 'bab_2',
        titleAr: 'فينك يا حبيبي',
        titleEn: 'Finek Ya Habibi',
      ),
      MounirSong(
        id: 'bab_3',
        titleAr: 'أنا رايق',
        titleEn: 'Ana Rayeq',
      ),
      MounirSong(
        id: 'bab_4',
        titleAr: 'ذوق',
        titleEn: 'Zouk',
      ),
      MounirSong(
        id: 'bab_5',
        titleAr: 'مسألة السن',
        titleEn: 'Masalat El Sen',
      ),
      MounirSong(
        id: 'bab_6',
        titleAr: 'أبطال رجالة',
        titleEn: 'Abtal Regala',
        yearOverride: '2021',
      ),
    ],
  ),

  // 2022–2025
  MounirAlbum(
    id: 'recent_singles_2022_2025',
    titleAr: 'الأعمال الأخيرة والمنفردة',
    titleEn: 'Recent Singles & Soundtracks',
    year: '2022–2025',
    era: SongEra.modern,
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_6',
        titleAr: 'لِلّي',
        titleEn: 'Lelly',
        youtubeId: 'mDqYn0XZTZw',
        channel: 'Ideology Productions',
        yearOverride: '2022',
        noteAr: 'أغنية منفردة (2022)',
        noteEn: 'Single (2022)',
      ),
      MounirSong(
        id: 'single_7',
        titleAr: 'ضيّ',
        titleEn: 'Day',
        youtubeId: 'VaMkls-QAwg',
        channel: 'Music Yard',
        yearOverride: '2025',
        noteAr: 'فيلم سيرة أهل الضيّ (2025)',
        noteEn: 'Seeret Ahl El Day Film (2025)',
      ),
      MounirSong(
        id: 'single_8',
        titleAr: 'كلام فرسان',
        titleEn: 'Kalam Forsan',
        youtubeId: '5-fkcYX8sSg',
        channel: 'Wegz Official',
        yearOverride: '2025',
        noteAr: 'أغنية منفردة مع ويجز (2025)',
        noteEn: 'With Wegz (2025)',
      ),
    ],
  ),
];

List<ClipEntry> get kMounirClips {
  final List<ClipEntry> list = <ClipEntry>[];
  for (final MounirAlbum album in kMounirAlbums) {
    for (final MounirSong song in album.songs) {
      if (song.hasClip) {
        list.add(ClipEntry(song: song, album: album));
      }
    }
  }
  return list;
}

int get totalSongsCount => kMounirAlbums.fold<int>(
  0,
  (int sum, MounirAlbum album) => sum + album.songs.length,
);

int get totalClipsCount => kMounirClips.length;

const List<BioChapter> kBioChapters = <BioChapter>[
  BioChapter(
    id: 'roots',
    category: BioCategory.roots,
    periodAr: '1954 – 1976',
    periodEn: '1954 – 1976',
    titleAr: 'النشأة والجذور النوبية',
    titleEn: 'Early Life & Nubian Roots',
    summaryAr:
        'وُلد محمد منير أبا زيد جبريل متولي في 10 أكتوبر 1954 بقرية منشية النوبة في أسوان.',
    summaryEn:
        'Mohamed Mounir Aba Zeid Gibril Metwally was born on October 10, 1954 in Manshiyat Al-Nuba, Aswan.',
    detailsAr:
        'نشأ في بيئة نوبية غنية بالإيقاعات والغناء الشعبي والسلم الخماسي، وشهدت طفولته فترة تهجير أهالي النوبة بعد بناء السد العالي وانتقال أسرته إلى القاهرة. درس التصوير والسينما والتلفزيون بكلية الفنون التطبيقية في جامعة حلوان، وهناك تشكلت رؤيته الفنية المختلفة التي جمعت بين الأصالة والجرأة في التجريب.',
    detailsEn:
        'Raised in a Nubian community rich in pentatonic scales and folk rhythms, his childhood witnessed the displacement of Nubian villages during the construction of the Aswan High Dam before his family relocated to Cairo. He studied photography, cinema, and television at the Faculty of Applied Arts, Helwan University, shaping an unconventional artistic vision rooted in heritage and bold experimentation.',
  ),
  BioChapter(
    id: 'beginnings',
    category: BioCategory.rise,
    periodAr: '1977 – 1989',
    periodEn: '1977 – 1989',
    titleAr: 'البدايات وثورة شبابيك',
    titleEn: 'Beginnings & The Shababeek Revolution',
    summaryAr:
        'انطلقت مسيرته مع أحمد منيب وعبد الرحيم منصور وهاني شنودة ثم يحيى خليل.',
    summaryEn:
        'He launched his career alongside Ahmed Mounib, Abdel Rehim Mansour, Hani Shenouda, and Yahya Khalil.',
    detailsAr:
        'أصدر ألبومه الأول «علموني عنيكي» عام 1977 وتبعه «بنتولد» عام 1978 بمزج جديد بين الإيقاع النوبي والموسيقى الحديثة وكلمات العامية المصرية. وفي عام 1981 أحدث ألبوم «شبابيك» بالتعاون مع فرقة يحيى خليل نقلة تاريخية في الأغنية المصرية بمزجه النوبي بالجاز والروك، ثم تتابعت أعماله الخالدة مثل «اتكلمي» و«بريء» و«وسط الدايرة» و«شوكولاتة»، وبدأ تعاونه الطويل مع الموسيقي الألماني رومان بونكا.',
    detailsEn:
        'His debut album "Alemony Eneeki" (1977) and "Bnetweled" (1978) introduced a fresh sound combining Nubian melodies with modern arrangements. In 1981, "Shababeek" with Yahya Khalil’s band revolutionized Egyptian music by fusing Nubian pentatonics with jazz and rock. Classics like "Etkalemy," "Bareea," "West El Dayra," and "Shokolata" followed alongside his decades-long partnership with German oud and guitar virtuoso Roman Bunka.',
  ),
  BioChapter(
    id: 'cinema',
    category: BioCategory.cinema,
    periodAr: '1982 – 1999',
    periodEn: '1982 – 1999',
    titleAr: 'السينما والمسرح ولقب الكينج',
    titleEn: 'Cinema, Theatre & Becoming "The King"',
    summaryAr:
        'تعاون مع يوسف شاهين في أفلام خالدة وارتبط لقبه بمسرحية الملك هو الملك.',
    summaryEn:
        'Collaborated with Youssef Chahine on landmark films and earned the title "The King" on stage.',
    detailsAr:
        'خاض تجربة التمثيل والغناء السينمائي مع المخرج يوسف شاهين في أفلام «حدوتة مصرية» (1982)، و«اليوم السادس» (1986)، و«المصير» (1997) الذي قدم فيه أغنية «علي صوتك بالغنا» رمز حرية الفكر. وعلى المسرح شارك عام 1988 في مسرحية «الملك هو الملك» ومنها ارتبط به لقبه المحبب «الكينج». كما وصل صوته لكل بيت وطفل في مصر بأغاني مسلسل الرسوم المتحركة «بكار» عام 1998.',
    detailsEn:
        'He brought his charisma to cinema with director Youssef Chahine in "Hadootah Masreya" (1982), "Al-Yawm Al-Sadis" (1986), and "Destiny / Al-Maseer" (1997), featuring the iconic anthem "Ali Sotak Bel Ghena." His 1988 stage role in "El Malek Howa El Malek" gave rise to his enduring nickname "The King." In 1998, his voice entered every Egyptian household through the beloved animated series "Bakkar."',
  ),
  BioChapter(
    id: 'global',
    category: BioCategory.global,
    periodAr: '2000 – 2020',
    periodEn: '2000 – 2020',
    titleAr: 'الانتشار العربي والعالمي',
    titleEn: 'Regional Stardom & Global Stages',
    summaryAr:
        'قدّم ألبومات الألفية وجولات في برلين وليفربول وتونس وتعاونات عالمية.',
    summaryEn:
        'Released defining 2000s albums, performed across Europe, and collaborated internationally.',
    detailsAr:
        'في الألفية الجديدة قدم ألبومات بارزة مثل «في عشق البنات» و«أنا قلبي مساكن شعبية» و«الأرض... السلام» و«أحمر شفايف» و«إمبارح كان عمري عشرين» و«طعم البيوت» و«يا أهل العرب والطرب» و«وطن». وأحيا حفلات في بيت ثقافات العالم ببرلين وقاعة ليفربول الفيلهارمونية ومهرجان الحمامات بتونس ودار الأوبرا المصرية، وقدم أعمالًا معبرة مثل «إزاي» و«يونس» و«مدد يا رسول الله» و«القاهرة».',
    detailsEn:
        'Across the 2000s and 2010s he delivered beloved albums including "Fi Eshg El Banat," "Ana Alby Masaken Shabya," "El Ard... El Salam," "Ahmar Shafayef," "Embareh Kan Omry Eshren," "Ta\'m El Beyout," "Ya Ahl El Arab Wel Tarab," and "Watan." He performed on international stages including Berlin’s Haus der Kulturen der Welt, Liverpool Philharmonic Hall, Tunisia’s Hammamet Festival, and the Cairo Opera House.',
  ),
  BioChapter(
    id: 'farewell',
    category: BioCategory.farewell,
    periodAr: '2021 – 2026',
    periodEn: '2021 – 2026',
    titleAr: 'السنوات الأخيرة والرحيل',
    titleEn: 'Final Years & Enduring Legacy',
    summaryAr:
        'واصل الغناء والتجديد حتى عام 2026 ورحل في 21 ديسمبر 2026 عن عمر 72 عامًا.',
    summaryEn:
        'He kept innovating until 2026 and passed away on December 21, 2026 at age 72.',
    detailsAr:
        'واصل عطاءه بإصدار ألبوم «باب الجمال» (2021)، وأغنية «لِلّي» (2022)، وحفل «مشواري» بجدة (2023)، ومهرجان العلمين (2024)، والتعاون مع أجيال جديدة مثل ويجز في «كلام فرسان» وتقديم أغنية فيلم «ضيّ» (2025)، وتواصل إبداعه الغنائي حتى نوفمبر 2026. وفي صباح الاثنين 21 ديسمبر 2026 رحل الكينج في مدينة السادس من أكتوبر تاركًا إرثًا فنيًا وإنسانيًا خالدًا في وجدان مصر والعالم العربي.',
    detailsEn:
        'He stayed creatively vibrant through "Bab El Jamal" (2021), "Lelly" (2022), his Jeddah "Meshwari" tribute concert (2023), New Alamein Festival (2024), collaborations with younger generations including Wegz on "Kalam Forsan" and the film theme "Day" (2025), and continued releasing music through November 2026. On December 21, 2026, Mohamed Mounir passed away at age 72 in 6th of October City, leaving behind an immortal legacy across Egypt and the Arab world.',
  ),
];

const List<LifeMilestone> kLifeMilestones = <LifeMilestone>[
  LifeMilestone(
    year: '1954',
    category: BioCategory.roots,
    titleAr: 'الميلاد في منشية النوبة',
    titleEn: 'Born in Manshiyat Al-Nuba',
    descriptionAr: 'وُلد في 10 أكتوبر 1954 بمحافظة أسوان في جنوب مصر.',
    descriptionEn: 'Born on October 10, 1954 in Aswan, southern Egypt.',
  ),
  LifeMilestone(
    year: '1970s',
    category: BioCategory.roots,
    titleAr: 'الانتقال إلى القاهرة والدراسة',
    titleEn: 'Move to Cairo & University',
    descriptionAr:
        'درس التصوير والسينما والتلفزيون بكلية الفنون التطبيقية بجامعة حلوان.',
    descriptionEn:
        'Studied photography, cinema, and TV at Helwan University’s Faculty of Applied Arts.',
  ),
  LifeMilestone(
    year: '1977',
    category: BioCategory.rise,
    titleAr: 'أول ألبوم: علموني عنيكي',
    titleEn: 'Debut Album: Alemony Eneeki',
    descriptionAr:
        'بداية مشواره الاحترافي مع أحمد منيب وعبد الرحيم منصور وهاني شنودة.',
    descriptionEn:
        'Debut collaboration with Ahmed Mounib, Abdel Rehim Mansour, and Hani Shenouda.',
  ),
  LifeMilestone(
    year: '1981',
    category: BioCategory.rise,
    titleAr: 'الانتشار الكبير مع ألبوم شبابيك',
    titleEn: 'Breakthrough with Shababeek',
    descriptionAr:
        'مزج النوبي بالجاز والروك بالتعاون مع فرقة يحيى خليل وغيّر شكل الأغنية المصرية.',
    descriptionEn:
        'Revolutionized Egyptian music by blending Nubian heritage with jazz and rock.',
  ),
  LifeMilestone(
    year: '1982',
    category: BioCategory.cinema,
    titleAr: 'أول ظهور سينمائي في حدوتة مصرية',
    titleEn: 'Cinema Debut: An Egyptian Story',
    descriptionAr: 'تعاون أول مع المخرج العالمي يوسف شاهين.',
    descriptionEn: 'First film collaboration with acclaimed director Youssef Chahine.',
  ),
  LifeMilestone(
    year: '1988',
    category: BioCategory.cinema,
    titleAr: 'مسرحية الملك هو الملك ولقب الكينج',
    titleEn: 'El Malek Howa El Malek ("The King")',
    descriptionAr:
        'عرض مسرحي شهير ارتبط به لقبه الفني المحبب «الملك» أو «الكينج».',
    descriptionEn:
        'Iconic stage performance that cemented his lifelong nickname "The King."',
  ),
  LifeMilestone(
    year: '1997',
    category: BioCategory.cinema,
    titleAr: 'فيلم المصير وعلي صوتك بالغنا',
    titleEn: 'Destiny Film & Ali Sotak Bel Ghena',
    descriptionAr: 'أيقونة غنائية ارتبطت بحرية الفكر والإبداع.',
    descriptionEn: 'A landmark anthem celebrating freedom of thought and music.',
  ),
  LifeMilestone(
    year: '1998',
    category: BioCategory.cinema,
    titleAr: 'أغاني مسلسل بكار',
    titleEn: 'Bakkar TV Series Theme',
    descriptionAr:
        'قدّم تتر المسلسل النوبي الشهير وارتبطت أغانيه بذاكرة أجيال من الأطفال.',
    descriptionEn:
        'Brought Nubian culture to generations of Egyptian children through animation.',
  ),
  LifeMilestone(
    year: '2001–2008',
    category: BioCategory.global,
    titleAr: 'عصر الألبومات الذهبية',
    titleEn: 'Golden 2000s Albums',
    descriptionAr:
        'أنا قلبي مساكن شعبية، الأرض... السلام، أحمر شفايف، إمبارح كان عمري عشرين، وطعم البيوت.',
    descriptionEn:
        'Masaken Shabya, El Ard El Salam, Ahmar Shafayef, Embareh Kan Omry Eshren, and Ta\'m El Beyout.',
  ),
  LifeMilestone(
    year: '2003–2010',
    category: BioCategory.global,
    titleAr: 'جولات برلين وليفربول',
    titleEn: 'Berlin & Liverpool Concerts',
    descriptionAr:
        'حفلات عالمية في بيت ثقافات العالم ببرلين وقاعة ليفربول الفيلهارمونية.',
    descriptionEn:
        'International shows at Berlin’s HKW and Liverpool Philharmonic Hall.',
  ),
  LifeMilestone(
    year: '2011–2016',
    category: BioCategory.global,
    titleAr: 'إزاي ويا أهل العرب ومسلسل المغني',
    titleEn: 'Ezzay, Ahl El Arab & Al-Moghani',
    descriptionAr:
        'أغنية «إزاي» (2011)، ألبوم «يا أهل العرب والطرب» (2012)، ومسلسل «المغني» و«القاهرة» (2016).',
    descriptionEn:
        '"Ezzay" (2011), "Ya Ahl El Arab Wel Tarab" (2012), TV series "Al-Moghani," and "Al Qahira" (2016).',
  ),
  LifeMilestone(
    year: '2021–2025',
    category: BioCategory.farewell,
    titleAr: 'باب الجمال ولِلّي وضيّ',
    titleEn: 'Bab El Jamal, Lelly & Day',
    descriptionAr:
        'ميني ألبوم «باب الجمال» (2021)، «لِلّي» (2022)، وحفلات جدة والعلمين، وفيلم «ضيّ» و«كلام فرسان» (2025).',
    descriptionEn:
        '"Bab El Jamal" (2021), "Lelly" (2022), Jeddah & Alamein concerts, "Day" and "Kalam Forsan" (2025).',
  ),
  LifeMilestone(
    year: '2026',
    category: BioCategory.farewell,
    titleAr: 'الرحيل وتخليد الإرث',
    titleEn: 'Farewell & Eternal Legacy',
    descriptionAr:
        'رحل في 21 ديسمبر 2026 عن عمر ناهز 72 عامًا بمدينة السادس من أكتوبر، وبقي صوته حيًا في قلوب الملايين.',
    descriptionEn:
        'Passed away on December 21, 2026 at age 72 in 6th of October City, remembered forever across the Arab world.',
  ),
];
