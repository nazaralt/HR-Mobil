# HR-Mobil

# 📱 İnsan Kaynakları Personel Takip Sistemi
Bu uygulama, işletmelerin insan kaynakları süreçlerini uçtan uca dijitalleştirmek için Flutter kullanılarak geliştirilmiş modern bir mobil platformdur. Yönetici ve personel olmak üzere iki farklı yetkilendirme katmanıyla; izin süreçlerinden maaş takibine, kasa özetinden departman yönetimine kadar tüm İK operasyonlarını tek bir noktadan yönetme imkanı sunar.

# 📌 Proje Özellikleri
Giriş ve Yönetici Paneli: Kullanıcı doğrulaması ve yönetici işlevleri ile güvenli erişim sağlanır.

Personel İşlemleri: Tüm çalışanların listelenmesi, yeni personel ekleme, düzenleme ve silme fonksiyonları mevcuttur.

Maaş Yönetimi: Personel bazlı maaş bilgilerinin takibi ve net maaş hesaplama işlemleri yapılır.

İzin Takibi: Personelin izin talebi oluşturması; yöneticinin bekleyen izinleri onaylama veya reddetme mekanizması.

Departman Yönetimi: Şirket birimlerini tanımlama, düzenleme ve personelleri birimlere atama modülüdür.

Kasa Özeti: Toplam personel maliyeti, vergi/SGK dengesi ve departman bazlı maliyet dağılımının grafiksel analizi.

# 📂 Kullanılan Teknolojiler
Flutter & Dart: Çapraz platform mobil uygulama geliştirme dili.

VS Code: Uygulamanın geliştirildiği ana editör (IDE).

MySQL: Verilerin güvenli ve düzenli saklandığı merkezi veritabanı.

Responsive Tasarım: Modern, karanlık tema destekli ve kullanıcı dostu mobil arayüz.

# 🚀 Kullanım
Projeyi İndirin:[Tıklayın]( https://github.com/nazaralt/HR-Mobil/tree/main)

VS Code ile Açın: İndirdiğiniz klasörü Visual Studio Code editöründe açın.

Bağımlılıkları Yükleyin: Terminal üzerinden flutter pub get komutu ile kütüphaneleri yükleyin.

Veritabanı Ayarları: Gerekli MySQL bağlantı ayarlarını DatabaseHelper.cs veya ilgili yapılandırma dosyasından yapın.

Uygulamayı Çalıştırın: Emülatör veya gerçek cihaz üzerinden uygulamayı başlatarak giriş yapın.


# 🎯 Projenin Temel Hedefleri

🏢 Merkezi Yönetim: Personel, departman ve izin süreçlerini tek bir dijital ekosistemde toplamak.

⚖️ Finansal Şeffaflık: Karmaşık maaş hesaplamalarını (vergi, SGK, mesai, kesintiler) hatasız ve şeffaf bir şekilde gerçekleştirmek.

📈 Karar Destek Mekanizması: Gerçek zamanlı kasa özetleri ve bütçe aşım uyarıları ile yönetime stratejik veriler sunmak.

🤝 Çalışan Bağlılığı: Personelin kendi bordrosuna ve izin süreçlerine erişimini sağlayarak güven ortamı oluşturmak.


# 🛠️ Modüller ve Kullanım Amaçları

👥 Personel ve Organizasyon Yönetimi

Departman Yapılandırması: Şirketin departmanlarını oluşturma, çalışan sayılarını izleme ve hiyerarşiyi yönetme imkanı sunar.
Dijital Personel Kartları: İletişim bilgileri, pozisyon ve departman verilerini içeren kapsamlı bir çalışan veritabanı sağlar.

💰 Finans ve Bordro Modülü

Dinamik Maaş Hesaplama: Brüt maaştan nete gidiş yolunda mesai ücreti, yan haklar, primler ve yasal kesintileri (SGK, Gelir Vergisi, BES) otomatik hesaplar.
Kümülatif Vergi Takibi: Yıl içindeki vergi matrahını takip ederek yasal uyumluluğu korur.
Banka Entegrasyon Hazırlığı: IBAN ve banka bilgilerini yöneterek ödeme listelerinin oluşturulmasını sağlar.

📊 Kasa ve Bütçe Denetimi

KPI İzleme: Toplam personel maliyeti ve vergi yükünü anlık kartlarla raporlar.
Akıllı Bütçe Kontrolü: Belirlenen bütçe sınırı aşıldığında görsel uyarı mekanizmasını devreye sokar.
Ödeme Takvimi: Maaş ve resmi ödemelere (SGK/Vergi) kalan günü takip eder.

🗓️ İzin ve Zaman Yönetimi

Onay İş Akışı: Personelden gelen taleplerin yönetici onayından geçmesini sağlayan hiyerarşik yapı sunar.
Entegre Kesinti Sistemi: Onaylanan ücretsiz izinlerin maaş bordrosuna otomatik yansımasını sağlar.

🛡️ Güvenlik ve Yetkilendirme

Rol Bazlı Erişim (RBAC): Sistem, kullanıcıları HR (Yönetici) ve Employee (Personel) olarak ayırır.
Veri İzolasyonu: Personeller sadece kendi maaş ve izin verilerini görebilirken, kasa ve tüm personel verileri sadece İK yetkililerine açıktır.

🎨 Görsel Teknoloji Yığını
Arayüz: Modern Glassmorphism tasarımı ve dinamik gradyanlar.
Framework: Cross-platform destekli Flutter.
Mimari: Temiz kod prensiplerine uygun servis tabanlı yapı (SalaryService) ve merkezi veri yönetimi (MockDb).
