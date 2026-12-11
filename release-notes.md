Mail-Tool 0.60.0

- Schneller bei großen Postfächern: Abruf, Zählen, Sortieren und Markieren laufen ohne ständiges Neuladen; die Liste stockt beim Abruf nicht mehr.
- IMAP IDLE: Gelesen- und Stern-Markierungen lösen keinen vollständigen Abruf mit neuer Anmeldung mehr aus.
- mbox auf USB-Sticks deutlich schneller (gesammeltes Schreiben).
- Postausgang übersteht einen Absturz; eigener Thread für den Versand.
- Absenderprüfung im Viewer (vom Anbieter bestätigt / nicht bestätigt, täuschende Domains, fremde Adresse im Anzeigenamen); die Zeile „Absender“ steht immer in den Kopfdaten.
- Newsletter abbestellen (List-Unsubscribe, auch mit einem Klick).
- Suche mit von:, an:, betreff:, hat:anhang, ist:ungelesen, nach:, vor:; im Hintergrund mit Abbrechen; gespeicherte Suchen.
- Filter auch für neue Nachrichten in anderen Ordnern; Weiterleiten im Text.
- Datensicherung (Extras > Datensicherung...), zurückholen über "Von Mail-Tool importieren".
- Einstellung "Gelöschte Inhalte in den Datenbanken überschreiben" (abschaltbar für mehr Tempo).
- "Alle Konten" zeigt alle Nachrichten aller Konten, "Lokale Ordner" auch die Unterordner; Konto "Lokal" bei lokalen Ordnern.
- Suchindex für den Nachrichtentext (im Hintergrund aufgebaut), IMAP QRESYNC, zwei Abruf-Threads, weniger Arbeitsspeicher für die Liste.
