# Shared report privacy and persistent manual handover. No collection at load time.
function Assert-AtlasPlainFile {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Path)
    $file = Get-Item -LiteralPath $Path -Force -ErrorAction Stop
    if ($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Report/checklist must be a plain file.' }
    Assert-AtlasPlainDirectory $file.DirectoryName
}

function Protect-AtlasReportText {
    [CmdletBinding()]
    param([AllowEmptyString()][string]$Text, [string[]]$SensitiveValues = @())
    $result = $Text
    # Recovery secrets, product keys, user paths, SIDs, emails and network identifiers.
    foreach ($pattern in @(
        '(?i)\b(?:[A-Z0-9]{5}-){4}[A-Z0-9]{5}\b',
        '\b(?:\d{6}-){7}\d{6}\b',
        '(?i)\b[A-Z]:\\Users\\[^\\\s<>"'']+',
        '(?i)\bS-1-5-21-(?:\d+-){2,3}\d+\b',
        '(?i)\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b',
        '(?i)\b(?:[A-F0-9]{2}[:-]){5}[A-F0-9]{2}\b'
    )) { $result = [regex]::Replace($result, $pattern, '[REDACTED]') }
    # Only explicit version labels preserve dotted versions in free text/HTML.
    $result = [regex]::Replace($result, '\b(?:\d{1,3}\.){3}\d{1,3}\b', {
        param($match)
        $prefix = $result.Substring(0, $match.Index)
        if ($prefix -match '(?i)(?:DriverVersion|FileVersion|ProductVersion|Version|Versi[oó]n)["'']?\s*(?:[:=]|</(?:th|td)>\s*<td[^>]*>)\s*["'']?$') { return $match.Value }
        return '[REDACTED]'
    })
    $result = [regex]::Replace($result, '(?i)(?<![a-z0-9:])(?:[a-f0-9]{0,4}:){2,}[a-f0-9]{0,4}(?:%[\w.-]+)?(?![a-z0-9:])', {
        param($match)
        $address = $null
        if ([Net.IPAddress]::TryParse($match.Value, [ref]$address) -and $address.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { return '[REDACTED]' }
        return $match.Value
    })
    $values = @($SensitiveValues) + @($env:COMPUTERNAME, $env:USERNAME, $env:USERPROFILE)
    foreach ($value in @($values | Where-Object { $_ -and $_.Length -ge 3 } | Select-Object -Unique | Sort-Object Length -Descending)) {
        foreach ($encoded in @($value, [Net.WebUtility]::HtmlEncode($value))) {
            $result = [regex]::Replace($result, [regex]::Escape($encoded), '[REDACTED]', [Text.RegularExpressions.RegexOptions]::IgnoreCase)
        }
    }
    return $result
}

function Protect-AtlasReportObject {
    [CmdletBinding()]
    param([AllowNull()][object]$InputObject, [string[]]$SensitiveValues = @())
    if ($null -eq $InputObject) { return $null }
    if ($InputObject -is [string]) { return (Protect-AtlasReportText $InputObject -SensitiveValues $SensitiveValues) }
    if ($InputObject -is [ValueType]) { return $InputObject }
    if ($InputObject -is [Collections.IDictionary] -or $InputObject -is [pscustomobject]) {
        $result = [ordered]@{}
        $names = if ($InputObject -is [Collections.IDictionary]) { @($InputObject.Keys) } else { @($InputObject.PSObject.Properties.Name) }
        foreach ($name in $names) {
            if ($name -match '^(?i:Serial(?:Number)?|UUID|ProcessorId|MachineGuid|MacAddress|IpAddress(?:es)?|UserName|ComputerName|Computer|HostName|Owner|Client|ClientName|ConsultantName|Cliente|Customer|Document|SSID|BSSID|RecoveryPassword|ProductKey|KeyProtectorId|FullName|FileSystemLabel|PNPDeviceId|DeviceId|InstanceId|DeviceInstanceId)$') {
                $result[$name] = '[REDACTED]'
            } elseif ($name -match '^(?i:(?:Driver|File|Product|AMProduct|AMEngine)?Version)$' -and $InputObject.$name -is [string] -and $InputObject.$name -match '^\d+(?:\.\d+){1,4}$') {
                $result[$name] = $InputObject.$name
            } else { $result[$name] = Protect-AtlasReportObject $InputObject.$name -SensitiveValues $SensitiveValues }
        }
        return [pscustomobject]$result
    }
    if ($InputObject -is [Collections.IEnumerable]) {
        $items = @($InputObject | ForEach-Object { Protect-AtlasReportObject $_ -SensitiveValues $SensitiveValues })
        return ,$items
    }
    return (Protect-AtlasReportText ([string]$InputObject) -SensitiveValues $SensitiveValues)
}

function Write-AtlasShareableReport {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][AllowEmptyString()][string]$Content,
        [Parameter(Mandatory)][string]$Tool, [string[]]$SensitiveValues = @(), [switch]$Redact)
    Assert-AtlasPlainDirectory (Split-Path -Parent ([IO.Path]::GetFullPath($Path)))
    if (Test-Path -LiteralPath $Path) { Assert-AtlasPlainFile $Path }
    $trace = Get-AtlasReportTrace -Tool $Tool -Redacted:$Redact
    if ([IO.Path]::GetExtension($Path) -eq '.json') {
        $report = $Content | ConvertFrom-Json -ErrorAction Stop
        $report | Add-Member -NotePropertyName Trace -NotePropertyValue $trace -Force
        if ($Redact) { $report = Protect-AtlasReportObject $report -SensitiveValues $SensitiveValues }
        $contentToSave = $report | ConvertTo-Json -Depth 20
    } else {
        $traceText = $trace | ConvertTo-Json -Compress
        $suffix = if ([IO.Path]::GetExtension($Path) -eq '.html') { "`n<!-- " + [Net.WebUtility]::HtmlEncode($traceText) + " -->" } else { "`n`n$traceText" }
        $contentToSave = if ($Redact) { Protect-AtlasReportText -Text ($Content + $suffix) -SensitiveValues $SensitiveValues } else { $Content + $suffix }
    }
    [IO.File]::WriteAllText($Path, $contentToSave, [Text.UTF8Encoding]::new($false))
}

