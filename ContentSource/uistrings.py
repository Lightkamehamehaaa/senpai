# Interface translations for Senpai's buttons, tabs and headings (lesson content stays English).
# First drafts written for this app; have a native speaker check each language before release.
# Run: python3 uistrings.py  -> writes uistrings.json (web demo) and ../JapaneseApp/Localizable.xcstrings (iOS)
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
KEYS = ["Home", "Words", "Kana·Kanji", "Grammar", "Read", "Search", "Settings", "Back", "Review", "Stats",
 "Begin", "Skip", "Next", "Done", "Check", "Close", "Learn", "Quiz", "Start the tour", "Start learning",
 "Again", "Hard", "Good", "Easy", "Today's study", "day streak", "cards today", "Levels", "Beginner", "Elementary",
 "Intermediate", "Upper intermediate", "Hiragana", "Katakana", "Kanji", "Where would you like to start?", "How cards work", "Your daily goal", "Find your way", "Button language",
 "App language", "Look and sound", "Study", "Reading help", "Daily goal (cards)", "Sound effects", "Haptics", "Sound and speech", "Moving backgrounds", "Intro music",
 "Credits", "Privacy", "No data collected", "Reset all progress", "Reset", "Replay", "Play", "Open", "Your week", "Stamp book",
 "Correct", "Not quite", "All", "New", "Due", "Learning", "Mastered", "Stories", "Reading", "Mock test"]
L = {}
def add(code, native, s):
    parts = [x.strip() for x in s.strip().split('|')]
    assert len(parts) == len(KEYS), (code, len(parts))
    L[code] = {'native': native, 'strings': parts}

