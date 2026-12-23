Mail-Tool 0.68.0

- Neu: Jede Ausführung des Konto-Assistenten schreibt ein eigenes Protokoll (`data\protocols\kontoassistent_JJJJ-MM-TT_HH-MM-SS.log`), auch ohne Debug-Protokoll – mit Seiten, Eingaben (Kennwortfelder nur „gesetzt“/„leer“), Einrichtungshilfe (Gmail, Microsoft, GMX …), Anmeldung im Browser, App-Passwort, Überwachung der Zwischenablage (nie der Inhalt) und dem Serverdialog von „Zugangsdaten prüfen“ (Anmeldedaten verborgen).
- Neu: Ansagen – bei eingeschalteter „Eigener Zeilenansage“ stellt „Zeilenansage zusammenstellen...“ (Extras → Ansagen → Einstellungen) die Ansage zusammen; neu ist eine eigene Vorlage mit Platzhaltern wie {betreff}, {von}, {datum}, {ungelesen}, {anhangnamen}.
- Neu: Ansagen auf Knopfdruck – Strg+Umschalt+U sagt Ungelesene und Anzahl im gewählten Konto bzw. Ordner samt Unterordnern an, Strg+Umschalt+P die Größe der markierten Nachricht und den belegten Speicher, beim Konto auch den Speicherplatz auf dem Server.
- Neu: Konto-Eigenschaften zeigen belegten Speicher, Größe der Ablage und den Speicherplatz auf dem Server (belegt, Grenze, frei; IMAP-Erweiterung QUOTA, z. B. Gmail).
- Bug: Sicherheit – Befehle an IMAP, POP3 und SMTP mit Zeilenumbruch (z. B. aus einem Ordnernamen des Servers) hätten weitere Befehle einschleusen können. Fix: Solche Befehle werden nicht gesendet.
- Bug: Sicherheit – ein bösartiger IMAP-Server konnte mit einer Antwort aus vielen Teilen den Speicher füllen. Fix: Antworten sind auf 64 MB Text begrenzt.
- Bug: Sicherheit – Updates waren nur über die Prüfsumme des Releases abgesichert. Fix: Ist die installierte Version signiert, muss das Update mit demselben Zertifikat signiert sein (abschaltbar mit UpdateSameSigner=0).
