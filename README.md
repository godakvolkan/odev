# Web Testing API Collection - Report

- İsim: Volkan Godak
- Bölüm: Yazılım Mühendisliği (Öğrenci)
- Öğrenci No: 231118058
- GitHub: https://github.com/volkangodak (değiştirmeniz gerekiyorsa linki kendi hesabınızla güncelleyin)

## Proje Özeti
Bu çalışma, DummyJSON API üzerinde örnek uç noktalarla (products, auth) Postman Collection ve Newman ile test otomasyonu akışı sunar. Collection; pre-request ve test script’leri, JWT login akışı ve korumalı endpoint doğrulamasını içerir. Çalışmanın çıktıları HTML/JSON raporları ile görselleştirilmiştir.

## İçerik (Dosyalar)
- `collection.json`: 4 istek ve test akışları
  - 1) GET /products/1
  - 2) POST /auth/login (JWT alır ve `authToken` olarak kaydeder)
  - 3) GET /auth/me (Bearer {{authToken}} ile)
  - 4) GET /products?limit=10 (v1 senaryosu)
- `environment.json`: `baseUrl`, `authToken` vb. değişkenler
- `newman-report.html`: Newman HTML raporu
- `newman-report-htmlextra.html`: Gelişmiş HTML raporu
- `reports/newman-report.html`, `reports/newman-report.json`: Alternatif çıktı konumu
- `open-all-for-screens.ps1`: Raporları tek komutla açmak için yardımcı script

## Kurulum ve Çalıştırma
Yerel (önerilen):
```powershell
npm i -D newman newman-reporter-html newman-reporter-htmlextra
New-Item -ItemType Directory -Path reports -Force | Out-Null

# Temel
npx newman run collection.json

# HTML raporu
npx newman run collection.json `
  --reporters cli,html `
  --reporter-html-export newman-report.html

# Gelişmiş HTML raporu
npx newman run collection.json `
  --reporters cli,htmlextra `
  --reporter-htmlextra-export newman-report-htmlextra.html

# JSON + HTML birlikte
npx newman run collection.json `
  --reporters cli,html,json `
  --reporter-html-export reports/newman-report.html `
  --reporter-json-export reports/newman-report.json
```

Global kurulu Newman ile:
```powershell
newman run collection.json
newman run collection.json `
  --reporters cli,html `
  --reporter-html-export newman-report.html
```

## Postman’le Kullanım (Import)
- Postman → Import → `collection.json` dosyasını sürükle-bırak veya seç
- Environment oluşturun/aktif edin (`baseUrl=https://dummyjson.com`)
- İstekleri sırayla çalıştırın; login sonrası token otomatik kaydedilir

## Ekran Görüntüleri (Ödev)
Alınması önerilen screenshot’lar:
- Collection yapısı (sol panel)
- Her istek için: URL/Method, Headers, Body, Authorization (login için Bearer), Pre-request Script, Tests
- Test Results (geçen testler)
- Console (karşılaştırma logları)
- `newman-report-htmlextra.html` tam sayfa

Raporları hızlı açmak için:
```powershell
powershell -ExecutionPolicy Bypass -File .\open-all-for-screens.ps1
```

## Sonuçlar (Özet)
- Tüm istekler başarılı (200); login sonrası korumalı uç nokta doğrulandı
- Ortalama yanıt süresi ~200ms (Newman çıktılarına göre)
- HTML ve gelişmiş HTML raporları üretildi, JSON raporu opsiyonel olarak mevcut

## Notlar
- DummyJSON verisi değişebildiğinden birebir alan karşılaştırmaları esnetildi; tip/varlık ve temel şema kontrolleri yapılır.
- Gerekirse “strict” karşılaştırma senaryosu için ayrı bir `collection-strict.json` eklenebilir.
