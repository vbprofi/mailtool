Mail-Tool 0.51.0

- Bug Die Anmeldung im Browser bei Microsoft (Outlook.com, Hotmail, Live) hatte auf der Anmeldeseite „invalid_request“ verursacht. Fix Anmeldung im Browser macht jetzt: Die Rückleitungsadresse passt zur Registrierung „http://localhost“.
- Bug Microsoft antwortet beim Abruf über IMAP zeitweise „User is authenticated but not connected“; das hatte fehlgeschlagene Abrufe verursacht. Fix IMAP-Anmeldung macht jetzt: Anmeldungen am selben Postfach nacheinander, bis zu sechs Versuche mit neuer Verbindung, das Token bleibt gültig, und eine verständliche Meldung.
- Bug Ein Postausgang bei Microsoft auf Port 465 hatte den Versand erst nach über fünf Minuten abbrechen lassen. Fix Kontoeinstellungen machen jetzt: Mail-Tool bietet die Umstellung auf Port 587 mit STARTTLS an.
- Neu Zeitlimit für Server in den Einstellungen (Vorgabe 30 Sekunden) für Verbindungen, die nicht zustande kommen oder nicht antworten.
- Neu Eigenes Abrufintervall je Konto; Microsoft-Konten erhalten 10 Minuten.
