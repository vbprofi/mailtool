Mail-Tool 0.44.0

Ansagen mit NVDA und der Windows-Sprachausgabe:

- Behoben: Mit NVDA (ohne nvdaControllerClient.dll) und der Windows-Sprachausgabe kamen keine Ansagen, z. B. keine Rechtschreibfehler beim Schreiben; jetzt kommen sie über ein eigenes UI-Automation-Element, das beide annehmen.
- Extras → Ansagen → Einstellungen erkennt den Screenreader beim Öffnen neu, nennt die Windows-Sprachausgabe und zeigt, ob NVDA ohne Controller Client läuft.
- nvdaControllerClient.dll wird auch direkt im Programmordner und unter den älteren Namen nvdaControllerClient64.dll bzw. 32.dll gefunden.
- Debug-Protokoll: nennt im Kopf den Weg der Ansagen und den NVDA Controller Client; Änderungen der Screenreader-Erkennung stehen als Einträge; „Offline“ und „Stumm“ getrennt.
