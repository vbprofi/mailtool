Mail-Tool 0.67.0

- Neu: Das automatische Abrufen einzelner Konten lässt sich pausieren und fortsetzen – Rechtsklick auf das Konto im Baum bzw. Menü Konten → „Automatisches Abrufen pausieren“ (Haken = pausiert, im Baum „(Abruf pausiert)“); F5 ruft weiter ab.
- Bug: Microsoft (Outlook.com) – das Token für die nächste Push-Sitzung war beim ersten Versuch nur 30 Sekunden alt, Microsoft lehnte die neue Sitzung deshalb regelmäßig ab. Fix: Das Token wird wirklich vorher geholt, die neue Sitzung erst mit einem ausreichend alten Token versucht; wie alt es sein muss, lernt Mail-Tool je Postfach.
- Bug: Microsoft – beim Start nach langer Pause meldete sich der Abruf gleich nach dem ersten „not connected“ selbst an (Warnung, Pause, „Abruf fehlgeschlagen“). Fix: Nur die Push-Verbindung bindet das Postfach an, in Stufen bis zu 6 Minuten und ohne Warnung; der Abruf wartet still.
- Neu: Eingeplante Ablehnungen von Microsoft stehen als „eingeplante Ablehnung“ statt „Fehler“ im Protokoll.
- Bibliotheken aktualisiert: NVDA Controller Client 2026.3.2 → 2026.3.3.
