Mail-Tool 0.23.0

- Bug Kopfzeilen ausgeblendet: Oben im Viewer hatte eine leere Zeile gestanden. Fix Kopfzeilen ausgeblendet: Die Einfügemarke steht jetzt am Anfang der ersten Zeile mit Text.
- Neu E-Mail-Dateien öffnen: Datei → „E-Mail-Datei öffnen“ (Strg+O) zeigt eine oder mehrere .eml-Dateien im Viewer; auch „mailtool.exe nachricht.eml“ bzw. „Öffnen mit“ im Explorer. Läuft Mail-Tool schon, öffnet das laufende Programm die Datei.
- Neu Als Datei in die Zwischenablage: Strg+Umschalt+E legt die Nachricht (im Hauptfenster auch mehrere ausgewählte) als .eml-Datei in die Zwischenablage; mit Strg+V im Explorer, auf dem Desktop oder als Anhang einfügen.
- Bug Von Link zu Link (K / Umschalt+K): Das Unterstreichen der Links hatte die blinkende Einfügemarke übermalt, sodass sie an einer falschen Stelle sichtbar blieb; die Pfeiltasten wirkten dadurch, als spränge die Marke vom Link weg. Fix Von Link zu Link: Die Einfügemarke bleibt beim Zeichnen unberührt und steht nach dem Sprung sichtbar am Anfang des Links; Screenreader werden über die neue Stelle benachrichtigt.
- Bug Inhaltsverzeichnis in HTML-Nachrichten: Ein Klick auf einen Eintrag (z. B. „KI-Brillen unter Druck …“) hatte den Fokus nicht zum Abschnitt gebracht. Fix Inhaltsverzeichnis: Mail-Tool springt jetzt selbst zum Ziel, setzt den Fokus auf die Überschrift, und der Screenreader liest dort weiter.
