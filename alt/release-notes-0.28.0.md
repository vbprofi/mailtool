Mail-Tool 0.28.0

- Neu Schutz des Datenordners: Beim Start schränkt Mail-Tool die Zugriffsrechte von `data` und `mailtool.ini` auf den eigenen Windows-Benutzer, SYSTEM und die Administratoren ein, wenn noch andere zugreifen dürfen (nicht auf USB- und Netzlaufwerken).
- Neu Extras → Datenschutz und Sicherheit: Zustand von Rechten, Laufwerk, EFS und Kennwortschutz; Rechte sofort einschränken; Verschlüsselung durch Windows (EFS) ein- oder ausschalten.
- Neu Persönliche Lizenz: Lizenzdateien im neuen Format sind an die Mailadresse gebunden (mit signiert) und gelten nur mit einem Konto dieser Adresse; ältere Lizenzdateien gelten weiter.
- Neu Hauptpasswort: 600 000 Runden PBKDF2 für neu eingerichtete oder geänderte Hauptpasswörter.
- Neu Anlagen: weitere gefährliche Dateiarten werden nicht geöffnet (u. a. .msc, .sct, .one, .appinstaller, .cer), auch mit Punkt oder Leerzeichen am Ende des Namens.
