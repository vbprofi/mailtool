Mail-Tool 0.24.0

- Neu S/MIME: Nachrichten mit Zertifikaten verschlüsseln (AES-256) und unterschreiben (SHA-256), S/MIME-Nachrichten im Viewer entschlüsseln und die Unterschrift samt Zertifikatskette prüfen; mit der Kryptografie und den Zertifikatspeichern von Windows, ohne Zusatzprogramm.
- Neu S/MIME-Zertifikate verwalten (Extras): eigene Zertifikate (.p12/.pfx mit Kennwort) und die anderer Personen (.cer usw.) importieren, anzeigen, exportieren, löschen; Zertifikate von Absendern gültig unterschriebener Nachrichten übernimmt Mail-Tool selbst.
- Neu Sicherheitsmethode im Schreibfenster (Alt+M): OpenPGP oder S/MIME; die Kästchen heißen jetzt einfach „Verschlüsseln“ und „Unterschreiben“.
- Bug Papierkörbe: Der Papierkorb der Anwendung hatte alle Einträge gezählt, die Papierkörbe der Konten die ungelesenen und trugen den Namen vom Server („Trash“, „Gelöschte Elemente“ …). Fix Papierkörbe: Alle heißen jetzt „Papierkorb“ und zeigen nur die Zahl der ungelesenen Nachrichten.
- Neu Menü Datei: „E-Mail-Datei öffnen...“ heißt jetzt kurz „Öffnen...“ (Strg+O).
- Bug Anleitung: Unter „Bekannte Grenzen“ und bei der Übernahme aus Thunderbird hatte noch gestanden, Mail-Tool könne kein OAuth 2.0. Fix Anleitung: Die Anmeldung im Browser (OAuth 2.0) gibt es seit 0.18; die Abschnitte sind berichtigt.
