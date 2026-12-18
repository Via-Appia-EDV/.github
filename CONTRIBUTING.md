# Mitmachen

## Struktur

Ein Skript = ein Ordner unter `scripts/`. Der Ordnername ist der Skriptname.

    scripts/
    └── Get-VeeamJobReport/
        ├── Get-VeeamJobReport.ps1
        ├── README.md
        └── tests/
            └── Get-VeeamJobReport.Tests.ps1

Kein Skript liegt direkt in `scripts/` und kein Skript referenziert Dateien
außerhalb seines eigenen Ordners, ohne dass die README das nennt.

## Namenskonventionen

- Skripte: `Verb-Noun.ps1` nach den zugelassenen PowerShell-Verben
  (`Get-`, `Set-`, `New-`, `Remove-`, `Invoke-`, `Test-`, `Export-`, `Import-`).
- Keine Versionsnummern und kein `final`/`neu`/`v2` im Dateinamen – dafür gibt es Git.
- Repos: klein, Bindestriche, Suffix `-tools`.

## Jedes Skript braucht

- `[CmdletBinding()]` und einen `param()`-Block mit Typen
- Kommentarbasierte Hilfe (`.SYNOPSIS`, `.DESCRIPTION`, `.PARAMETER`, `.EXAMPLE`)
- `#Requires -Version 7.0` (oder 5.1, wenn bewusst kompatibel gehalten)
- Ausgabe als Objekt über `Write-Output` / `[pscustomobject]`, nicht als Text
- Fehler über `Write-Error` oder `throw`, nicht über `Write-Host`

## Verboten

- Zugangsdaten, Tokens, Tenant-IDs, Kundennamen, Servernamen, interne Pfade
- Absolute Pfade wie `C:\Skripte\...`
- Kopierte Helper-Funktionen in mehreren Skripten – dafür gibt es `modules/`

## Vor dem Pull Request

- [ ] `Invoke-ScriptAnalyzer -Path . -Recurse` läuft ohne Error/Warning durch
- [ ] README im Skriptordner ist aktuell (Parameter, Beispiel, Voraussetzungen)
- [ ] Keine Secrets im Diff
- [ ] Getestet – im PR-Text steht, gegen welche Umgebung/Version

## Commits

Kurz und im Imperativ: `Get-VeeamJobReport: Fehler bei leerer Jobliste behoben`.
Ein Commit = eine Änderung.
