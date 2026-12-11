Mail-Tool 0.54.0

- Neu Eigene Ablage für lokale Ordner und ihre Unterordner: Einzeldateien, SQLite-Mailbox oder mbox in data\Lokale Ordner (Extras > Einstellungen > Wartung). Voreinstellung bleibt die Ablage beim Konto der Nachricht; vorhandene Nachrichten ziehen nach Rückfrage um.
- Neu "Neuer Ordner" legt den Ordner wie in Thunderbird in "Lokale Ordner" an; neue lokale Ordner erscheinen sofort in der Ablage.
- Neu Datenbanken bereinigen (Einstellungen > Wartung): prüft und verdichtet alle SQLite-Dateien samt WAL-Dateien und komprimiert auf Wunsch die mbox-Dateien; mit Übersicht vorher und Bericht danach.
- Neu Konto-Einstellungen (F2) in Registerkarten: Allgemein, Posteingang, Postausgang, Abruf und Ablage; Wechsel mit Strg+Tab bzw. Strg+Bild ab/auf.
- Sicherheit: Ablage der lokalen Ordner nie im Ordner eines Kontos; Datenbanken bereinigen und key4.db aus Thunderbird-Profilen im geschützten Modus von SQLite.
