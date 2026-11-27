Mail-Tool 0.26.0

- Bug Suche hatte bei ausgeschaltetem „Papierkorb einbeziehen“ trotzdem Nachrichten aus den Papierkörben der Konten (IMAP) und aus gelöschten Ordnern gefunden. Fix Suche macht jetzt die Papierkörbe der Konten samt Unterordnern und gelöschte Ordner nur noch bei angehaktem Kästchen mit; ihre Treffer heißen dann „Papierkorb“.
- Bug Löschen hatte den Fokus danach an den Anfang der Nachrichtenliste gesetzt. Fix Löschen setzt ihn jetzt auf die folgende Nachricht, nach der letzten auf die neue letzte; ebenso beim Verschieben, als Junk Verschieben, Wiederherstellen und beim Löschen im Viewer.
- Neu Nach Unterhaltungen gruppieren (Ansicht): wie in Thunderbird zusammengefasst über References/In-Reply-To, reduziert und erweitert mit Pfeil rechts/links, alle mit Umschalt+Plus/Minus; Spalte „Unterhaltung“ mit Anzahl, ungelesenen und Ebene; eine reduzierte Unterhaltung wird bei Befehlen als Ganzes behandelt.
