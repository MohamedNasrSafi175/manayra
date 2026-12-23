class MounirPhoto {
  const MounirPhoto({
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.credit,
    required this.assetPath,
  });

  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final String credit;
  final String assetPath;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
  String subtitle(bool isArabic) => isArabic ? subtitleAr : subtitleEn;
}

class MounirSong {
  const MounirSong({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    this.noteAr,
    this.noteEn,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String? noteAr;
  final String? noteEn;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
  String? note(bool isArabic) => isArabic ? noteAr : noteEn;
}

class MounirAlbum {
  const MounirAlbum({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.year,
    required this.songs,
    this.isCollection = false,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String year;
  final List<MounirSong> songs;
  final bool isCollection;

  String title(bool isArabic) => isArabic ? titleAr : titleEn;
}

const List<MounirPhoto> kMounirPhotos = <MounirPhoto>[
  MounirPhoto(
    titleAr: 'بورتريه حي — دورتموند 2019',
    titleEn: 'Live Portrait — Dortmund 2019',
    subtitleAr: 'مشاركة فنية في حفل بألمانيا',
    subtitleEn: 'Guest stage performance in Germany',
    credit: 'Euku • CC BY-SA 3.0 (Wikimedia Commons)',
    assetPath: 'assets/images/mounir_2019.jpg',
  ),
  MounirPhoto(
    titleAr: 'حفل القاهرة 2016',
    titleEn: 'Cairo Concert 2016',
    subtitleAr: 'على المسرح في القاهرة مع فرقته الموسيقية',
    subtitleEn: 'Performing live on stage in Cairo',
    credit: 'Alaa Helaly • CC BY-SA 4.0 (Wikimedia Commons)',
    assetPath: 'assets/images/mounir_cairo_2016.jpg',
  ),
  MounirPhoto(
    titleAr: 'مهرجان الحمامات الدولي 2017',
    titleEn: 'Hammamet Festival 2017',
    subtitleAr: 'الدورة 53 — تونس',
    subtitleEn: '53rd International Festival of Hammamet, Tunisia',
    credit: 'IssamBarhoumi • Wikimedia Commons',
    assetPath: 'assets/images/mounir_hammamet_2017.jpg',
  ),
];

const List<MounirAlbum> kMounirAlbums = <MounirAlbum>[
  MounirAlbum(
    id: 'alemony_eneeki',
    titleAr: 'علموني عنيكي',
    titleEn: 'Alemony Eneeki',
    year: '1977',
    songs: <MounirSong>[
      MounirSong(
        id: 'alemony_eneeki_1',
        titleAr: 'علموني عنيكي',
        titleEn: 'Alemony Eneeki',
      ),
      MounirSong(
        id: 'alemony_eneeki_2',
        titleAr: 'أمانة يا بحر',
        titleEn: 'Amana Ya Bahr',
      ),
      MounirSong(
        id: 'alemony_eneeki_3',
        titleAr: 'دنيا رايحة',
        titleEn: 'Donya Rayha',
      ),
      MounirSong(
        id: 'alemony_eneeki_4',
        titleAr: 'قول للغريب',
        titleEn: 'Oul Lel Ghareeb',
      ),
    ],
  ),
  MounirAlbum(
    id: 'shababeek',
    titleAr: 'شبابيك',
    titleEn: 'Shababeek (Windows)',
    year: '1981',
    songs: <MounirSong>[
      MounirSong(
        id: 'shababeek_1',
        titleAr: 'الليلة يا سمرا',
        titleEn: 'El Leila Ya Samra',
      ),
      MounirSong(
        id: 'shababeek_2',
        titleAr: 'شبابيك',
        titleEn: 'Shababeek',
      ),
      MounirSong(
        id: 'shababeek_3',
        titleAr: 'شجر الليمون',
        titleEn: 'Shagar El Lamoon',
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
    ],
  ),
  MounirAlbum(
    id: 'etkalemy',
    titleAr: 'اتكلمي',
    titleEn: 'Etkalemy (Speak)',
    year: '1983',
    songs: <MounirSong>[
      MounirSong(
        id: 'etkalemy_1',
        titleAr: 'اتكلمي',
        titleEn: 'Etkalemy',
      ),
    ],
  ),
  MounirAlbum(
    id: 'bareea',
    titleAr: 'بريء',
    titleEn: 'Bareea (Innocent)',
    year: '1986',
    songs: <MounirSong>[
      MounirSong(
        id: 'bareea_1',
        titleAr: 'بريء',
        titleEn: 'Bareea',
      ),
    ],
  ),
  MounirAlbum(
    id: 'west_el_dayra',
    titleAr: 'وسط الدايرة',
    titleEn: 'West El Dayra',
    year: '1987',
    songs: <MounirSong>[
      MounirSong(
        id: 'west_el_dayra_1',
        titleAr: 'وسط الدايرة',
        titleEn: 'West El Dayra',
      ),
    ],
  ),
  MounirAlbum(
    id: 'shokolata',
    titleAr: 'شوكولاتة',
    titleEn: 'Shokolata (Chocolate)',
    year: '1989',
    songs: <MounirSong>[
      MounirSong(
        id: 'shokolata_1',
        titleAr: 'شوكولاتة',
        titleEn: 'Shokolata',
      ),
    ],
  ),
  MounirAlbum(
    id: 'ya_eskenderia',
    titleAr: 'يا إسكندرية',
    titleEn: 'Ya Eskenderia (O Alexandria)',
    year: '1990',
    songs: <MounirSong>[
      MounirSong(
        id: 'ya_eskenderia_1',
        titleAr: 'يا إسكندرية',
        titleEn: 'Ya Eskenderia',
      ),
      MounirSong(
        id: 'ya_eskenderia_2',
        titleAr: 'كُدوده',
        titleEn: 'Kododa',
      ),
    ],
  ),
  MounirAlbum(
    id: 'el_tool_wel_loon',
    titleAr: 'الطول واللون والحرية',
    titleEn: 'El Tool We El Loon We El Horya',
    year: '1992',
    songs: <MounirSong>[
      MounirSong(
        id: 'el_tool_1',
        titleAr: 'الطول واللون والحرية',
        titleEn: 'El Tool We El Loon We El Horya',
      ),
      MounirSong(
        id: 'el_tool_2',
        titleAr: 'سحر المغنى',
        titleEn: 'Sehr El Maghna',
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
    ],
  ),
  MounirAlbum(
    id: 'eftah_albak',
    titleAr: 'افتح قلبك',
    titleEn: 'Eftah Albak (Open Your Heart)',
    year: '1994',
    songs: <MounirSong>[
      MounirSong(
        id: 'eftah_albak_1',
        titleAr: 'افتح قلبك',
        titleEn: 'Eftah Albak',
      ),
    ],
  ),
  MounirAlbum(
    id: 'momken',
    titleAr: 'ممكن',
    titleEn: 'Momken (Maybe)',
    year: '1995',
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
    ],
  ),
  MounirAlbum(
    id: 'men_awel_lamsa',
    titleAr: 'من أول لمسة',
    titleEn: 'Men Awel Lamsa',
    year: '1996',
    songs: <MounirSong>[
      MounirSong(
        id: 'men_awel_1',
        titleAr: 'من أول لمسة',
        titleEn: 'Men Awel Lamsa',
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
    ],
  ),
  MounirAlbum(
    id: 'fi_eshg_el_banat',
    titleAr: 'في عشق البنات',
    titleEn: 'Fi Eshg El Banat',
    year: '2000',
    songs: <MounirSong>[
      MounirSong(
        id: 'fi_eshg_1',
        titleAr: 'في عشق البنات',
        titleEn: 'Fi Eshg El Banat',
      ),
      MounirSong(
        id: 'fi_eshg_2',
        titleAr: 'واشري',
        titleEn: 'Washri',
      ),
    ],
  ),
  MounirAlbum(
    id: 'ana_alby_masaken',
    titleAr: 'أنا قلبي مساكن شعبية',
    titleEn: 'Ana Alby Masaken Shabya',
    year: '2001',
    songs: <MounirSong>[
      MounirSong(
        id: 'masaken_1',
        titleAr: 'أنا قلبي مساكن شعبية',
        titleEn: 'Ana Alby Masaken Shabya',
      ),
      MounirSong(
        id: 'masaken_2',
        titleAr: 'لما النسيم',
        titleEn: 'Lamma El Nasim',
      ),
    ],
  ),
  MounirAlbum(
    id: 'el_ard_el_salam',
    titleAr: 'الأرض... السلام',
    titleEn: 'El Ard... El Salam',
    year: '2002',
    songs: <MounirSong>[
      MounirSong(
        id: 'el_ard_1',
        titleAr: 'مدد يا رسول الله',
        titleEn: 'Madad Ya Rasoul Allah',
      ),
    ],
  ),
  MounirAlbum(
    id: 'ahmar_shafayef',
    titleAr: 'أحمر شفايف',
    titleEn: 'Ahmar Shafayef',
    year: '2003',
    songs: <MounirSong>[
      MounirSong(
        id: 'ahmar_1',
        titleAr: 'شمندورة',
        titleEn: 'Shamandora',
      ),
    ],
  ),
  MounirAlbum(
    id: 'embareh_kan_omry',
    titleAr: 'إمبارح كان عمري عشرين',
    titleEn: 'Embareh Kan Omry Eshren',
    year: '2005',
    songs: <MounirSong>[
      MounirSong(
        id: 'embareh_1',
        titleAr: 'إمبارح كان عمري عشرين',
        titleEn: 'Embareh Kan Omry Eshren',
      ),
    ],
  ),
  MounirAlbum(
    id: 'taam_el_beyout',
    titleAr: 'طعم البيوت',
    titleEn: "Ta'm El Beyout (Taste of Homes)",
    year: '2008',
    songs: <MounirSong>[
      MounirSong(
        id: 'taam_1',
        titleAr: 'يونس',
        titleEn: 'Younes',
      ),
    ],
  ),
  MounirAlbum(
    id: 'ahl_el_arab',
    titleAr: 'يا أهل العرب والطرب',
    titleEn: 'Ya Ahl El Arab Wel Tarab',
    year: '2012',
    songs: <MounirSong>[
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
        titleAr: 'أبو الطاقية',
        titleEn: 'Abo Eltageya',
      ),
      MounirSong(
        id: 'ahl_8',
        titleAr: 'في عينيكي غربة',
        titleEn: 'Fe Eeneki Ghorba',
      ),
      MounirSong(
        id: 'ahl_9',
        titleAr: 'يا حمام',
        titleEn: 'Ya Hamaam',
      ),
    ],
  ),
  MounirAlbum(
    id: 'bab_el_jamal',
    titleAr: 'باب الجمال',
    titleEn: 'Bab El Jamal (Door of Beauty)',
    year: '2021',
    songs: <MounirSong>[
      MounirSong(
        id: 'bab_1',
        titleAr: 'باب الجمال',
        titleEn: 'Bab El Jamal',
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
    ],
  ),
  MounirAlbum(
    id: 'singles_soundtracks',
    titleAr: 'أعمال سينمائية وتلفزيونية ومنفردة',
    titleEn: 'Soundtracks & Singles',
    year: '1982–2025',
    isCollection: true,
    songs: <MounirSong>[
      MounirSong(
        id: 'single_1',
        titleAr: 'حدوتة مصرية',
        titleEn: 'Hadootah Masreya',
        noteAr: 'فيلم حدوتة مصرية (1982)',
        noteEn: 'An Egyptian Story Film (1982)',
      ),
      MounirSong(
        id: 'single_2',
        titleAr: 'علي صوتك بالغنا',
        titleEn: 'Ali Sotak Bel Ghena',
        noteAr: 'فيلم المصير (1997)',
        noteEn: 'Destiny Film (1997)',
      ),
      MounirSong(
        id: 'single_3',
        titleAr: 'بكار',
        titleEn: 'Bakkar',
        noteAr: 'تتر مسلسل بكار (1998)',
        noteEn: 'Bakkar TV Series Theme (1998)',
      ),
      MounirSong(
        id: 'single_4',
        titleAr: 'إزاي',
        titleEn: 'Ezzay',
        noteAr: 'أغنية منفردة (2011)',
        noteEn: 'Single (2011)',
      ),
      MounirSong(
        id: 'single_5',
        titleAr: 'القاهرة',
        titleEn: 'Al Qahira',
        noteAr: 'أغنية منفردة (2016)',
        noteEn: 'Single (2016)',
      ),
      MounirSong(
        id: 'single_6',
        titleAr: 'لِلّي',
        titleEn: 'Lelly',
        noteAr: 'أغنية منفردة (2022)',
        noteEn: 'Single (2022)',
      ),
      MounirSong(
        id: 'single_7',
        titleAr: 'ضيّ',
        titleEn: 'Day',
        noteAr: 'فيلم سيرة أهل الضيّ (2025)',
        noteEn: 'Seeret Ahl El Day Film (2025)',
      ),
    ],
  ),
];

int get totalSongsCount => kMounirAlbums.fold<int>(
  0,
  (int sum, MounirAlbum album) => sum + album.songs.length,
);
