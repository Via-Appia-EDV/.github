# Sicherheit

## Bitte nicht öffentlich melden

Sicherheitslücken, versehentlich committete Zugangsdaten oder Skripte, die
fremde Systeme gefährden können, **nicht** als Issue oder PR melden.

Stattdessen: GitHub → Repository → **Security** → **Report a vulnerability**
(Private Vulnerability Reporting), oder direkt an den Ersteller.

## Umgang mit Zugangsdaten

Diese Repos enthalten grundsätzlich keine Credentials. Konfiguration kommt aus
Parametern, Umgebungsvariablen oder einer externen Konfigurationsdatei, die
nicht versioniert wird.

Falls doch etwas committet wurde: Das Entfernen im nächsten Commit reicht
**nicht** – der Wert steht weiter in der Historie. Sofort rotieren, dann uns
informieren, dann History bereinigen.
