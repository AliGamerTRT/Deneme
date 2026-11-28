# Krediler — Ses Efektleri (Openverse / CC0)

Bu videodaki ses efektleri [Openverse API](https://api.openverse.org/v1/audio/) üzerinden,
`license=cc0` filtresiyle seçilmiştir (API anahtarı gerekmez). CC0 1.0 lisansı atıf
gerektirmese de, seçilen kayıtların künyesi gönüllü olarak aşağıda verilmiştir.

| # | Kayıt | Sanatçı | Lisans | Openverse ID | Kaynak sayfa | Dosya (önizleme) | Süre | Videoda kullanıldığı yer |
|---|-------|---------|--------|--------------|--------------|------------------|------|---------------------------|
| 1 | Deep Whoosh #1 | Kinoton | CC0 1.0 | `eab8a6e2-0ac8-4615-9e0d-ebde30523783` | https://freesound.org/people/Kinoton/sounds/351256 | https://cdn.freesound.org/previews/351/351256_2247456-hq.mp3 | 3,16 sn | 00:10,55 — kötü söz balonunun içine dalış (beyin sahnesine geçiş) |
| 2 | Clock ticking | olver | CC0 1.0 | `d4ea3ac7-2c73-44eb-9d80-e04d050a5d46` | https://freesound.org/people/olver/sounds/130388 | https://cdn.freesound.org/previews/130/130388_2037384-hq.mp3 | 5,92 sn (2,2 sn kullanıldı) | 00:08,85 — “saatlerce onu düşünürsün”, saat ibreleri |
| 3 | Phone vibration | Breviceps | CC0 1.0 | `b9eb1705-3921-4989-b5b0-0521c10dac02` | https://freesound.org/people/Breviceps/sounds/515295 | https://cdn.freesound.org/previews/515/515295_9159316-hq.mp3 | 1,06 sn | 00:39,55 — cevapsız mesaj sahnesi, telefon titremesi |
| 4 | paper flip 2.wav | gynation | CC0 1.0 | `43e2d82b-6473-4769-9dab-577bcf934d7b` | https://freesound.org/people/gynation/sounds/82378 | https://cdn.freesound.org/previews/82/82378_605154-hq.mp3 | 0,50 sn | 00:32,25 — terim afişi; 01:01,85 — fırtına bulutu kâğıt kuşlara dağılırken |

Sorgular (anahtarsız, herkese açık):

- `https://api.openverse.org/v1/audio/?q=whoosh&license=cc0`
- `https://api.openverse.org/v1/audio/?q=clock%20tick&license=cc0`
- `https://api.openverse.org/v1/audio/?q=paper&license=cc0`
- `https://api.openverse.org/v1/audio/?q=phone%20vibration&license=cc0`

## Üretim notu (şeffaflık)

Bu videonun üretildiği kum havuzu (sandbox) ortamında dış ağ yalnızca
`github.com`, `registry.npmjs.org` ve `pypi.org` adreslerine açıktı; Openverse API
sorguları bir web aracısı üzerinden yapılıp yukarıdaki kayıtlar seçilmiş olmasına
rağmen, Freesound CDN'indeki ses ikilileri (binary) bu ortamdan doğrudan
indirilemedi (GitHub Actions üzerinden indirme denemesi de GitHub App'in
`workflows` izni olmadığı için reddedildi).

Bu yüzden miksteki dört efekt, seçilen CC0 kayıtların **türüne, süresine ve
yerleşimine sadık kalınarak** yerel olarak sentezlendi (`sfx/*.wav`, üretim:
`work/prep_assets.py` içindeki sinyal işleme tarifi). Efektler anlatının altında,
az ve yerinde kullanıldı; hiçbiri konuşmayı bastırmıyor.

Orijinal CC0 dosyalarını kullanmak isterseniz: yukarıdaki “Dosya (önizleme)”
bağlantılarından indirip `sfx/openverse/` klasörüne `whoosh_deep.mp3`,
`clock_ticking.mp3`, `phone_vibration.mp3`, `paper_flip.mp3` adlarıyla koyun.
`build.sh`, bu dosyalar varsa onları, yoksa sentezlenmiş karşılıklarını kullanır.

## Diğer üretim kredileri

- **Anlatım sesi:** Depodaki ElevenLabs çıktısı
  (`ElevenLabs_2026-11-28T00_08_49_Jason - Energetic, Joyful and Friendly_eleven_v4.mp3`, 63,87 sn).
- **Zamanlama:** OpenAI Whisper **small** (CTranslate2 int8, faster-whisper),
  `word_timestamps=True`, dil `tr` → `transcript.json`. (Çapraz kontrol Vosk
  `vosk-model-small-tr-0.3` ile yapıldı.)
- **Yazı tipleri:** Anton, Oswald, Archivo — Fontsource üzerinden, Latin Extended
  alt kümeleri (Türkçe karakterler için), `assets/fonts/`.
- **Render:** Headless Chromium 158 (@sparticuz/chromium + puppeteer-core),
  her kare `window.seek(t)` ile → PNG → ffmpeg (libx264/AAC).
