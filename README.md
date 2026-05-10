# Turkish Word Crush (Kelime Ezme Oyunu) 🎮

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

Türkçe kelime haznenizi zorlayacak, dinamik mekaniklere ve eğlenceli jokerlere sahip modern bir mobil kelime bulmaca oyunu. Kocaeli Üniversitesi Yazılım Laboratuvarı II projesi kapsamında geliştirilmiştir.

## ✨ Özellikler

*   **Dinamik Grid Yapısı:** Kolay (10x10), Orta (8x8) ve Zor (6x6) seviyelerinde farklı oyun deneyimi.
*   **Türkçe Harf Frekansları:** Harfler rastgele değil, Türkçe dilindeki kullanım sıklıklarına göre üretilir (A, E, İ gibi harfler daha sık gelir).
*   **Gelişmiş Puanlama & Combo:** Sadece bulduğunuz kelime değil, kelimenin içindeki alt kelimelerden de puan kazanırsınız!
*   **Joker & Özel Güçler:** 
    *   🚀 Satır/Sütun Temizleyiciler
    *   💣 Alan Patlatma Bombaları
    *   🔄 Harf Karıştırma ve Yer Değiştirme
*   **Deadlock (Kilitlenme) Koruması:** Oyun kilitlendiğinde (hiç kelime kalmadığında) otomatik olarak tespit eder ve gridi yeniler.
*   **Detaylı İstatistikler:** En yüksek skorlar, bulunan kelime sayıları ve oyun geçmişi.

## 📸 Ekran Görüntüleri

| Ana Menü | Oyun Alanı | İstatistikler |
| :---: | :---: | :---: |
| ![Ana Menü](docs/screenshots/image2.png) | ![Oyun](docs/screenshots/image4.png) | ![Skor](docs/screenshots/image5.png) |

*(Görseller temsilidir, `docs/screenshots` klasöründe daha fazlasını bulabilirsiniz.)*

## 🛠️ Kurulum

1.  **Flutter SDK**'nın bilgisayarınızda yüklü olduğundan emin olun.
2.  Depoyu klonlayın:
    ```bash
    git clone https://github.com/sadikgolpekk/Turkish-Word-Crush.git
    ```
3.  Proje dizinine gidin ve bağımlılıkları yükleyin:
    ```bash
    flutter pub get
    ```
4.  Uygulamayı çalıştırın:
    ```bash
    flutter run
    ```

## 🧠 Algoritma Detayları

Oyunun kalbinde, her hamleden sonra grid üzerinde anlamlı bir kelime kalıp kalmadığını kontrol eden bir **DFS (Depth First Search)** algoritması yatar. Bu sayede oyuncu asla çözümsüz bir tabloyla baş başa kalmaz.

## 👥 Geliştiriciler

*   **Sadık Gölpek** - [GitHub](https://github.com/sadikgolpekk)
*   **Ali Kılınç**

## 📄 Lisans

Bu proje MIT Lisansı ile lisanslanmıştır. Daha fazla bilgi için [LICENSE](LICENSE) dosyasına bakınız.
