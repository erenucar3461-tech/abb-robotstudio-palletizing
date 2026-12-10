# Endüstriyel Robotik: ABB RobotStudio ile Çok Katmanlı Paletleme (RAPID)

Bu projede, **ABB RobotStudio** simülasyon ortamında konveyör hattından gelen kutuların vakumlu tutucu (vacuum gripper) ile alınıp palet üzerine **3×2 dizilimle çok katmanlı** olarak yerleştirilmesi (palletizing) modellenmiş ve **RAPID** dili ile programlanmıştır.

## Sistem Bileşenleri ve İşleyiş
* **Konveyör Besleme Hattı:** Kutuların sabit alma noktasına (Pick Position) taşınması ve sensör tetiklemesi.
* **Vakumlu Tutucu (Vacuum Gripper):** Dijital giriş/çıkış (`DO` / `DI`) sinyalleri ile parça tutma ve bırakma kontrolü.
* **Yörünge ve Ofset Planlama:** Palet üzerindeki her bir sıra, sütun ve katman yüksekliği için `Offs` fonksiyonu kullanılarak dinamik hedef noktası hesaplaması.

## Simülasyon Görselleri

### 1. Konveyörden Kutu Alma (Pick)
![Kutu Alma](pick.png)

### 2. Palete Çok Katmanlı Dizilim (Place)
![Palete Dizilim](place.png)

## Dosya Yapısı
* `Module2.mod`: Robot kontrolcüsüne ait ana RAPID hareket ve paletleme kodları.
* `hafta9.rspag`: İstasyon, konveyör, sanal kontrolcü ve simülasyon mantığını içeren tam ABB RobotStudio Pack&Go paketi.
