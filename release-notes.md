Mail-Tool 0.19.0

- Neu Anmeldung im Browser für weitere Anbieter: Außer Google und Microsoft lassen sich jetzt auch eigene Anmeldedienste nach OAuth 2.0 nutzen, zum Beispiel der Mailserver einer Firma. Der Administrator trägt sie in mailtool.ini ein; danach bietet der Konto-Assistent für die passenden Mailadressen „Im Browser anmelden bei ...“ an.
- Neu Anmeldeverfahren OAUTHBEARER: Mail-Tool beherrscht neben XOAUTH2 jetzt auch das genormte Verfahren und wählt bei IMAP, POP3 und SMTP selbst das passende.
- Fix Anmeldung im Browser: Lehnt der Mailserver den Zugang vorzeitig ab, holt Mail-Tool sofort einen neuen und versucht es noch einmal, statt bis zu einer Stunde lang Fehler zu melden.
- Fix mehrere Konten: Eine langsame Antwort des Anmeldedienstes hält die anderen Konten nicht mehr auf.
- Fix Fehlermeldung: Bei einer falschen Anwendungskennung fragt Mail-Tool nicht mehr vergeblich nach einer neuen Anmeldung, sondern nennt die Ursache. Begründungen des Servers stehen in der Meldung und im Debug-Protokoll.
