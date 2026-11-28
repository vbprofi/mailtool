Mail-Tool 0.30.0

Klänge je Ereignis und Sicherheitsupdate mit Fixes:

- Klänge: neue Mail-Tool-Klänge für neue Nachrichten (Glocke) und das Leeren eines Papierkorbs (Papier zerknüllen). Unter Extras → Einstellungen → „Klänge einstellen...“ lässt sich je Ereignis (neue Nachrichten, Papierkorb, Tippfehler) ein Klang wählen: Mail-Tool-Klang, zweiter Mail-Tool-Klang (bei Tippfehlern der bisherige Ton), Windows-Klang oder eigene WAV-Datei.

- PGP: Statusmeldungen nur noch aus dem eigenen Kanal von GnuPG (keine untergeschobenen "gültig"-Meldungen), jede Unterschrift wird einzeln geprüft, bei PGP/MIME werden nur die unterschriebenen Teile gezeigt, Namen mit Bindestrich am Anfang gelten nicht mehr als Option.
- S/MIME: Rückfrage bei zurückgezogenen, abgelaufenen oder nicht vertrauenswürdigen Empfängerzertifikaten und bei Blindkopie-Empfängern.
- Verbindungen: Zertifikate der Mailserver werden auf Widerruf geprüft; zurückgezogene Zertifikate werden abgelehnt.
- Speicherlecks: Beim Schließen von Fenstern gehen keine Meldungen von Hintergrundaufgaben mehr verloren; ein erneuertes OAuth-Token wird auch beim Beenden gespeichert.
