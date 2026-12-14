Mail-Tool 0.64.0

- Microsoft: kein "Abruf fehlgeschlagen" mehr nach dem Start. Das Zugriffs-Token bleibt verschlüsselt über den Neustart erhalten, neue Tokens werden erst nach 20 Sekunden benutzt und kurz vor Ablauf im Hintergrund erneuert; meldet das Postfach beim Aufwärmen "not connected", wartet Mail-Tool einmal still 20 Sekunden (F5 wartet mit und sagt das an).
- Pausen bei Microsoft erscheinen als Hinweis in der Statuszeile statt als Fehler; der Abruf folgt nach der Pause von selbst.
- "Outlook.com-Postfach prüfen" hebt nach Erfolg eine Pause auf und schreibt den Bericht auch ins Kontoprotokoll.
- Suche im Text: liest in Abschnitten, die Datenbank wächst währenddessen nicht mehr.
