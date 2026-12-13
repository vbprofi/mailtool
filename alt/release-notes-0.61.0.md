Mail-Tool 0.61.0

- Microsoft (Outlook.com, Hotmail): nach "User is authenticated but not connected" eine gemeinsame Pause für alle Verbindungen (40 Sekunden bis 15 Minuten, nächster Versuch in der Statuszeile, F5 versucht einmal sofort), höchstens zwei Verbindungen je Postfach, keine schnellen Wiederholungen; Push wird alle 8 Minuten erneuert, damit Microsoft sie nicht still trennt.
- Microsoft: Abruf und Übertragen nutzen die angemeldete Push-Verbindung mit (keine zweite Anmeldung), 3 Sekunden Abstand nach jeder Sitzung, Änderungen gesammelt; Push wird nach dem Start nicht mehr neu angemeldet; Push bleibt verbunden, wenn eine andere Verbindung Nachrichten verschiebt.
- Löschen auf der ersten Zeile einer Unterhaltung löscht die ganze Gruppe, auch aufgeklappt.
- Konten > Outlook.com-Postfach prüfen... mit Ergebnis und Hinweisen; versuchsweise MsSaslIr=1 und MsPreferIPv4=1 in mailtool.ini.
- Absenderprüfung sicherer: andere Anbieter erst, wenn ihre Kennung nachweislich auf den meisten Nachrichten des Kontos steht.
- Abbestellen mit einem Klick nur mit bestätigter DKIM-Signatur und nicht im Junk-Ordner; verdächtige Adressen werden übergangen.
- Suchindex entfernt gelöschte Nachrichten sofort; Datensicherung mit langen Pfaden und während Versand/Übertragen; weitere Fehlerbehebungen (IMAP-UID-Bereiche, Protokoll).
- Neue IMAP-Nachrichten werden im Abruf-Thread gespeichert; Unterhaltungen brauchen weniger Arbeitsspeicher.
- Identitäten: weitere Absenderadressen je Konto (Konten > Identitäten).
- Gespeicherte Suchen als Ordner im Baum.
- Messpunkte im Debug-Protokoll.