add('hi', 'हिन्दी', """होम|शब्द|काना·कांजी|व्याकरण|पढ़ें|खोजें|सेटिंग्स|वापस|दोहराएँ|आँकड़े|
शुरू करें|छोड़ें|आगे|हो गया|जाँचें|बंद करें|सीखें|क्विज़|टूर शुरू करें|सीखना शुरू करें|
फिर से|कठिन|अच्छा|आसान|आज की पढ़ाई|दिन लगातार|आज के कार्ड|स्तर|शुरुआती|प्रारंभिक|
मध्यम|उच्च मध्यम|हिरागाना|काताकाना|कांजी|आप कहाँ से शुरू करना चाहेंगे?|कार्ड कैसे काम करते हैं|आपका रोज़ का लक्ष्य|रास्ता जानें|बटन की भाषा|
ऐप की भाषा|रूप और आवाज़|पढ़ाई|पढ़ने में मदद|रोज़ का लक्ष्य (कार्ड)|ध्वनि प्रभाव|कंपन|ध्वनि और बोली|चलती पृष्ठभूमि|परिचय संगीत|
आभार|गोपनीयता|कोई डेटा नहीं लिया जाता|सारी प्रगति मिटाएँ|रीसेट|फिर चलाएँ|चलाएँ|खोलें|आपका सप्ताह|स्टैम्प बुक|
सही|पूरी तरह सही नहीं|सभी|नए|बाकी|सीख रहे हैं|पक्के|कहानियाँ|पठन|मॉक टेस्ट""")
add('kn', 'ಕನ್ನಡ', """ಮುಖಪುಟ|ಪದಗಳು|ಕಾನಾ·ಕಾಂಜಿ|ವ್ಯಾಕರಣ|ಓದಿ|ಹುಡುಕಿ|ಸೆಟ್ಟಿಂಗ್‌ಗಳು|ಹಿಂದೆ|ಪುನರಾವರ್ತನೆ|ಅಂಕಿಅಂಶಗಳು|
ಪ್ರಾರಂಭಿಸಿ|ಬಿಟ್ಟುಬಿಡಿ|ಮುಂದೆ|ಮುಗಿಯಿತು|ಪರಿಶೀಲಿಸಿ|ಮುಚ್ಚಿ|ಕಲಿಯಿರಿ|ರಸಪ್ರಶ್ನೆ|ಪರಿಚಯ ಪ್ರವಾಸ ಆರಂಭಿಸಿ|ಕಲಿಯಲು ಆರಂಭಿಸಿ|
ಮತ್ತೆ|ಕಷ್ಟ|ಒಳ್ಳೆಯದು|ಸುಲಭ|ಇಂದಿನ ಅಧ್ಯಯನ|ದಿನಗಳ ಸರಣಿ|ಇಂದಿನ ಕಾರ್ಡ್‌ಗಳು|ಹಂತಗಳು|ಆರಂಭಿಕ|ಪ್ರಾಥಮಿಕ|
ಮಧ್ಯಮ|ಉನ್ನತ ಮಧ್ಯಮ|ಹಿರಾಗಾನಾ|ಕಾಟಕಾನಾ|ಕಾಂಜಿ|ನೀವು ಎಲ್ಲಿಂದ ಆರಂಭಿಸಲು ಬಯಸುತ್ತೀರಿ?|ಕಾರ್ಡ್‌ಗಳು ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತವೆ|ನಿಮ್ಮ ದೈನಂದಿನ ಗುರಿ|ದಾರಿ ತಿಳಿಯಿರಿ|ಬಟನ್ ಭಾಷೆ|
ಆ್ಯಪ್ ಭಾಷೆ|ನೋಟ ಮತ್ತು ಧ್ವನಿ|ಅಧ್ಯಯನ|ಓದಲು ಸಹಾಯ|ದೈನಂದಿನ ಗುರಿ (ಕಾರ್ಡ್‌ಗಳು)|ಧ್ವನಿ ಪರಿಣಾಮಗಳು|ಕಂಪನ|ಧ್ವನಿ ಮತ್ತು ಮಾತು|ಚಲಿಸುವ ಹಿನ್ನೆಲೆಗಳು|ಪರಿಚಯ ಸಂಗೀತ|
ಕೃತಜ್ಞತೆಗಳು|ಗೌಪ್ಯತೆ|ಯಾವುದೇ ಡೇಟಾ ಸಂಗ್ರಹಿಸುವುದಿಲ್ಲ|ಎಲ್ಲಾ ಪ್ರಗತಿಯನ್ನು ಅಳಿಸಿ|ಮರುಹೊಂದಿಸಿ|ಮತ್ತೆ ನೋಡಿ|ಪ್ಲೇ ಮಾಡಿ|ತೆರೆಯಿರಿ|ನಿಮ್ಮ ವಾರ|ಸ್ಟಾಂಪ್ ಪುಸ್ತಕ|
ಸರಿ|ಸ್ವಲ್ಪ ತಪ್ಪು|ಎಲ್ಲಾ|ಹೊಸ|ಬಾಕಿ|ಕಲಿಯುತ್ತಿರುವುದು|ಕರಗತ|ಕಥೆಗಳು|ಓದುವಿಕೆ|ಅಣಕು ಪರೀಕ್ಷೆ""")
add('ta', 'தமிழ்', """முகப்பு|சொற்கள்|கானா·கஞ்சி|இலக்கணம்|படி|தேடு|அமைப்புகள்|பின்|மீள்பார்வை|புள்ளிவிவரம்|
தொடங்கு|தவிர்|அடுத்து|முடிந்தது|சரிபார்|மூடு|கற்றுக்கொள்|வினாடி வினா|சுற்றுப்பார்வையைத் தொடங்கு|கற்கத் தொடங்கு|
மீண்டும்|கடினம்|நன்று|எளிது|இன்றைய படிப்பு|நாள் தொடர்|இன்றைய அட்டைகள்|நிலைகள்|தொடக்கநிலை|அடிப்படை|
இடைநிலை|உயர் இடைநிலை|ஹிரகானா|கடகானா|கஞ்சி|எங்கிருந்து தொடங்க விரும்புகிறீர்கள்?|அட்டைகள் எப்படி வேலை செய்கின்றன|உங்கள் தினசரி இலக்கு|வழி அறியுங்கள்|பொத்தான் மொழி|
செயலி மொழி|தோற்றமும் ஒலியும்|படிப்பு|படிக்க உதவி|தினசரி இலக்கு (அட்டைகள்)|ஒலி விளைவுகள்|அதிர்வு|ஒலியும் பேச்சும்|நகரும் பின்னணிகள்|அறிமுக இசை|
நன்றி|தனியுரிமை|எந்தத் தரவும் சேகரிக்கப்படுவதில்லை|எல்லா முன்னேற்றத்தையும் அழி|மீட்டமை|மீண்டும் இயக்கு|இயக்கு|திற|உங்கள் வாரம்|முத்திரைப் புத்தகம்|
சரி|சற்று தவறு|அனைத்தும்|புதியவை|நிலுவையில்|கற்றுக்கொண்டிருப்பவை|தேர்ச்சி பெற்றவை|கதைகள்|வாசிப்பு|மாதிரித் தேர்வு""")
add('te', 'తెలుగు', """హోమ్|పదాలు|కానా·కాంజీ|వ్యాకరణం|చదవండి|వెతకండి|సెట్టింగ్‌లు|వెనుకకు|పునశ్చరణ|గణాంకాలు|
ప్రారంభించండి|దాటవేయండి|తదుపరి|పూర్తయింది|తనిఖీ చేయండి|మూసివేయండి|నేర్చుకోండి|క్విజ్|పరిచయ పర్యటన ప్రారంభించండి|నేర్చుకోవడం ప్రారంభించండి|
మళ్ళీ|కష్టం|బాగుంది|సులభం|ఈరోజు చదువు|రోజుల వరుస|ఈరోజు కార్డులు|స్థాయిలు|ప్రారంభ|ప్రాథమిక|
మధ్యస్థ|ఉన్నత మధ్యస్థ|హిరగానా|కటకానా|కాంజీ|మీరు ఎక్కడ నుండి ప్రారంభించాలనుకుంటున్నారు?|కార్డులు ఎలా పనిచేస్తాయి|మీ రోజువారీ లక్ష్యం|దారి తెలుసుకోండి|బటన్ భాష|
యాప్ భాష|రూపం మరియు శబ్దం|చదువు|చదవడానికి సహాయం|రోజువారీ లక్ష్యం (కార్డులు)|శబ్ద ప్రభావాలు|కంపనం|శబ్దం మరియు మాట|కదిలే నేపథ్యాలు|పరిచయ సంగీతం|
కృతజ్ఞతలు|గోప్యత|ఎటువంటి డేటా సేకరించబడదు|మొత్తం పురోగతిని తుడిచివేయండి|రీసెట్|మళ్ళీ చూడండి|ప్లే చేయండి|తెరవండి|మీ వారం|స్టాంప్ పుస్తకం|
సరైనది|కొంచెం తప్పు|అన్నీ|కొత్తవి|బాకీ|నేర్చుకుంటున్నవి|నేర్చుకున్నవి|కథలు|పఠనం|మాక్ టెస్ట్""")
add('ne', 'नेपाली', """गृहपृष्ठ|शब्दहरू|काना·कान्जी|व्याकरण|पढ्नुहोस्|खोज्नुहोस्|सेटिङहरू|पछाडि|दोहोर्‍याउनुहोस्|तथ्याङ्क|
सुरु गर्नुहोस्|छोड्नुहोस्|अर्को|सकियो|जाँच्नुहोस्|बन्द गर्नुहोस्|सिक्नुहोस्|क्विज|भ्रमण सुरु गर्नुहोस्|सिक्न सुरु गर्नुहोस्|
फेरि|गाह्रो|राम्रो|सजिलो|आजको अध्ययन|दिनको निरन्तरता|आजका कार्डहरू|तहहरू|सुरुवाती|प्रारम्भिक|
मध्यम|उच्च मध्यम|हिरागाना|काताकाना|कान्जी|तपाईं कहाँबाट सुरु गर्न चाहनुहुन्छ?|कार्डहरूले कसरी काम गर्छन्|तपाईंको दैनिक लक्ष्य|बाटो पत्ता लगाउनुहोस्|बटनको भाषा|
एपको भाषा|रूप र आवाज|अध्ययन|पढ्न सहायता|दैनिक लक्ष्य (कार्ड)|ध्वनि प्रभाव|कम्पन|ध्वनि र बोली|चल्ने पृष्ठभूमि|परिचय सङ्गीत|
आभार|गोपनीयता|कुनै डेटा सङ्कलन गरिँदैन|सबै प्रगति मेटाउनुहोस्|रिसेट|फेरि चलाउनुहोस्|चलाउनुहोस्|खोल्नुहोस्|तपाईंको हप्ता|छाप पुस्तिका|
सही|अलिकति मिलेन|सबै|नयाँ|बाँकी|सिक्दै|पोख्त|कथाहरू|पठन|नमुना परीक्षा""")
add('es', 'Español', """Inicio|Palabras|Kana·Kanji|Gramática|Leer|Buscar|Ajustes|Atrás|Repaso|Estadísticas|
Empezar|Saltar|Siguiente|Listo|Comprobar|Cerrar|Aprender|Prueba|Empezar el recorrido|Empezar a aprender|
Otra vez|Difícil|Bien|Fácil|Estudio de hoy|días de racha|tarjetas hoy|Niveles|Principiante|Elemental|
Intermedio|Intermedio alto|Hiragana|Katakana|Kanji|¿Por dónde quieres empezar?|Cómo funcionan las tarjetas|Tu meta diaria|Cómo moverte|Idioma de los botones|
Idioma de la app|Aspecto y sonido|Estudio|Ayuda de lectura|Meta diaria (tarjetas)|Efectos de sonido|Vibración|Sonido y voz|Fondos animados|Música de inicio|
Créditos|Privacidad|No se recogen datos|Borrar todo el progreso|Restablecer|Volver a ver|Reproducir|Abrir|Tu semana|Libro de sellos|
Correcto|Casi|Todas|Nuevas|Pendientes|Aprendiendo|Dominadas|Historias|Lectura|Examen de prueba""")
add('fr', 'Français', """Accueil|Mots|Kana·Kanji|Grammaire|Lire|Rechercher|Réglages|Retour|Révision|Statistiques|
Commencer|Passer|Suivant|Terminé|Vérifier|Fermer|Apprendre|Quiz|Commencer la visite|Commencer à apprendre|
À revoir|Difficile|Bien|Facile|Étude du jour|jours d'affilée|cartes aujourd'hui|Niveaux|Débutant|Élémentaire|
Intermédiaire|Intermédiaire avancé|Hiragana|Katakana|Kanji|Par où voulez-vous commencer ?|Comment marchent les cartes|Votre objectif du jour|Se repérer|Langue des boutons|
Langue de l'app|Apparence et son|Étude|Aide à la lecture|Objectif du jour (cartes)|Effets sonores|Vibrations|Son et voix|Fonds animés|Musique d'intro|
Crédits|Confidentialité|Aucune donnée collectée|Effacer toute la progression|Réinitialiser|Revoir|Écouter|Ouvrir|Votre semaine|Carnet de tampons|
Correct|Pas tout à fait|Toutes|Nouvelles|À réviser|En cours|Maîtrisées|Histoires|Lecture|Examen blanc""")
add('de', 'Deutsch', """Start|Wörter|Kana·Kanji|Grammatik|Lesen|Suchen|Einstellungen|Zurück|Wiederholen|Statistik|
Los geht's|Überspringen|Weiter|Fertig|Prüfen|Schließen|Lernen|Quiz|Tour starten|Mit dem Lernen beginnen|
Nochmal|Schwer|Gut|Leicht|Heute lernen|Tage in Folge|Karten heute|Stufen|Anfänger|Grundstufe|
Mittelstufe|Obere Mittelstufe|Hiragana|Katakana|Kanji|Wo möchtest du anfangen?|So funktionieren die Karten|Dein Tagesziel|Zurechtfinden|Sprache der Schaltflächen|
App-Sprache|Aussehen und Klang|Lernen|Lesehilfe|Tagesziel (Karten)|Soundeffekte|Haptik|Ton und Sprache|Bewegte Hintergründe|Intro-Musik|
Danksagungen|Datenschutz|Keine Datenerfassung|Gesamten Fortschritt löschen|Zurücksetzen|Erneut ansehen|Abspielen|Öffnen|Deine Woche|Stempelheft|
Richtig|Nicht ganz|Alle|Neu|Fällig|Am Lernen|Gelernt|Geschichten|Leseübungen|Probetest""")
add('pt-BR', 'Português (Brasil)', """Início|Palavras|Kana·Kanji|Gramática|Ler|Buscar|Ajustes|Voltar|Revisão|Estatísticas|
Começar|Pular|Próximo|Pronto|Verificar|Fechar|Aprender|Quiz|Começar o tour|Começar a aprender|
De novo|Difícil|Bom|Fácil|Estudo de hoje|dias seguidos|cartões hoje|Níveis|Iniciante|Básico|
Intermediário|Intermediário avançado|Hiragana|Katakana|Kanji|Por onde você quer começar?|Como os cartões funcionam|Sua meta diária|Como se localizar|Idioma dos botões|
Idioma do app|Aparência e som|Estudo|Ajuda de leitura|Meta diária (cartões)|Efeitos sonoros|Vibração|Som e fala|Fundos animados|Música de abertura|
Créditos|Privacidade|Nenhum dado coletado|Apagar todo o progresso|Redefinir|Rever|Tocar|Abrir|Sua semana|Livro de carimbos|
Correto|Quase|Todas|Novas|Pendentes|Aprendendo|Dominadas|Histórias|Leitura|Simulado""")
add('it', 'Italiano', """Home|Parole|Kana·Kanji|Grammatica|Leggi|Cerca|Impostazioni|Indietro|Ripasso|Statistiche|
Inizia|Salta|Avanti|Fatto|Controlla|Chiudi|Impara|Quiz|Inizia il tour|Inizia a imparare|
Di nuovo|Difficile|Bene|Facile|Studio di oggi|giorni di fila|carte oggi|Livelli|Principiante|Elementare|
Intermedio|Intermedio avanzato|Hiragana|Katakana|Kanji|Da dove vuoi iniziare?|Come funzionano le carte|Il tuo obiettivo giornaliero|Come orientarsi|Lingua dei pulsanti|
Lingua dell'app|Aspetto e suono|Studio|Aiuto alla lettura|Obiettivo giornaliero (carte)|Effetti sonori|Vibrazione|Suono e voce|Sfondi animati|Musica introduttiva|
Riconoscimenti|Privacy|Nessun dato raccolto|Azzera tutti i progressi|Azzera|Rivedi|Riproduci|Apri|La tua settimana|Libretto dei timbri|
Giusto|Non proprio|Tutte|Nuove|Da ripassare|In corso|Imparate|Storie|Lettura|Simulazione d'esame""")
add('id', 'Bahasa Indonesia', """Beranda|Kata|Kana·Kanji|Tata bahasa|Baca|Cari|Pengaturan|Kembali|Ulasan|Statistik|
Mulai|Lewati|Berikutnya|Selesai|Periksa|Tutup|Pelajari|Kuis|Mulai tur|Mulai belajar|
Lagi|Sulit|Bagus|Mudah|Belajar hari ini|hari beruntun|kartu hari ini|Tingkat|Pemula|Dasar|
Menengah|Menengah atas|Hiragana|Katakana|Kanji|Mau mulai dari mana?|Cara kerja kartu|Target harianmu|Kenali aplikasi|Bahasa tombol|
Bahasa aplikasi|Tampilan dan suara|Belajar|Bantuan membaca|Target harian (kartu)|Efek suara|Getaran|Suara dan ucapan|Latar bergerak|Musik pembuka|
Kredit|Privasi|Tidak ada data yang dikumpulkan|Hapus semua kemajuan|Atur ulang|Putar ulang|Putar|Buka|Minggumu|Buku stempel|
Benar|Belum tepat|Semua|Baru|Jatuh tempo|Sedang dipelajari|Dikuasai|Cerita|Bacaan|Ujian latihan""")
add('vi', 'Tiếng Việt', """Trang chủ|Từ vựng|Kana·Kanji|Ngữ pháp|Đọc|Tìm kiếm|Cài đặt|Quay lại|Ôn tập|Thống kê|
Bắt đầu|Bỏ qua|Tiếp|Xong|Kiểm tra|Đóng|Học|Câu đố|Bắt đầu hướng dẫn|Bắt đầu học|
Lại|Khó|Tốt|Dễ|Học hôm nay|ngày liên tiếp|thẻ hôm nay|Cấp độ|Sơ cấp|Cơ bản|
Trung cấp|Trung cao cấp|Hiragana|Katakana|Kanji|Bạn muốn bắt đầu từ đâu?|Cách thẻ hoạt động|Mục tiêu hằng ngày|Làm quen với ứng dụng|Ngôn ngữ nút|
Ngôn ngữ ứng dụng|Giao diện và âm thanh|Học tập|Hỗ trợ đọc|Mục tiêu hằng ngày (thẻ)|Hiệu ứng âm thanh|Rung|Âm thanh và giọng nói|Hình nền chuyển động|Nhạc mở đầu|
Ghi công|Quyền riêng tư|Không thu thập dữ liệu|Xóa toàn bộ tiến độ|Đặt lại|Xem lại|Phát|Mở|Tuần của bạn|Sổ tem|
Đúng|Chưa đúng|Tất cả|Mới|Đến hạn|Đang học|Đã thuộc|Truyện|Đọc hiểu|Thi thử""")
add('th', 'ไทย', """หน้าหลัก|คำศัพท์|คานะ·คันจิ|ไวยากรณ์|อ่าน|ค้นหา|การตั้งค่า|กลับ|ทบทวน|สถิติ|
เริ่ม|ข้าม|ถัดไป|เสร็จ|ตรวจคำตอบ|ปิด|เรียน|แบบทดสอบ|เริ่มแนะนำการใช้งาน|เริ่มเรียน|
อีกครั้ง|ยาก|ดี|ง่าย|การเรียนวันนี้|วันติดต่อกัน|การ์ดวันนี้|ระดับ|เริ่มต้น|พื้นฐาน|
กลาง|กลางค่อนสูง|ฮิรางานะ|คาตาคานะ|คันจิ|อยากเริ่มจากตรงไหน?|การ์ดทำงานอย่างไร|เป้าหมายรายวัน|ทำความรู้จักแอป|ภาษาของปุ่ม|
ภาษาของแอป|หน้าตาและเสียง|การเรียน|ตัวช่วยการอ่าน|เป้าหมายรายวัน (การ์ด)|เสียงประกอบ|การสั่น|เสียงและการพูด|พื้นหลังเคลื่อนไหว|เพลงเปิด|
เครดิต|ความเป็นส่วนตัว|ไม่เก็บข้อมูลใดๆ|ล้างความคืบหน้าทั้งหมด|รีเซ็ต|ดูอีกครั้ง|เล่น|เปิด|สัปดาห์ของคุณ|สมุดสะสมตรา|
ถูกต้อง|ยังไม่ถูก|ทั้งหมด|ใหม่|ถึงกำหนด|กำลังเรียน|จำได้แล้ว|เรื่องสั้น|การอ่าน|ข้อสอบจำลอง""")
add('ko', '한국어', """홈|단어|가나·한자|문법|읽기|검색|설정|뒤로|복습|통계|
시작하기|건너뛰기|다음|완료|확인|닫기|배우기|퀴즈|둘러보기 시작|학습 시작|
다시|어려움|좋음|쉬움|오늘의 학습|일 연속|오늘의 카드|레벨|입문|초급|
중급|중상급|히라가나|가타카나|한자|어디서부터 시작할까요?|카드 사용법|하루 목표|둘러보기|버튼 언어|
앱 언어|화면과 소리|학습|읽기 도움|하루 목표(카드)|효과음|햅틱|소리와 음성|움직이는 배경|인트로 음악|
크레딧|개인정보 보호|수집하는 데이터 없음|모든 진행 상황 초기화|초기화|다시 보기|재생|열기|이번 주|스탬프북|
정답|아쉬워요|전체|새 카드|복습 예정|학습 중|마스터|이야기|독해|모의고사""")
add('zh-Hans', '简体中文', """首页|单词|假名·汉字|语法|阅读|搜索|设置|返回|复习|统计|
开始|跳过|下一步|完成|检查|关闭|学习|测验|开始导览|开始学习|
重来|困难|良好|简单|今日学习|天连续|今日卡片|级别|入门|初级|
中级|中高级|平假名|片假名|汉字|你想从哪里开始？|卡片怎么用|每日目标|认识应用|按钮语言|
应用语言|外观与声音|学习|阅读辅助|每日目标（卡片）|音效|触感反馈|声音与语音|动态背景|开场音乐|
致谢|隐私|不收集任何数据|清除全部进度|重置|重播|播放|打开|你的一周|印章本|
正确|差一点|全部|新卡|待复习|学习中|已掌握|故事|阅读理解|模拟考试""")
add('zh-Hant', '繁體中文', """首頁|單字|假名·漢字|文法|閱讀|搜尋|設定|返回|複習|統計|
開始|略過|下一步|完成|檢查|關閉|學習|測驗|開始導覽|開始學習|
重來|困難|良好|簡單|今日學習|天連續|今日卡片|級別|入門|初級|
中級|中高級|平假名|片假名|漢字|你想從哪裡開始？|卡片怎麼用|每日目標|認識 App|按鈕語言|
App 語言|外觀與聲音|學習|閱讀輔助|每日目標（卡片）|音效|觸覺回饋|聲音與語音|動態背景|開場音樂|
致謝|隱私|不收集任何資料|清除全部進度|重設|重播|播放|開啟|你的一週|集章本|
正確|差一點|全部|新卡|待複習|學習中|已掌握|故事|閱讀理解|模擬考""")

if __name__ == '__main__':
    out = {'keys': KEYS, 'langs': L}
    json.dump(out, open(os.path.join(HERE, 'uistrings.json'), 'w'), ensure_ascii=False, indent=0)
    cat = {'sourceLanguage': 'en', 'version': '1.0', 'strings': {}}
    for i, k in enumerate(KEYS):
        cat['strings'][k] = {'localizations': {c: {'stringUnit': {'state': 'needs_review', 'value': v['strings'][i]}} for c, v in L.items()}}
    json.dump(cat, open(os.path.join(HERE, '..', 'JapaneseApp', 'Localizable.xcstrings'), 'w'), ensure_ascii=False, indent=2)
    print('ok', len(KEYS), 'keys,', len(L), 'languages')
