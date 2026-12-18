@{
    # Nur diese Schweregrade brechen den Build
    Severity = @('Error', 'Warning')

    # Regeln, die für Skript-Sammlungen bewusst abgeschaltet sind
    ExcludeRules = @(
        # Write-Host ist in interaktiven Admin-Skripten oft gewollt
        'PSAvoidUsingWriteHost'
        # Kommentarbasierte Hilfe ist Pflicht, aber nicht jede Funktion braucht sie
        'PSProvideCommentHelp'
    )

    Rules = @{
        PSPlaceOpenBrace = @{
            Enable     = $true
            OnSameLine = $true
            NewLineAfter = $true
        }
        PSPlaceCloseBrace = @{
            Enable = $true
            NewLineAfter = $true
            IgnoreOneLineBlock = $true
        }
        PSUseConsistentIndentation = @{
            Enable              = $true
            IndentationSize     = 4
            PipelineIndentation = 'IncreaseIndentationForFirstPipeline'
            Kind                = 'space'
        }
        PSUseConsistentWhitespace = @{
            Enable = $true
        }
        PSAvoidTrailingWhitespace = @{
            Enable = $true
        }
        PSUseCorrectCasing = @{
            Enable = $true
        }
    }
}
