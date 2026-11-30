Mail-Tool 0.21.0

- Neu Rechtschreibfehler beim Schreiben unterstrichen: Unbekannte Wörter in Betreff und Nachricht sind rot gewellt unterstrichen, wie in Thunderbird.
- Neu Ansage für den Screenreader: Erreicht die Schreibmarke ein unbekanntes Wort, sagt Mail-Tool „Rechtschreibfehler: …“ an; beim Zeilenwechsel nennt es die unbekannten Wörter der Zeile.
- Neu Alt+F7 / Alt+Umschalt+F7: springt zum nächsten bzw. vorigen unbekannten Wort und sagt es mit Vorschlägen an.
- Bug Ton bei Tippfehlern: Der Windows-Hinweiston hatte wie eine Fehlermeldung geklungen. Fix Ton bei Tippfehlern: Mail-Tool spielt jetzt einen eigenen, kurzen und leisen Doppelton; ein eigener Klang ist in mailtool.ini möglich.
- Neu Ordner der Wörterbücher: Die Wörterbücher liegen jetzt im Datenordner (data\dictionaries); vorhandene werden beim Start übernommen.
- Neu Vorgaben bei der ersten Nutzung: älteste Nachricht zuerst und tägliche Update-Prüfung an (Abruf 600 Sekunden, IDLE, Text, Klang wie bisher).
- Neu OpenPGP nach dem ersten Konto: Mail-Tool fragt, ob GnuPG gleich heruntergeladen und eingerichtet werden soll.
- Neu GnuPG-Update bei der automatischen Prüfung: Ist GnuPG im Programmordner eingerichtet, wird auch nach einer neueren GnuPG-Version gesehen; ohne neue Version erscheint nichts.
- Bug Statistik: Die Nachrichten in den Papierkörben der Konten hatten bei „Im Papierkorb“ gefehlt (Anzeige 0). Fix Statistik: Sie zählt jetzt den Papierkorb der Anwendung und die Papierkörbe der Konten.
- Neu Papierkörbe automatisch leeren: in den Einstellungen für den Papierkorb der Anwendung und in den Konto-Einstellungen für den Papierkorb des Kontos, jeweils nach einer Anzahl von Tagen.
