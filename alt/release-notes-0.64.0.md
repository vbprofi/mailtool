Mail-Tool 0.64.0

- Microsoft: kein "Abruf fehlgeschlagen" mehr nach dem Start. Das Zugriffs-Token bleibt verschlüsselt über den Neustart erhalten, neue Tokens werden erst nach 20 Sekunden benutzt und kurz vor Ablauf im Hintergrund erneuert; meldet das Postfach beim Aufwärmen "not connected", wartet Mail-Tool einmal still 20 Sekunden (F5 wartet mit und sagt das an).
- Microsoft: ein länger ungenutztes Postfach wird gleich beim Start geweckt; die Statuszeile zeigt "Outlook-Postfach wird angebunden".
- Pausen bei Microsoft erscheinen als Hinweis in der Statuszeile statt als Fehler; der Abruf folgt nach der Pause von selbst.
- "Outlook-Postfach prüfen" hebt nach Erfolg eine Pause auf und schreibt den Bericht auch ins Kontoprotokoll.
- Beim Beenden werden offene Änderungen (z. B. eben gelöschte Nachrichten) noch übertragen.
- Schneller: Mit gespeicherten Suchen wird der Ordnerbaum nicht mehr bei jedem Aktualisieren neu aufgebaut; gespeicherte Suchen laden beim Abruf nur einmal neu.
- Microsoft: Übertragen und Abruf warten auf die Push-Verbindung, statt sich zusätzlich anzumelden (keine "not connected"-Warnung mehr nach Strg+J); Schlagwörter wie $Junk, die Microsoft nicht kennt, werden nicht mehr übertragen.
- Als Junk markierte bzw. gelöschte Nachrichten kommen beim nächsten Abruf nicht mehr doppelt zurück, wenn das Übertragen noch aussteht.
- Schneller: Strg+J, Filtern und Löschen bauen den Ordnerbaum nicht mehr neu auf.
- Statistik: durchschnittliche Messwerte (Liste, Baum, Abruf, Übertragen, Versand, Anmeldung ...) seit dem Programmstart.
- Statuszeile: Treffer und Unterhaltungen bei gespeicherten Suchen, Name und Anzahl bei "Alle Konten" und "Papierkorb".
- Suche im Text: liest in Abschnitten, die Datenbank wächst währenddessen nicht mehr.
