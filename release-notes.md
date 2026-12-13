Mail-Tool 0.62.0

- Gespeicherte Suchen im Baum: gesucht wird im Hintergrund, nur beim Wählen und mit F5, höchstens die neuesten 5 000 Treffer in der Liste; gelesen, Stern, Löschen und Abruf laden nur die Treffer neu (bisher stockte die Oberfläche bei großen Postfächern).
- Abruf: Speichern über eine eigene, für den ganzen Abruf offene Datenbankverbindung; beim Beenden sauberer Abbruch, keine doppelt abgelegten Nachrichten nach einem Datenbankfehler.
- Microsoft: ein Abruf wartet höchstens 30 Sekunden auf eine andere Verbindung und wird sonst eine Minute später wiederholt (schon geholte Nachrichten erscheinen sofort); "Outlook.com-Postfach prüfen" prüft über die bestehende Push-Verbindung.
- Abbestellen mit einem Klick: keine Weiterleitungen, nur Server im öffentlichen Netz.
- Senden-Fenster: sendet immer mit der angezeigten Identität; bei abgelehntem Alias erklärt die Meldung, wo man ihn bestätigt.
- Ablage: Schreiben der mbox-Dateien blockiert andere Zugriffe nicht mehr (USB-Sticks).
- Komprimieren: die Frage nach dem Start lässt sich in Einstellungen > Wartung abschalten, die Schwelle ist einstellbar (Vorgabe 200 MB statt bisher fest 20 MB).
