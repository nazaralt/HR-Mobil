class MockDb {
  static final users = <Map<String, dynamic>>[
    {
      'id': 1,
      'username': 'nazar',
      'password': '0524',
      'role': 'HR',
      'calisanId': 1
    },
    {
      'id': 2,
      'username': 'ali',
      'password': '1234',
      'role': 'EMP',
      'calisanId': 2
    },
  ];

  static final departmanlar = <Map<String, dynamic>>[
    {'id': 1, 'ad': 'İnsan Kaynakları', 'aciklama': 'IK birimi'},
    {'id': 2, 'ad': 'Muhasebe', 'aciklama': 'Muhasebe birimi'},
    {'id': 3, 'ad': 'Satış', 'aciklama': 'Satış birimi'},
    {'id': 4, 'ad': 'Yazılım', 'aciklama': 'Yazılım geliştirme'},
    {'id': 5, 'ad': 'Pazarlama', 'aciklama': 'Pazarlama birimi'},
    {'id': 6, 'ad': 'Üretim', 'aciklama': 'Üretim departmanı'},
    {'id': 7, 'ad': 'Kalite Kontrol', 'aciklama': 'Kalite kontrol birimi'},
    {'id': 8, 'ad': 'Lojistik', 'aciklama': 'Lojistik ve dağıtım'},
    {'id': 9, 'ad': 'İnsan Kaynakları', 'aciklama': 'İK ve personel yönetimi'},
    {'id': 10, 'ad': 'Finans', 'aciklama': 'Finansal işler'},
    {'id': 11, 'ad': 'AR-GE', 'aciklama': 'Araştırma ve geliştirme'},
    {'id': 12, 'ad': 'IT', 'aciklama': 'Bilgi teknolojileri'},
    {'id': 13, 'ad': 'Müşteri Hizmetleri', 'aciklama': 'Müşteri destek'},
    {'id': 14, 'ad': 'Satın Alma', 'aciklama': 'Satın alma departmanı'},
    {'id': 15, 'ad': 'İnsan Kaynakları', 'aciklama': 'İK operasyonları'},
    {'id': 16, 'ad': 'Operasyon', 'aciklama': 'Operasyonel işler'},
    {'id': 17, 'ad': 'Güvenlik', 'aciklama': 'Güvenlik birimi'},
    {'id': 18, 'ad': 'Eğitim', 'aciklama': 'Eğitim ve gelişim'},
    {'id': 19, 'ad': 'Hukuk', 'aciklama': 'Hukuk işleri'},
    {'id': 20, 'ad': 'İletişim', 'aciklama': 'Kurumsal iletişim'},
    {'id': 21, 'ad': 'Proje Yönetimi', 'aciklama': 'Proje koordinasyonu'},
    {'id': 22, 'ad': 'Dijital Pazarlama', 'aciklama': 'Dijital pazarlama'},
    {'id': 23, 'ad': 'İnsan Kaynakları', 'aciklama': 'İK stratejisi'},
    {'id': 24, 'ad': 'Satış Destek', 'aciklama': 'Satış destek ekibi'},
    {'id': 25, 'ad': 'Müşteri Deneyimi', 'aciklama': 'Müşteri deneyimi'},
  ];

  static final calisanlar = <Map<String, dynamic>>[
    {
      'id': 1,
      'ad': 'Nazar',
      'soyad': 'Altuntaş',
      'email': 'nazar@ornek.com',
      'telefon': '5551112233',
      'pozisyon': 'İK Uzmanı',
      'departmanId': 1,
      'izinToplam': 14,
      'izinKullanilan': 2,
    },
    {
      'id': 2,
      'ad': 'Ali',
      'soyad': 'Yılmaz',
      'email': 'ali@ornek.com',
      'telefon': '5554445566',
      'pozisyon': 'Yazılım Geliştirici',
      'departmanId': 4,
      'izinToplam': 14,
      'izinKullanilan': 5,
    },
    {
      'id': 3,
      'ad': 'Ayşe',
      'soyad': 'Demir',
      'email': 'ayse.demir@ornek.com',
      'telefon': '5552223344',
      'pozisyon': 'Muhasebeci',
      'departmanId': 2,
      'izinToplam': 14,
      'izinKullanilan': 3,
    },
    {
      'id': 4,
      'ad': 'Mehmet',
      'soyad': 'Kaya',
      'email': 'mehmet.kaya@ornek.com',
      'telefon': '5553334455',
      'pozisyon': 'Satış Temsilcisi',
      'departmanId': 3,
      'izinToplam': 14,
      'izinKullanilan': 7,
    },
    {
      'id': 5,
      'ad': 'Zeynep',
      'soyad': 'Şahin',
      'email': 'zeynep.sahin@ornek.com',
      'telefon': '5554445566',
      'pozisyon': 'Pazarlama Uzmanı',
      'departmanId': 5,
      'izinToplam': 14,
      'izinKullanilan': 4,
    },
    {
      'id': 6,
      'ad': 'Can',
      'soyad': 'Özkan',
      'email': 'can.ozkan@ornek.com',
      'telefon': '5555556677',
      'pozisyon': 'Üretim Müdürü',
      'departmanId': 6,
      'izinToplam': 14,
      'izinKullanilan': 6,
    },
    {
      'id': 7,
      'ad': 'Elif',
      'soyad': 'Arslan',
      'email': 'elif.arslan@ornek.com',
      'telefon': '5556667788',
      'pozisyon': 'Kalite Kontrol Uzmanı',
      'departmanId': 7,
      'izinToplam': 14,
      'izinKullanilan': 2,
    },
    {
      'id': 8,
      'ad': 'Burak',
      'soyad': 'Çelik',
      'email': 'burak.celik@ornek.com',
      'telefon': '5557778899',
      'pozisyon': 'Lojistik Koordinatörü',
      'departmanId': 8,
      'izinToplam': 14,
      'izinKullanilan': 5,
    },
    {
      'id': 9,
      'ad': 'Selin',
      'soyad': 'Yıldız',
      'email': 'selin.yildiz@ornek.com',
      'telefon': '5558889900',
      'pozisyon': 'İK Uzmanı',
      'departmanId': 9,
      'izinToplam': 14,
      'izinKullanilan': 3,
    },
    {
      'id': 10,
      'ad': 'Emre',
      'soyad': 'Aydın',
      'email': 'emre.aydin@ornek.com',
      'telefon': '5559990011',
      'pozisyon': 'Finans Uzmanı',
      'departmanId': 10,
      'izinToplam': 14,
      'izinKullanilan': 4,
    },
    {
      'id': 11,
      'ad': 'Deniz',
      'soyad': 'Kurt',
      'email': 'deniz.kurt@ornek.com',
      'telefon': '5550001122',
      'pozisyon': 'AR-GE Mühendisi',
      'departmanId': 11,
      'izinToplam': 14,
      'izinKullanilan': 6,
    },
    {
      'id': 12,
      'ad': 'Kerem',
      'soyad': 'Doğan',
      'email': 'kerem.dogan@ornek.com',
      'telefon': '5551112234',
      'pozisyon': 'IT Uzmanı',
      'departmanId': 12,
      'izinToplam': 14,
      'izinKullanilan': 5,
    },
    {
      'id': 13,
      'ad': 'Gizem',
      'soyad': 'Polat',
      'email': 'gizem.polat@ornek.com',
      'telefon': '5552223345',
      'pozisyon': 'Müşteri Temsilcisi',
      'departmanId': 13,
      'izinToplam': 14,
      'izinKullanilan': 7,
    },
    {
      'id': 14,
      'ad': 'Onur',
      'soyad': 'Şen',
      'email': 'onur.sen@ornek.com',
      'telefon': '5553334456',
      'pozisyon': 'Satın Alma Uzmanı',
      'departmanId': 14,
      'izinToplam': 14,
      'izinKullanilan': 3,
    },
    {
      'id': 15,
      'ad': 'Burcu',
      'soyad': 'Aktaş',
      'email': 'burcu.aktas@ornek.com',
      'telefon': '5554445567',
      'pozisyon': 'İK Müdürü',
      'departmanId': 15,
      'izinToplam': 14,
      'izinKullanilan': 4,
    },
    {
      'id': 16,
      'ad': 'Tolga',
      'soyad': 'Yılmaz',
      'email': 'tolga.yilmaz@ornek.com',
      'telefon': '5555556678',
      'pozisyon': 'Operasyon Müdürü',
      'departmanId': 16,
      'izinToplam': 14,
      'izinKullanilan': 6,
    },
    {
      'id': 17,
      'ad': 'Ceren',
      'soyad': 'Koç',
      'email': 'ceren.koc@ornek.com',
      'telefon': '5556667789',
      'pozisyon': 'Güvenlik Uzmanı',
      'departmanId': 17,
      'izinToplam': 14,
      'izinKullanilan': 2,
    },
    {
      'id': 18,
      'ad': 'Serkan',
      'soyad': 'Avcı',
      'email': 'serkan.avci@ornek.com',
      'telefon': '5557778890',
      'pozisyon': 'Eğitim Uzmanı',
      'departmanId': 18,
      'izinToplam': 14,
      'izinKullanilan': 5,
    },
    {
      'id': 19,
      'ad': 'Derya',
      'soyad': 'Bulut',
      'email': 'derya.bulut@ornek.com',
      'telefon': '5558889901',
      'pozisyon': 'Hukuk Müşaviri',
      'departmanId': 19,
      'izinToplam': 14,
      'izinKullanilan': 3,
    },
    {
      'id': 20,
      'ad': 'Furkan',
      'soyad': 'Güneş',
      'email': 'furkan.gunes@ornek.com',
      'telefon': '5559990012',
      'pozisyon': 'İletişim Uzmanı',
      'departmanId': 20,
      'izinToplam': 14,
      'izinKullanilan': 4,
    },
    {
      'id': 21,
      'ad': 'İrem',
      'soyad': 'Taş',
      'email': 'irem.tas@ornek.com',
      'telefon': '5550001123',
      'pozisyon': 'Proje Yöneticisi',
      'departmanId': 21,
      'izinToplam': 14,
      'izinKullanilan': 7,
    },
    {
      'id': 22,
      'ad': 'Okan',
      'soyad': 'Kara',
      'email': 'okan.kara@ornek.com',
      'telefon': '5551112235',
      'pozisyon': 'Dijital Pazarlama Uzmanı',
      'departmanId': 22,
      'izinToplam': 14,
      'izinKullanilan': 5,
    },
    {
      'id': 23,
      'ad': 'Pınar',
      'soyad': 'Erdem',
      'email': 'pinar.erdem@ornek.com',
      'telefon': '5552223346',
      'pozisyon': 'İK Analisti',
      'departmanId': 23,
      'izinToplam': 14,
      'izinKullanilan': 4,
    },
    {
      'id': 24,
      'ad': 'Uğur',
      'soyad': 'Özdemir',
      'email': 'ugur.ozdemir@ornek.com',
      'telefon': '5553334457',
      'pozisyon': 'Satış Destek Uzmanı',
      'departmanId': 24,
      'izinToplam': 14,
      'izinKullanilan': 6,
    },
    {
      'id': 25,
      'ad': 'Seda',
      'soyad': 'Çınar',
      'email': 'seda.cinar@ornek.com',
      'telefon': '5554445568',
      'pozisyon': 'Müşteri Deneyimi Uzmanı',
      'departmanId': 25,
      'izinToplam': 14,
      'izinKullanilan': 3,
    },
  ];

  static final izinTur = <Map<String, dynamic>>[
    {'id': 1, 'ad': 'Yıllık İzin'},
    {'id': 2, 'ad': 'Hastalık İzni'},
    {'id': 3, 'ad': 'Mazeret İzni'},
    {'id': 4, 'ad': 'Ücretsiz İzin'},
  ];

  // durum: PENDING | ONAYLANDI | REDDEDİLDİ
  static final izinTalep = <Map<String, dynamic>>[
    {
      'id': 1,
      'calisanId': 2,
      'izinTurId': 1,
      'baslangic': '2025-12-20',
      'bitis': '2025-12-22',
      'aciklama': 'Aile ziyareti',
      'durum': 'PENDING',
      'createdAt': '2025-12-17',
    },
    // Çalışan 1 - İK (Nazar)
    {
      'id': 2,
      'calisanId': 1,
      'izinTurId': 1,
      'baslangic': '2024-07-15',
      'bitis': '2024-07-20',
      'aciklama': 'Yaz tatili',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-01',
    },
    {
      'id': 3,
      'calisanId': 1,
      'izinTurId': 2,
      'baslangic': '2024-10-05',
      'bitis': '2024-10-05',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-04',
    },
    {
      'id': 4,
      'calisanId': 1,
      'izinTurId': 3,
      'baslangic': '2024-11-20',
      'bitis': '2024-11-20',
      'aciklama': 'Özel mazeret',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-11-15',
    },
    // Çalışan 2 - Yazılım (Ali)
    {
      'id': 5,
      'calisanId': 2,
      'izinTurId': 1,
      'baslangic': '2024-08-10',
      'bitis': '2024-08-15',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-01',
    },
    {
      'id': 6,
      'calisanId': 2,
      'izinTurId': 2,
      'baslangic': '2024-09-12',
      'bitis': '2024-09-13',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-11',
    },
    {
      'id': 7,
      'calisanId': 2,
      'izinTurId': 1,
      'baslangic': '2024-12-25',
      'bitis': '2024-12-30',
      'aciklama': 'Yılbaşı tatili',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-12-10',
    },
    // Çalışan 3 - Muhasebe (Ayşe)
    {
      'id': 8,
      'calisanId': 3,
      'izinTurId': 1,
      'baslangic': '2024-06-20',
      'bitis': '2024-06-25',
      'aciklama': 'Yaz tatili',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-10',
    },
    {
      'id': 9,
      'calisanId': 3,
      'izinTurId': 3,
      'baslangic': '2024-09-05',
      'bitis': '2024-09-05',
      'aciklama': 'Ailevi mazeret',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-03',
    },
    // Çalışan 4 - Satış (Mehmet)
    {
      'id': 10,
      'calisanId': 4,
      'izinTurId': 1,
      'baslangic': '2024-07-01',
      'bitis': '2024-07-10',
      'aciklama': 'Uzun tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-20',
    },
    {
      'id': 11,
      'calisanId': 4,
      'izinTurId': 2,
      'baslangic': '2024-10-15',
      'bitis': '2024-10-16',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-14',
    },
    {
      'id': 12,
      'calisanId': 4,
      'izinTurId': 1,
      'baslangic': '2024-11-01',
      'bitis': '2024-11-05',
      'aciklama': 'Tatil talebi',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-10-25',
    },
    // Çalışan 5 - Pazarlama (Zeynep)
    {
      'id': 13,
      'calisanId': 5,
      'izinTurId': 1,
      'baslangic': '2024-08-20',
      'bitis': '2024-08-25',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-10',
    },
    {
      'id': 14,
      'calisanId': 5,
      'izinTurId': 3,
      'baslangic': '2024-09-30',
      'bitis': '2024-09-30',
      'aciklama': 'Özel gün',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-25',
    },
    // Çalışan 6 - Üretim (Can)
    {
      'id': 15,
      'calisanId': 6,
      'izinTurId': 1,
      'baslangic': '2024-07-25',
      'bitis': '2024-08-05',
      'aciklama': 'Uzun tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-15',
    },
    {
      'id': 16,
      'calisanId': 6,
      'izinTurId': 2,
      'baslangic': '2024-10-10',
      'bitis': '2024-10-12',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-09',
    },
    // Çalışan 7 - Kalite Kontrol (Elif)
    {
      'id': 17,
      'calisanId': 7,
      'izinTurId': 1,
      'baslangic': '2024-06-15',
      'bitis': '2024-06-20',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-05',
    },
    {
      'id': 18,
      'calisanId': 7,
      'izinTurId': 3,
      'baslangic': '2024-11-10',
      'bitis': '2024-11-10',
      'aciklama': 'Mazeret',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-11-05',
    },
    // Çalışan 8 - Lojistik (Burak)
    {
      'id': 19,
      'calisanId': 8,
      'izinTurId': 1,
      'baslangic': '2024-08-05',
      'bitis': '2024-08-12',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-25',
    },
    {
      'id': 20,
      'calisanId': 8,
      'izinTurId': 2,
      'baslangic': '2024-09-20',
      'bitis': '2024-09-21',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-19',
    },
    {
      'id': 21,
      'calisanId': 8,
      'izinTurId': 1,
      'baslangic': '2024-12-15',
      'bitis': '2024-12-20',
      'aciklama': 'Yılbaşı öncesi tatil',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-12-01',
    },
    // Çalışan 9 - İK (Selin)
    {
      'id': 22,
      'calisanId': 9,
      'izinTurId': 1,
      'baslangic': '2024-07-10',
      'bitis': '2024-07-15',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-01',
    },
    {
      'id': 23,
      'calisanId': 9,
      'izinTurId': 3,
      'baslangic': '2024-10-25',
      'bitis': '2024-10-25',
      'aciklama': 'Özel mazeret',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-20',
    },
    // Çalışan 10 - Finans (Emre)
    {
      'id': 24,
      'calisanId': 10,
      'izinTurId': 1,
      'baslangic': '2024-08-15',
      'bitis': '2024-08-22',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-05',
    },
    {
      'id': 25,
      'calisanId': 10,
      'izinTurId': 2,
      'baslangic': '2024-11-05',
      'bitis': '2024-11-07',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-11-04',
    },
    // Çalışan 11 - AR-GE (Deniz)
    {
      'id': 26,
      'calisanId': 11,
      'izinTurId': 1,
      'baslangic': '2024-06-25',
      'bitis': '2024-07-05',
      'aciklama': 'Uzun tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-15',
    },
    {
      'id': 27,
      'calisanId': 11,
      'izinTurId': 1,
      'baslangic': '2024-09-15',
      'bitis': '2024-09-20',
      'aciklama': 'Tatil',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-09-05',
    },
    // Çalışan 12 - IT (Kerem)
    {
      'id': 28,
      'calisanId': 12,
      'izinTurId': 1,
      'baslangic': '2024-07-20',
      'bitis': '2024-07-27',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-10',
    },
    {
      'id': 29,
      'calisanId': 12,
      'izinTurId': 2,
      'baslangic': '2024-10-08',
      'bitis': '2024-10-09',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-07',
    },
    // Çalışan 13 - Müşteri Hizmetleri (Gizem)
    {
      'id': 30,
      'calisanId': 13,
      'izinTurId': 1,
      'baslangic': '2024-08-01',
      'bitis': '2024-08-08',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-20',
    },
    {
      'id': 31,
      'calisanId': 13,
      'izinTurId': 3,
      'baslangic': '2024-09-25',
      'bitis': '2024-09-25',
      'aciklama': 'Mazeret',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-20',
    },
    {
      'id': 32,
      'calisanId': 13,
      'izinTurId': 1,
      'baslangic': '2024-11-15',
      'bitis': '2024-11-20',
      'aciklama': 'Tatil talebi',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-11-05',
    },
    // Çalışan 14 - Satın Alma (Onur)
    {
      'id': 33,
      'calisanId': 14,
      'izinTurId': 1,
      'baslangic': '2024-07-05',
      'bitis': '2024-07-10',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-25',
    },
    {
      'id': 34,
      'calisanId': 14,
      'izinTurId': 2,
      'baslangic': '2024-10-20',
      'bitis': '2024-10-21',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-19',
    },
    // Çalışan 15 - İK (Burcu)
    {
      'id': 35,
      'calisanId': 15,
      'izinTurId': 1,
      'baslangic': '2024-08-25',
      'bitis': '2024-09-01',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-15',
    },
    {
      'id': 36,
      'calisanId': 15,
      'izinTurId': 3,
      'baslangic': '2024-11-01',
      'bitis': '2024-11-01',
      'aciklama': 'Özel gün',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-28',
    },
    // Çalışan 16 - Operasyon (Tolga)
    {
      'id': 37,
      'calisanId': 16,
      'izinTurId': 1,
      'baslangic': '2024-06-30',
      'bitis': '2024-07-08',
      'aciklama': 'Uzun tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-20',
    },
    {
      'id': 38,
      'calisanId': 16,
      'izinTurId': 2,
      'baslangic': '2024-09-18',
      'bitis': '2024-09-19',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-17',
    },
    {
      'id': 39,
      'calisanId': 16,
      'izinTurId': 1,
      'baslangic': '2024-12-10',
      'bitis': '2024-12-15',
      'aciklama': 'Tatil',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-12-01',
    },
    // Çalışan 17 - Güvenlik (Ceren)
    {
      'id': 40,
      'calisanId': 17,
      'izinTurId': 1,
      'baslangic': '2024-07-15',
      'bitis': '2024-07-18',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-05',
    },
    {
      'id': 41,
      'calisanId': 17,
      'izinTurId': 3,
      'baslangic': '2024-10-30',
      'bitis': '2024-10-30',
      'aciklama': 'Mazeret',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-10-25',
    },
    // Çalışan 18 - Eğitim (Serkan)
    {
      'id': 42,
      'calisanId': 18,
      'izinTurId': 1,
      'baslangic': '2024-08-10',
      'bitis': '2024-08-17',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-30',
    },
    {
      'id': 43,
      'calisanId': 18,
      'izinTurId': 2,
      'baslangic': '2024-11-12',
      'bitis': '2024-11-13',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-11-11',
    },
    // Çalışan 19 - Hukuk (Derya)
    {
      'id': 44,
      'calisanId': 19,
      'izinTurId': 1,
      'baslangic': '2024-07-30',
      'bitis': '2024-08-05',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-20',
    },
    {
      'id': 45,
      'calisanId': 19,
      'izinTurId': 3,
      'baslangic': '2024-09-15',
      'bitis': '2024-09-15',
      'aciklama': 'Özel mazeret',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-10',
    },
    // Çalışan 20 - İletişim (Furkan)
    {
      'id': 46,
      'calisanId': 20,
      'izinTurId': 1,
      'baslangic': '2024-08-12',
      'bitis': '2024-08-19',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-02',
    },
    {
      'id': 47,
      'calisanId': 20,
      'izinTurId': 2,
      'baslangic': '2024-10-05',
      'bitis': '2024-10-06',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-04',
    },
    // Çalışan 21 - Proje Yönetimi (İrem)
    {
      'id': 48,
      'calisanId': 21,
      'izinTurId': 1,
      'baslangic': '2024-06-20',
      'bitis': '2024-07-02',
      'aciklama': 'Uzun tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-10',
    },
    {
      'id': 49,
      'calisanId': 21,
      'izinTurId': 1,
      'baslangic': '2024-09-10',
      'bitis': '2024-09-15',
      'aciklama': 'Tatil',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-09-01',
    },
    {
      'id': 50,
      'calisanId': 21,
      'izinTurId': 2,
      'baslangic': '2024-11-20',
      'bitis': '2024-11-22',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-11-19',
    },
    // Çalışan 22 - Dijital Pazarlama (Okan)
    {
      'id': 51,
      'calisanId': 22,
      'izinTurId': 1,
      'baslangic': '2024-08-05',
      'bitis': '2024-08-12',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-25',
    },
    {
      'id': 52,
      'calisanId': 22,
      'izinTurId': 3,
      'baslangic': '2024-10-15',
      'bitis': '2024-10-15',
      'aciklama': 'Mazeret',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-10-10',
    },
    // Çalışan 23 - İK (Pınar)
    {
      'id': 53,
      'calisanId': 23,
      'izinTurId': 1,
      'baslangic': '2024-07-22',
      'bitis': '2024-07-28',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-07-12',
    },
    {
      'id': 54,
      'calisanId': 23,
      'izinTurId': 2,
      'baslangic': '2024-09-28',
      'bitis': '2024-09-29',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-27',
    },
    // Çalışan 24 - Satış Destek (Uğur)
    {
      'id': 55,
      'calisanId': 24,
      'izinTurId': 1,
      'baslangic': '2024-08-18',
      'bitis': '2024-08-25',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-08-08',
    },
    {
      'id': 56,
      'calisanId': 24,
      'izinTurId': 1,
      'baslangic': '2024-10-25',
      'bitis': '2024-10-30',
      'aciklama': 'Tatil talebi',
      'durum': 'REDDEDİLDİ',
      'createdAt': '2024-10-15',
    },
    {
      'id': 57,
      'calisanId': 24,
      'izinTurId': 2,
      'baslangic': '2024-11-08',
      'bitis': '2024-11-10',
      'aciklama': 'Hastalık',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-11-07',
    },
    // Çalışan 25 - Müşteri Deneyimi (Seda)
    {
      'id': 58,
      'calisanId': 25,
      'izinTurId': 1,
      'baslangic': '2024-07-08',
      'bitis': '2024-07-13',
      'aciklama': 'Tatil',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-06-28',
    },
    {
      'id': 59,
      'calisanId': 25,
      'izinTurId': 3,
      'baslangic': '2024-09-22',
      'bitis': '2024-09-22',
      'aciklama': 'Özel gün',
      'durum': 'ONAYLANDI',
      'createdAt': '2024-09-17',
    },
  ];

  static int _reqId = 200;
  static int _depId = 1000;
  static int _leaveTypeId = 2000;
  static int _empId = 100;

  // ---------- AUTH ----------
  static Map<String, dynamic>? findUser(String u, String p) {
    try {
      return users.firstWhere((x) =>
          (x['username'] ?? '').toString().toLowerCase() == u.toLowerCase() &&
          (x['password'] ?? '').toString() == p);
    } catch (_) {
      return null;
    }
  }

  // ---------- HELPERS ----------
  static Map<String, dynamic>? employeeById(int id) {
    try {
      return calisanlar.firstWhere((e) => e['id'] == id);
    } catch (_) {
      return null;
    }
  }

  static String departmentName(int depId) {
    try {
      return departmanlar.firstWhere((d) => d['id'] == depId)['ad'].toString();
    } catch (_) {
      return '-';
    }
  }

  static String leaveTypeName(int typeId) {
    try {
      return izinTur.firstWhere((t) => t['id'] == typeId)['ad'].toString();
    } catch (_) {
      return 'İzin';
    }
  }

  static int departmentEmployeeCount(int depId) {
    return calisanlar.where((c) => c['departmanId'] == depId).length;
  }

  // ---------- LEAVE REQUESTS ----------
  static List<Map<String, dynamic>> requestsForEmployee(int calisanId) {
    final list = izinTalep.where((r) => r['calisanId'] == calisanId).toList();
    list.sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    return list;
  }

  static List<Map<String, dynamic>> pendingRequests() {
    final list = izinTalep.where((r) => r['durum'] == 'PENDING').toList();
    list.sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    return list;
  }

  static List<Map<String, dynamic>> processedRequests() {
    final list = izinTalep
        .where((r) => r['durum'] == 'ONAYLANDI' || r['durum'] == 'REDDEDİLDİ')
        .toList();
    list.sort((a, b) => (b['id'] as int).compareTo(a['id'] as int));
    return list;
  }

  static Map<String, dynamic> createRequest({
    required int calisanId,
    required int izinTurId,
    required String baslangic,
    required String bitis,
    required String aciklama,
  }) {
    final req = {
      'id': _reqId++,
      'calisanId': calisanId,
      'izinTurId': izinTurId,
      'baslangic': baslangic,
      'bitis': bitis,
      'aciklama': aciklama,
      'durum': 'PENDING',
      'createdAt': DateTime.now().toIso8601String(),
    };
    izinTalep.insert(0, req);
    return req;
  }

  static void setRequestStatus(int requestId, String status) {
    final idx = izinTalep.indexWhere((r) => r['id'] == requestId);
    if (idx != -1) {
      izinTalep[idx] = {...izinTalep[idx], 'durum': status};
    }
  }

  // ---------- DEPARTMENTS CRUD ----------
  static void addDepartment({required String ad, required String aciklama}) {
    departmanlar.add({'id': _depId++, 'ad': ad, 'aciklama': aciklama});
  }

  static void updateDepartment(
      {required int id, required String ad, required String aciklama}) {
    final idx = departmanlar.indexWhere((d) => d['id'] == id);
    if (idx != -1) {
      departmanlar[idx] = {'id': id, 'ad': ad, 'aciklama': aciklama};
    }
  }

  static bool deleteDepartment(int id) {
    // departmanda çalışan varsa silme
    if (departmentEmployeeCount(id) > 0) return false;

    final before = departmanlar.length;
    departmanlar.removeWhere((d) => d['id'] == id);
    return departmanlar.length < before;
  }

  // ---------- LEAVE TYPES CRUD ----------
  static void addLeaveType(String ad) {
    izinTur.add({'id': _leaveTypeId++, 'ad': ad});
  }

  static void updateLeaveType({required int id, required String ad}) {
    final idx = izinTur.indexWhere((t) => t['id'] == id);
    if (idx != -1) izinTur[idx] = {'id': id, 'ad': ad};
  }

  static bool deleteLeaveType(int id) {
    // bu türle talep varsa silme
    final used = izinTalep.any((r) => r['izinTurId'] == id);
    if (used) return false;

    final before = izinTur.length;
    izinTur.removeWhere((t) => t['id'] == id);
    return izinTur.length < before;
  }

  // ---------- EMPLOYEE UPDATE (PROFILE) ----------
  static void updateEmployeeContact({
    required int id,
    required String email,
    required String telefon,
  }) {
    final idx = calisanlar.indexWhere((e) => e['id'] == id);
    if (idx != -1) {
      calisanlar[idx] = {
        ...calisanlar[idx],
        'email': email,
        'telefon': telefon
      };
    }
  }

  // ---------- EMPLOYEE CRUD ----------
  static void addEmployee({
    required String ad,
    required String soyad,
    required String email,
    required String telefon,
    required String pozisyon,
    required int departmanId,
  }) {
    calisanlar.add({
      'id': _empId++,
      'ad': ad,
      'soyad': soyad,
      'email': email,
      'telefon': telefon,
      'pozisyon': pozisyon,
      'departmanId': departmanId,
      'izinToplam': 14,
      'izinKullanilan': 0,
    });
  }

  static void updateEmployee({
    required int id,
    required String ad,
    required String soyad,
    required String email,
    required String telefon,
    required String pozisyon,
  }) {
    final idx = calisanlar.indexWhere((e) => e['id'] == id);
    if (idx != -1) {
      calisanlar[idx] = {
        ...calisanlar[idx],
        'ad': ad,
        'soyad': soyad,
        'email': email,
        'telefon': telefon,
        'pozisyon': pozisyon,
      };
    }
  }

  static bool deleteEmployee(int id) {
    // bu personelin izin talebi varsa silme
    final hasRequests = izinTalep.any((r) => r['calisanId'] == id);
    if (hasRequests) return false;

    final before = calisanlar.length;
    calisanlar.removeWhere((e) => e['id'] == id);
    return calisanlar.length < before;
  }

  // ---------- SALARY DATA ----------
  // Maaş bilgileri: calisanId -> maaş bilgileri
  static final maasBilgileri = <int, Map<String, dynamic>>{
    1: {
      'baseSalary': 25000.0, // Brüt maaş
      'iban': 'TR330006100519786457841326',
      'bankaAdi': 'Ziraat Bankası',
      'vergiDilimi': 0.15, // %15 vergi dilimi
    },
    2: {
      'baseSalary': 30000.0,
      'iban': 'TR320001000000000000000001',
      'bankaAdi': 'İş Bankası',
      'vergiDilimi': 0.20,
    },
    3: {
      'baseSalary': 22000.0,
      'iban': 'TR330006200000000000000002',
      'bankaAdi': 'Garanti BBVA',
      'vergiDilimi': 0.15,
    },
    4: {
      'baseSalary': 28000.0,
      'iban': 'TR330006300000000000000003',
      'bankaAdi': 'Akbank',
      'vergiDilimi': 0.20,
    },
    5: {
      'baseSalary': 26000.0,
      'iban': 'TR330006400000000000000004',
      'bankaAdi': 'Yapı Kredi',
      'vergiDilimi': 0.15,
    },
  };

  // Aylık bordro kayıtları: ay-yil -> calisanId -> bordro
  static final bordroKayitlari = <String, Map<int, Map<String, dynamic>>>{
    '2024-12': {
      1: {
        'odemeTarihi': '2024-12-31',
        'brutMaas': 25000.0,
        'netMaas': 21250.0,
        'durum': 'ODENDI',
      },
      2: {
        'odemeTarihi': '2024-12-31',
        'brutMaas': 30000.0,
        'netMaas': 24000.0,
        'durum': 'ODENDI',
      },
    },
  };

  // Aylık ek ödemeler ve kesintiler: ay-yil -> calisanId -> detaylar
  static final maasDetaylari = <String, Map<int, Map<String, dynamic>>>{
    '2024-12': {
      1: {
        'mesaiSaatleri': 10.0,
        'mesaiKatsayisi': 1.5,
        'yanHaklar': 500.0,
        'prim': 0.0,
        'besKesintisi': 250.0,
        'avansMahsup': 0.0,
        'eksikGunCezasi': 0.0,
      },
      2: {
        'mesaiSaatleri': 15.0,
        'mesaiKatsayisi': 2.0,
        'yanHaklar': 800.0,
        'prim': 2000.0,
        'besKesintisi': 300.0,
        'avansMahsup': 0.0,
        'eksikGunCezasi': 0.0,
      },
    },
  };

  static Map<String, dynamic>? getMaasBilgisi(int calisanId) {
    return maasBilgileri[calisanId];
  }

  static Map<String, dynamic>? getSonBordro(int calisanId) {
    // En son bordroyu bul
    final sortedKeys = bordroKayitlari.keys.toList()
      ..sort((a, b) => b.compareTo(a));
    
    for (final key in sortedKeys) {
      final bordro = bordroKayitlari[key]?[calisanId];
      if (bordro != null) return {...bordro, 'ayYil': key};
    }
    return null;
  }

  static Map<String, dynamic>? getMaasDetaylari(int calisanId, String ayYil) {
    return maasDetaylari[ayYil]?[calisanId];
  }

  static void saveBordro({
    required int calisanId,
    required String ayYil,
    required Map<String, dynamic> bordro,
    required Map<String, dynamic> detaylar,
  }) {
    if (bordroKayitlari[ayYil] == null) {
      bordroKayitlari[ayYil] = {};
    }
    bordroKayitlari[ayYil]![calisanId] = bordro;

    if (maasDetaylari[ayYil] == null) {
      maasDetaylari[ayYil] = {};
    }
    maasDetaylari[ayYil]![calisanId] = detaylar;
  }

  static void updateMaasBilgisi({
    required int calisanId,
    required double baseSalary,
    required String iban,
    required String bankaAdi,
  }) {
    maasBilgileri[calisanId] = {
      ...(maasBilgileri[calisanId] ?? {}),
      'baseSalary': baseSalary,
      'iban': iban,
      'bankaAdi': bankaAdi,
    };
  }

  // ---------- KASA / BÜTÇE YÖNETİMİ ----------
  // Aylık bütçe tanımları: ay-yil -> bütçe tutarı
  static final butceTanimlari = <String, double>{
    '2024-12': 1000000.0, // 1 milyon TL
    '2025-01': 1050000.0,
  };

  // Ödeme takvimi: ay-yil -> ödeme günleri
  static final odemeTakvimi = <String, Map<String, int>>{
    '2024-12': {
      'maasGunu': 1,
      'sgkOdemeGunu': 26,
      'vergiOdemeGunu': 15,
    },
    '2025-01': {
      'maasGunu': 1,
      'sgkOdemeGunu': 26,
      'vergiOdemeGunu': 15,
    },
  };

  static double? getButce(String ayYil) {
    return butceTanimlari[ayYil];
  }

  static void setButce(String ayYil, double tutar) {
    butceTanimlari[ayYil] = tutar;
  }

  static Map<String, int> getOdemeTakvimi(String ayYil) {
    return odemeTakvimi[ayYil] ?? {
      'maasGunu': 1,
      'sgkOdemeGunu': 26,
      'vergiOdemeGunu': 15,
    };
  }

  static void setOdemeTakvimi(String ayYil, Map<String, int> takvim) {
    odemeTakvimi[ayYil] = takvim;
  }
}