function Get-AtlasReportTrace {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Tool, [switch]$Redacted)
    $version = Get-Variable AtlasVersion -Scope Script -ValueOnly -ErrorAction SilentlyContinue
    $commit = Get-Variable AtlasReleaseCommit -Scope Script -ValueOnly -ErrorAction SilentlyContinue
    return [pscustomobject][ordered]@{
        SchemaVersion = 1; Tool = $Tool
        Version = if ($version) { [string]$version } else { 'development' }
        Commit = if ($commit) { [string]$commit } else { 'unpublished' }
        GeneratedUtc = [datetime]::UtcNow.ToString('o')
        Privacy = if ($Redacted) { 'Redacted; review free text before sharing.' } else { 'Unredacted local report; review before sharing externally.' }
        Coverage = 'Observations and manual confirmations; not a health, activation or recovery-escrow certificate.'
    }
}

function Get-AtlasHandoverChecklist {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][string[]]$Items, [string[]]$AlternateItems)
    if (-not $Items.Count) { throw 'Checklist items are required.' }
    if (Test-Path -LiteralPath $Path) {
        Assert-AtlasPlainFile $Path
        $state = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop
        if ($state.SchemaVersion -ne 1 -or $state.HandoverId -cnotmatch '^[a-f0-9]{32}$' -or -not $state.Trace -or @($state.Items).Count -ne $Items.Count) { throw 'Unsupported checklist schema or changed item count; start a new handover.' }
        $storedTexts = @($state.Items | ForEach-Object Text)
        $separator = [string][char]0
        if (($storedTexts -join $separator) -cne ($Items -join $separator) -and
            ($AlternateItems.Count -ne $Items.Count -or ($storedTexts -join $separator) -cne ($AlternateItems -join $separator))) {
            throw 'Invalid checklist item labels. Existing evidence was not changed.'
        }
        for ($index = 0; $index -lt $Items.Count; $index++) {
            $row = $state.Items[$index]
            if ($row.Id -ne ($index + 1) -or
                $row.State -notin @('NotVerified','ManualConfirmed','NotApplicable') -or
                ($row.State -ne 'NotVerified' -and (-not $row.CheckedUtc -or -not $row.Evidence))) { throw 'Invalid checklist entry. Existing evidence was not changed.' }
            $row.Text = $Items[$index]
        }
        $fileId = [IO.Path]::GetFileNameWithoutExtension($Path)
        if ($fileId -cmatch '^[a-f0-9]{32}$') { $state.HandoverId = $fileId }
        return $state
    }
    $index = 0
    $fileId = [IO.Path]::GetFileNameWithoutExtension($Path)
    if ($fileId -cnotmatch '^[a-f0-9]{32}$') { $fileId = [guid]::NewGuid().ToString('N') }
    return [pscustomobject][ordered]@{
        SchemaVersion = 1; HandoverId = $fileId
        Trace = Get-AtlasReportTrace -Tool 'PC Handover'
        Items = @($Items | ForEach-Object { $index++; [pscustomobject]@{ Id=$index; Text=$_; State='NotVerified'; CheckedUtc=$null; Evidence=$null } })
    }
}

function Save-AtlasHandoverChecklist {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][object]$Checklist)
    $directory = Split-Path -Parent ([IO.Path]::GetFullPath($Path))
    Assert-AtlasPlainDirectory $directory
    if (Test-Path -LiteralPath $Path) { Assert-AtlasPlainFile $Path }
    $temporary = Join-Path $directory ('checklist-' + [guid]::NewGuid().ToString('N') + '.tmp')
    $lockPath = $Path + '.lock'
    if (Test-Path -LiteralPath $lockPath) { Assert-AtlasPlainFile $lockPath }
    $lock = [IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
    try {
        if ([IO.File]::Exists($Path)) {
            Assert-AtlasPlainFile $Path
            $current = [IO.File]::ReadAllText($Path, [Text.Encoding]::UTF8) | ConvertFrom-Json -ErrorAction Stop
            if ([string]$current.Revision -cne [string]$Checklist.Revision) {
                throw 'This handover was updated in another window. Reopen its ID before saving more evidence.'
            }
        }
        $revision = [guid]::NewGuid().ToString('N')
        $next = $Checklist.PSObject.Copy()
        $next | Add-Member -NotePropertyName Revision -NotePropertyValue $revision -Force
        $json = $next | ConvertTo-Json -Depth 8
        [IO.File]::WriteAllText($temporary, $json, [Text.UTF8Encoding]::new($false))
        Get-AtlasHandoverChecklist -Path $temporary -Items @($Checklist.Items | ForEach-Object Text) | Out-Null
        if ([IO.File]::Exists($Path)) { [IO.File]::Replace($temporary, $Path, ($Path + '.previous'), $true) }
        else { [IO.File]::Move($temporary, $Path) }
        $Checklist | Add-Member -NotePropertyName Revision -NotePropertyValue $revision -Force
    } finally {
        $lock.Dispose()
        if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary -Force }
    }
}
