# Neden Kötü Şeyleri Daha Çok Düşünürüz? — Kâğıt Poster (Hareketli Afiş)

Olumsuzluk yanlılığını anlatan, kâğıt poster estetiğinde, **dikey 1080×1920 / 30 fps**
bir motion-graphics videosu. Slayt gösterisi değildir: sahneler birbirinin içinden
doğar (balonun içine dalış → beyin; spot ışığı → savan güneşi; düşen ağırlık → telefon;
dağılan fırtına bulutu → kâğıt kuşlar ve filiz). Her fikir tek bir büyük illüstrasyonla
anlatılır; ekrandaki yazılar yalnızca kısa afiş başlıklarıdır — anlatım cümleleri
ekrana yazılmaz, yazılar okunurken sabit durur.

**Çıktı:** `output/neden-kotu-seyleri-daha-cok-dusunuruz_1080x1920.mp4` (63,87 sn)

## Tasarım sistemi

- **Zemin:** Krem kâğıt `#F3F0E6`, sabit ince gren (üretilmiş `assets/grain.png`, her karede aynı).
- **Mürekkepler:** Koyu `#111410`, zeytin `#68725F`, lime `#D5FA73`.
  Lime yalnızca vurgu olarak ya da koyu alanın içinde kullanılır.
- **Tipografi:** Kalın/dar başlıklarda **Anton**, etiketlerde **Oswald**, küçük
  metinlerde **Archivo** (Fontsource, Latin Extended — Türkçe karakterler tam).
- **Karakter:** Aynı kafa profili ilk ve son sahnede kitap ayracı gibi döner;
  lime nokta (“kötü düşünce tohumu”) film boyunca gezer: balonda → beyinde →
  çalıdaki gözlerde → terazide → telefonda → kalkanın altında → omuza düşen
  kâğıt top → filizin ucunda.

## Sahne akışı (anlatımla kilitli)

Zamanlar, Whisper kelime zamanlarından alınmıştır (`transcript.json`).

| Sahne | Süre | Anlatım | Görüntü |
|-------|------|---------|---------|
| 01 Başlık | 0,00–4,08 | “Neden kötü şeyleri daha çok düşünürüz? Hiç fark ettin mi?” | Afiş başlığı kelime kelime basılır; kafa profili, üstünde lime noktalı düşünce bulutu |
| 02 Gün / bir söz | 4,08–11,12 | “Onlarca güzel şey… ama biri kötü bir şey söylediğinde saatlerce…” | Halkasında güzel an rozetleri dönen güneş kararır; koyu konuşma balonu düşer, saat ibreleri hızlanır, kamera balonun içine dalar |
| 03 Beyin (koyu) | 11,12–19,72 | “Beynimiz mutluluktan önce hayatta kalmaya odaklanır.” | Koyu zeminde krem beyin çizimi; içinde lime nokta ve tarama spotu; “ÖNCE: HAYATTA KALMAK” basımı; kâğıt beyazı silme ile geçiş |
| 04 Savan | 19,72–32,30 | “Binlerce yıl önce atalarımız için tehlikeleri fark etmek…” | Akasya, atalar (birinde mızrak), çalıda açılan lime gözler, bakış çizgileri, çift baskı yankısı |
| 05 Terim | 32,30–39,50 | “Psikolojide buna olumsuzluk yanlılığı deniyor… bugün de sürüyor.” | “OLUMSUZLUK YANLILIĞI” afişi ve ağır basan terazi; ağırlık düşer, kamera onu izler |
| 06 Bugün | 39,50–46,78 | “Mesajına cevap vermediğinde… geçmişte yaptığın bir hatayı defalarca…” | Tek planda yatay kayan afiş şeridi: cevapsız mesaj (titreşen telefon, bekleme noktası) → eski hatayı çeviren döngü oku |
| 07 Kalkan | 46,78–52,76 | “…zihninin seni olası tehlikelere karşı hazırlama çabası” | Düşen tehlike noktalarını sektiren kubbe/kalkan; lime nokta güvenle altında |
| 08 Gerçek değil | 52,76–58,82 | “Aklına gelen her kötü düşünce gerçek değildir.” | Düşünce bulutu çatlar, ikiye ayrılır; içinden buruşuk kâğıt top omza düşer; “GERÇEK DEĞİL” basımı |
| 09 Final | 58,82–63,87 | “…henüz yaşanmamış sorunları bile sana yaşatır.” | Yaklaşan fırtına bulutu başa ulaşamadan kâğıt kuşlara dağılır; lime tohum filizlenir; “DÜŞÜNCE ≠ GERÇEK” |

