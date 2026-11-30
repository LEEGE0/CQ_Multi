# 크퀘 결투장 v0.1.0

User approved the supplied guide with "이대로 앱을 개발해보자". Build a separate Android app from the old 투기장 app.

- Native Android Java, minimum Android 11/API 30, accessibility screenshot and gesture APIs; no network permissions or external OCR service.
- Enter 결투 -> left 결투장. Before EVERY new 결투 입장 read the ticket numerator: >=1 enter; 0 invokes the separate no-ticket source hook. Unknown count means reread, never guess zero. After spending the last ticket, finish the already admitted match.
- Preserve preset team and goddess. Never open goddess selection. Use currently selected opponent; no unrequested opponent refresh/purchases.
- Start -> loading/VS -> repeat touches on two separate areas, continuing during battle. Reference full video 2340x1080: A (1930,855), B (1915,1020). Central 1920x1080 viewport starts at x210; map A (1720,855), B (1705,1020) to actual game viewport.
- Result -> 결투 준비 -> ticket check -> next entry. Loading and unreadable screens retry without finite retry exhaustion or a resume requirement.
- Quiz and no-ticket branch BOTH expose independent source integration hooks. Until each source is supplied, show waiting state and withhold general menu/combat input during the branch. No invented solving or branch actions.
- Crossed two-sword generated launcher icon.
- User controls start/stop, target game app, coordinate/interval settings; visible floating stop control. Input is limited to the explicitly selected game in foreground.
- v0.1.0 APK plus full source ZIP. Clearly report no on-device game validation and pending hook sources.

Approach: pure Java state/vision core plus a thin accessibility service, rather than fixed timing playback. Offline visual templates derive from the user's screenshots/video. Screen recognition and ticket recognition are tested against held-out provided frames. Settings and state handling remain independent of future hook implementations.
