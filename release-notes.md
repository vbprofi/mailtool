Mail-Tool 0.65.0

- Bug: „Alle Konten“ hatte auch die Nachrichten der Papierkörbe und Junk-Ordner gezeigt und mitgezählt. Fix: „Alle Konten“ lässt Papierkörbe, Junk-Ordner und deren Unterordner jetzt aus – in der Liste, bei den ungelesenen und bei „Alle als gelesen markieren“.
- Bug: Eine gespeicherte Suche mit vielen Treffern war beim Anzeigen nicht nach der eingestellten Sortierung geordnet. Fix: Die gespeicherte Suche sortiert jetzt nach Spalte, Richtung, Gruppierung und „Neueste zuerst“ wie jede andere Liste.
- Bug: Die Messwerte in ? → Statistik hatten unverständliche Namen („Baum neu“ mehrfach). Fix: Die Statistik ordnet sie jetzt nach Bereichen mit verständlichen Namen; Teilschritte stehen eingerückt als „davon …“.
- Neu: Hauptmenü im Fenster „Nachricht verfassen“ (F10) mit allen Befehlen des Fensters; die neuen Befehle lassen sich im Tastatur-Manager belegen.
- Neu: Im Suchfenster „Suche zusammenstellen...“ (Alt+Z): Suchangaben über Felder wählen, mit Vorschau.
- Neu: Datei → Von Mail-Tool importieren zeigt Konten und Ordner als Baum mit Kästchen.
- Neu: Datei → Mails aus Dateisystem importieren: einen Ordner mit .eml-Dateien samt Unterordnern einlesen, die gefundenen Ordner mit der Zahl ihrer Nachrichten als Baum auswählen und in „Lokale Ordner“ oder einen Ordner eines Kontos übernehmen (IMAP: Hochladen beim nächsten Abgleich). Schon vorhandene Nachrichten werden übersprungen.
- Neu: SQLite, Hunspell und 7-Zip liegen als eigene Bibliotheken in den Ordnern sqlite, hunspell und 7zip bei, jede mit ihren Lizenztexten; im Hauptordner stehen nur noch LICENSE.txt und LICENSE_en.txt. Die alten LICENSE-*.txt entfernt Mail-Tool beim Start.