Geçişlerin çoğu düz kesme ya da kamera hareketidir; özel geçiş yalnızca üç büyük
anda kullanılır: balona dalış (02→03), ışıkla silme (03→04), bulutun dağılması (09).

## Zamanlama nasıl çıkarıldı?

```bash
pip install faster-whisper            # Whisper small (CTranslate2 int8)
python3 work/whisper_run.py           # -> work/whisper_words.json (kelime zamanları)
```

- Süre, ses dosyasının kendisinden alındı: **63,87 sn** (44,1 kHz mono MP3).
- Model: OpenAI Whisper **small**, `language="tr"`, `word_timestamps=True`.
  Transkript `transcript.json` / `transcript.txt` içindedir (tek el düzeltmesi:
  “hayatı önem” → “hayati önem”). Vosk TR küçük modeliyle çapraz kontrol yapıldı.

## Önizleme (anlatımla birlikte, tarayıcıda)

```bash
python3 -m http.server 8000
# http://localhost:8000/index.html  → Oynat düğmesi anlatımla senkron çalışır;
# zaman çizelgesi kaydırıcısıyla herhangi bir ana gidilir (window.seek)
```

## Yeniden üretmek

```bash
npm install                  # @sparticuz/chromium, puppeteer-core, fontlar
./build.sh                   # frames/ render + ffmpeg ile MP4
SKIP_RENDER=1 ./build.sh     # sadece encode
```

- Her kare `window.seek(t)` (saniye) ile çizilir; `render.mjs` headless Chrome'da
  kare kare `f00000.png … f01916.png` üretir (1080×1920, 30 fps).
- **Chrome notu:** Herhangi bir sistem Chrome'u için `CHROME_PATH=/usr/bin/chromium ./build.sh`.
  Bu projenin üretildiği kum havuzunda Chrome, npm'deki @sparticuz/chromium
  paketiyle geldi; eksik kalan üç sistem kitaplığı (`libnspr4/libnss3/libnssutil3`)
  `work/chromelibs/lib` altına konur ve `render.mjs` bunu `LD_LIBRARY_PATH` ile
  kullanır. Normal bir makinede bu adım gerekmez.
- **ffmpeg notu:** Sistemde ffmpeg yoksa `tools/ffmpeg` ya da
  `pip install imageio-ffmpeg` çıktısı kullanılır (bkz. `build.sh`).

## Dosyalar

| Yol | Açıklama |
|-----|----------|
| `index.html` | Tüm animasyon (HTML/CSS/JS, `window.seek(t)`) |
| `assets/narration.mp3` | Anlatım (kök dizindeki ElevenLabs dosyasının kopyası; aslı da duruyor) |
| `assets/fonts/` | Anton / Oswald / Archivo (latin-ext) |
| `assets/grain.png` | Sabit kâğıt greni karosu |
| `transcript.json`, `transcript.txt` | Whisper çıktısı: cümle + kelime zamanları |
| `sfx/*.wav` | Kullanılan dört efekt (bkz. üretim notu) |
| `render.mjs` | Kare kare Chrome render'ı |
| `build.sh` | Render + miks + encode |
| `CREDITS.md` | Openverse CC0 künyeleri ve üretim notu |
| `output/` | Final MP4 + poster karesi |