class MockDB {
  // ------------------ DEPARTMANLAR ------------------
  static List<Map<String, dynamic>> departmanlar = [
    {'id': 1, 'ad': 'İnsan Kaynakları'},
    {'id': 2, 'ad': 'Yazılım'},
    {'id': 3, 'ad': 'Muhasebe'},
    {'id': 4, 'ad': 'Satış'},
  ];

  // ------------------ PERSONELLER ------------------
  static List<Map<String, dynamic>> calisanlar = [
    {
      'id': 1,
      'ad': 'Nazar',
      'soyad': 'Altuntaş',
      'departmanId': 1,
      'pozisyon': 'İK Uzmanı',
    },
    {
      'id': 2,
      'ad': 'Ali',
      'soyad': 'Yılmaz',
      'departmanId': 2,
      'pozisyon': 'Flutter Developer',
    },
  ];

  // ------------------ İZİN TÜRLERİ ------------------
  static List<Map<String, dynamic>> izinTur = [
    {'id': 1, 'ad': 'Yıllık İzin'},
    {'id': 2, 'ad': 'Mazeret İzni'},
    {'id': 3, 'ad': 'Hastalık İzni'},
  ];

  // ------------------ İZİN TALEPLERİ ------------------
  static List<Map<String, dynamic>> izinTalep = [
    {
      'id': 1,
      'employeeId': 2,
      'izinTurId': 1,
      'startDate': '2025-01-10',
      'endDate': '2025-01-15',
      'totalDays': 6,
      'status': 'PENDING',
    },
    {
      'id': 2,
      'employeeId': 2,
      'izinTurId': 2,
      'startDate': '2025-02-05',
      'endDate': '2025-02-05',
      'totalDays': 1,
      'status': 'APPROVED',
    },
  ];

  // ==================================================
  // ✅ ARANAN METOTLAR (HATALARI ÇÖZEN KISIM)
  // ==================================================

  static Map<String, dynamic>? getEmployeeById(int id) {
    try {
      return calisanlar.firstWhere((e) => e['id'] == id);
    } catch (_) {
      return null;
    }
  }

  static Map<String, dynamic>? getDepartmentById(int id) {
    try {
      return departmanlar.firstWhere((d) => d['id'] == id);
    } catch (_) {
      return null;
    }
  }

  static Map<String, dynamic>? getLeaveTypeById(int id) {
    try {
      return izinTur.firstWhere((t) => t['id'] == id);
    } catch (_) {
      return null;
    }
  }
}
