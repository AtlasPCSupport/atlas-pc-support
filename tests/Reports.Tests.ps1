#Requires -Modules Pester
Describe 'Shareable report privacy and trace' {
    BeforeAll {
        . (Join-Path (Split-Path -Parent $PSScriptRoot) 'src/lib/Release.ps1')
        . (Join-Path (Split-Path -Parent $PSScriptRoot) 'src/lib/Reports.ps1')
    }
    It 'redacts full product keys and BitLocker recovery passwords' {
        $text = 'AAAAA-BBBBB-CCCCC-DDDDD-EEEEE 123456-234567-345678-456789-567890-678901-789012-890123'
        $result = Protect-AtlasReportText $text
        $result | Should -Not -Match 'AAAAA|123456'
        $result | Should -Match '\[REDACTED\]'
    }
    It 'redacts network identifiers, user paths, SIDs and email' {
        $result=Protect-AtlasReportText '10.24.1.77 2606:4700:4700::1111 fe80::1234%12 AA:BB:CC:DD:EE:FF C:\Users\FixtureUser\file S-1-5-21-111-222-333-1001 fixture@example.test'
        $result|Should -Not -Match '10\.24|2606:|fe80:|AA:BB|FixtureUser|S-1-5-21|fixture@example'
    }
    It 'preserves explicitly labelled versions while still redacting network addresses' {
        Protect-AtlasReportText 'DriverVersion=10.2.3.4; IP=192.0.2.10' | Should -Be 'DriverVersion=10.2.3.4; IP=[REDACTED]'
        Protect-AtlasReportText '<th>Version</th><td>10.2.3.4</td><td>192.0.2.10</td>' | Should -Be '<th>Version</th><td>10.2.3.4</td><td>[REDACTED]</td>'
        $result=Protect-AtlasReportObject ([pscustomobject]@{DriverVersion='10.2.3.4';Version='1.2.3.4';IPAddress='192.0.2.10';Evidence='192.0.2.10'})
        $result.DriverVersion|Should -Be '10.2.3.4';$result.Version|Should -Be '1.2.3.4'
        $result.IPAddress|Should -Be '[REDACTED]';$result.Evidence|Should -Be '[REDACTED]'
    }
    It 'redacts all equally long explicit values and their HTML encoding' {
        $result=Protect-AtlasReportText 'SN123 SN456 A&amp;BCD' -SensitiveValues @('SN123','SN456','A&BCD')
        $result|Should -Not -Match 'SN123|SN456|BCD'
    }
    It 'redacts client fields without a length exception' {
        $result=Protect-AtlasReportObject ([pscustomobject]@{Cliente='XY';Client='AB';Customer='CD';ClientName='Al';ConsultantName='Bo';State='NotEvaluated'})
        $result.Cliente|Should -Be '[REDACTED]';$result.Client|Should -Be '[REDACTED]';$result.Customer|Should -Be '[REDACTED]'
        $result.State|Should -Be NotEvaluated
        $result.ClientName|Should -Be '[REDACTED]';$result.ConsultantName|Should -Be '[REDACTED]'
    }
    It 'preserves evidence fields and types while masking nested identity fields' {
        $input=[pscustomobject]@{Score=0;Evaluated=$false;SerialNumber='SN-FIXTURE';Items=@([pscustomobject]@{Owner='Other User';Document='private.pdf';State='NotEvaluated'});Missing=$null}
        $result=Protect-AtlasReportObject $input
        $result.Score|Should -Be 0;$result.Evaluated|Should -BeFalse
        $result.SerialNumber|Should -Be '[REDACTED]';$result.Items[0].Document|Should -Be '[REDACTED]'
        $result.Items[0].State|Should -Be 'NotEvaluated';$result.Missing|Should -BeNullOrEmpty
    }
    It 'writes unredacted JSON and HTML by default with tool/version/commit/coverage metadata' {
        $jsonPath=Join-Path $TestDrive 'report-default.json'
        $htmlPath=Join-Path $TestDrive 'report-default.html'
        $script:AtlasVersion='fixture';$script:AtlasReleaseCommit='a'*40
        Write-AtlasShareableReport -Path $jsonPath -Content '{"Owner":"Carlos Perez","SerialNumber":"SN-12345","IPAddress":"192.168.1.50","Score":0}' -Tool Fixture
        $json=[IO.File]::ReadAllText($jsonPath)|ConvertFrom-Json
        $json.Owner|Should -Be 'Carlos Perez';$json.SerialNumber|Should -Be 'SN-12345';$json.IPAddress|Should -Be '192.168.1.50'
        $json.Trace.Commit|Should -Be ('a'*40);$json.Trace.Tool|Should -Be Fixture
        $json.Trace.Privacy|Should -Match 'Unredacted'
        $json.Trace.Coverage|Should -Match 'not a health'
        Write-AtlasShareableReport -Path $htmlPath -Content '<html><body style="max-width:960px">192.168.1.50 AA:BB:CC:DD:EE:FF SN-12345</body></html>' -Tool Fixture -SensitiveValues @('SN-12345','Max')
        $html=[IO.File]::ReadAllText($htmlPath)
        $html|Should -Not -Match '\[REDACTED\]'
        $html|Should -Match 'max-width:960px';$html|Should -Match '192\.168\.1\.50';$html|Should -Match 'AA:BB:CC:DD:EE:FF';$html|Should -Match 'SN-12345'
        $html|Should -Match 'GeneratedUtc'
    }
    It 'writes valid redacted JSON when -Redact is explicitly requested' {
        $path=Join-Path $TestDrive 'report.json'
        $script:AtlasVersion='fixture';$script:AtlasReleaseCommit='a'*40
        Write-AtlasShareableReport -Path $path -Content '{"Owner":"private-person","Score":0,"Evidence":"NotEvaluated"}' -Tool Fixture -Redact
        $result=[IO.File]::ReadAllText($path)|ConvertFrom-Json
        $result.Owner|Should -Be '[REDACTED]';$result.Score|Should -Be 0
        $result.Trace.Commit|Should -Be ('a'*40);$result.Trace.Tool|Should -Be Fixture
        $result.Trace.Privacy|Should -Match '^Redacted;'
        $result.Trace.Coverage|Should -Match 'not a health'
    }
    It 'writes HTML without exposing encoded explicit identifiers when -Redact is requested' {
        $path=Join-Path $TestDrive 'report.html'
        Write-AtlasShareableReport -Path $path -Content '<html><body>A&amp;BCD</body></html>' -Tool Fixture -SensitiveValues 'A&BCD' -Redact
        $result=[IO.File]::ReadAllText($path)
        $result|Should -Not -Match 'BCD';$result|Should -Match '<body>\[REDACTED\]</body>'
        $result|Should -Match 'GeneratedUtc'
    }
    It 'redacts JSON string values without corrupting booleans, nulls or property names when -Redact is requested' {
        $path=Join-Path $TestDrive 'typed report.json'
        Write-AtlasShareableReport -Path $path -Content '{"Flag":false,"Null":null,"Items":["false ABC",{"ABC":"ABC"}]}' -Tool Fixture -SensitiveValues @('false','null','ABC') -Redact
        $result=[IO.File]::ReadAllText($path)|ConvertFrom-Json -ErrorAction Stop
        $result.Flag|Should -BeFalse;$result.Null|Should -BeNullOrEmpty
        $result.Items[0]|Should -Be '[REDACTED] [REDACTED]'
        $result.Items[1].ABC|Should -Be '[REDACTED]'
    }
}

Describe 'Audited diagnostic knowledge and handover coverage' {
    BeforeAll {
        $script:RepoRoot=Split-Path -Parent $PSScriptRoot
        . (Join-Path $PSScriptRoot 'SourceTestHelpers.ps1')
        . (Join-Path $script:RepoRoot 'src/lib/Operations.ps1')
        . (Join-Path $script:RepoRoot 'src/lib/ToolKit.ps1')
        . (Get-TestFunction $script:RepoRoot 'src/tools/Invoke-EntregaPC.ps1' 'Get-EntregaNetworkProtection')
        . (Get-TestFunction $script:RepoRoot 'src/tools/Invoke-DiagnosticoEventos.ps1' '_Kb-Lookup')
        . (Get-TestFunction $script:RepoRoot 'src/tools/Invoke-DiagnosticoEventos.ps1' '_Build-HtmlReport')
        function _Query-Events {param($LogName,$Levels,$Hours,$MaxEvents,$Ids)throw 'Real events blocked'}
        function Write-AtlasShareableReport {param($Path,$Content,$Tool)throw 'Real output blocked'}
        function Get-NetIPAddress { [CmdletBinding()]param($AddressFamily) throw 'Real network read blocked' }
        function Get-MpComputerStatus { [CmdletBinding()]param() throw 'Real protection read blocked' }
    }
    It 'identifies WHEA memory and processor events using both real language tables' -ForEach @(@{Language='En'},@{Language='Es'}) {
        $ast=Get-TestAst $script:RepoRoot 'src/tools/Invoke-DiagnosticoEventos.ps1'
        $assignment=$ast.Find({param($n)$n -is [Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq ('$kb'+$Language)},$true)
        . ([scriptblock]::Create($assignment.Extent.Text))
        $script:AtlasEventsKB=Get-Variable ('kb'+$Language) -ValueOnly
        $memory=_Kb-Lookup System Microsoft-Windows-WHEA-Logger 46
        $memory.Level|Should -Be CRITICAL;$memory.Title|Should -Match 'memor'
        $processor=_Kb-Lookup System Microsoft-Windows-WHEA-Logger 19
        $processor.Title|Should -Match 'proces';$processor.Cause|Should -Not -Match 'PCIe'
        _Kb-Lookup System UnrelatedProvider 46|Should -BeNullOrEmpty
    }
    It 'keeps failed reads distinct from observed absence and disabled protection' {
        Mock Get-NetIPAddress {throw 'Denied'};Mock Get-MpComputerStatus {throw 'Denied'}
        $r=Get-EntregaNetworkProtection
        $r.Network.State|Should -Be NotEvaluated;$r.Defender.State|Should -Be NotEvaluated
        Mock Get-NetIPAddress {};Mock Get-MpComputerStatus {[pscustomobject]@{AntivirusEnabled=$false;RealTimeProtectionEnabled=$false}}
        $r=Get-EntregaNetworkProtection
        $r.Network.State|Should -Be Observed;@($r.Network.Items).Count|Should -Be 0
        $r.Defender.State|Should -Be Observed;$r.Defender.Items[0].AntivirusEnabled|Should -BeFalse
        Mock Get-MpComputerStatus {}
        (Get-EntregaNetworkProtection).Defender.State|Should -Be NotEvaluated
    }
    It 'renders denied Security access explicitly and retains the WHEA event severity and corrected title' {
        $script:L=@{HtmlSecCrit='Critical';HtmlSecBoot='Boot';HtmlSecHw='Hardware';HtmlSecCrash='Crash';HtmlSecDrv='Drivers';HtmlSecSec='Security';HtmlNoEvents='Empty';HtmlRange='Range {0}';HtmlLang='en'}
        $script:AtlasEventsKB=@{'*|Microsoft-Windows-WHEA-Logger|46'=@{Title='Fatal memory hardware error';Level='INFO';Cause='Fixture';Action='Investigate'}}
        Mock _Query-Events {
            if($LogName -eq 'Security'){throw 'Access denied'}
            if($Ids -contains 46){[pscustomobject]@{LogName='System';ProviderName='Microsoft-Windows-WHEA-Logger';Id=46;Level=2;TimeCreated=[datetime]'2026-11-17';Message='Fatal memory event'}}
        }
        Mock Write-AtlasShareableReport {$script:RenderedEventHtml=$Content}
        _Build-HtmlReport -OutPath 'fixture.html'|Should -Be 'fixture.html'
        $script:RenderedEventHtml|Should -Match 'NotEvaluated: Security'
        $script:RenderedEventHtml|Should -Match 'CRITICAL</span><span class=.ev-title.>Fatal memory hardware error'
    }
    It 'renders an observed empty query as zero events, including the Security section' {
        $script:L=@{HtmlSecCrit='Critical';HtmlSecBoot='Boot';HtmlSecHw='Hardware';HtmlSecCrash='Crash';HtmlSecDrv='Drivers';HtmlSecSec='Security';HtmlNoEvents='Observed empty';HtmlRange='Range {0}';HtmlLang='en'}
        Mock _Query-Events {}
        Mock Write-AtlasShareableReport {$script:RenderedEventHtml=$Content}
        _Build-HtmlReport -OutPath 'fixture.html'|Should -Be 'fixture.html'
        $script:RenderedEventHtml|Should -Not -Match '\(1\)|NotEvaluated'
        $script:RenderedEventHtml|Should -Match 'Security <span class=.count.>\(0\)'
    }
}

Describe 'Persistent handover evidence' {
    BeforeAll {
        . (Join-Path (Split-Path -Parent $PSScriptRoot) 'src/lib/Release.ps1')
        . (Join-Path (Split-Path -Parent $PSScriptRoot) 'src/lib/Reports.ps1')
        $script:Items=@('Recovery backup independently checked','Manual customer handover')
    }
    It 'starts every item as not verified' {
        $path=Join-Path $TestDrive 'new.json';$result=Get-AtlasHandoverChecklist -Path $path -Items $script:Items
        @($result.Items|Where-Object State -ne NotVerified).Count|Should -Be 0
        $result.HandoverId|Should -Match '^[a-f0-9]{32}$'
    }
    It 'persists manual state, evidence and timestamp across reloads with previous backup' {
        $path=Join-Path $TestDrive 'persist.json';$state=Get-AtlasHandoverChecklist -Path $path -Items $script:Items
        Save-AtlasHandoverChecklist -Path $path -Checklist $state
        $state.Items[0].State='ManualConfirmed';$state.Items[0].Evidence='Fixture external recovery check';$state.Items[0].CheckedUtc=[datetime]::UtcNow.ToString('o')
        Save-AtlasHandoverChecklist -Path $path -Checklist $state
        $loaded=Get-AtlasHandoverChecklist -Path $path -Items $script:Items
        $loaded.Items[0].State|Should -Be ManualConfirmed;$loaded.Items[1].State|Should -Be NotVerified
        Test-Path -LiteralPath ($path+'.previous')|Should -BeTrue
    }
    It 'does not overwrite valid evidence with an unsupported or incomplete confirmation' {
        $path=Join-Path $TestDrive 'guard.json';$state=Get-AtlasHandoverChecklist -Path $path -Items $script:Items
        Save-AtlasHandoverChecklist -Path $path -Checklist $state
        $before=[IO.File]::ReadAllText($path);$state.Items[0].State='ManualConfirmed'
        {Save-AtlasHandoverChecklist -Path $path -Checklist $state}|Should -Throw '*Invalid checklist*'
        [IO.File]::ReadAllText($path)|Should -Be $before
    }
    It 'rejects changed items instead of carrying confirmations onto a different checklist' {
        $path=Join-Path $TestDrive 'changed.json';$state=Get-AtlasHandoverChecklist -Path $path -Items $script:Items
        Save-AtlasHandoverChecklist -Path $path -Checklist $state
        {Get-AtlasHandoverChecklist -Path $path -Items @('Different requirement','Manual customer handover')}|Should -Throw
    }
    It 'uses the filename ID and rejects a stale concurrent save while accepting the documented translation' {
        $id = [guid]::NewGuid().ToString('N')
        $path = Join-Path $TestDrive "$id.json"
        $first = Get-AtlasHandoverChecklist $path $script:Items
        $first.HandoverId | Should -Be $id
        Save-AtlasHandoverChecklist $path $first
        $translation = @('Respaldo verificado','Entrega manual')
        $second = Get-AtlasHandoverChecklist $path $translation -AlternateItems $script:Items
        $second.Items[0].Text | Should -Be $translation[0]
        $first.Items[0].State = 'ManualConfirmed'
        $first.Items[0].CheckedUtc = [datetime]::UtcNow.ToString('o')
        $first.Items[0].Evidence = 'Verified by first window'
        Save-AtlasHandoverChecklist $path $first
        { Save-AtlasHandoverChecklist $path $second } | Should -Throw '*another window*'
        (Get-AtlasHandoverChecklist $path $script:Items).Items[0].State | Should -Be ManualConfirmed
    }
}

Describe 'Report and license integration boundaries' {
    BeforeAll { $script:RepoRoot=Split-Path -Parent $PSScriptRoot }
    It 'contains no automatic clipboard copy or registry key-decoding fallback' {
        $text=[IO.File]::ReadAllText((Join-Path $script:RepoRoot 'src/tools/Invoke-ExtraerLicencias.ps1'))
        $text|Should -Not -Match '\|\s*clip\b|DigitalProductId|BackupProductKeyDefault'
        $text|Should -Match "-cne 'REVEAL'";$text|Should -Match "-ceq 'COPY'"
    }
    It 'does not extract cleartext WLAN passwords' {
        [IO.File]::ReadAllText((Join-Path $script:RepoRoot 'src/tools/Invoke-AuditoriaRouter.ps1'))|Should -Not -Match 'key=clear'
    }
    It 'does not offer an HTML check-all that fabricates completed handover evidence' {
        $text=[IO.File]::ReadAllText((Join-Path $script:RepoRoot 'src/tools/Invoke-EntregaPC.ps1'))
        $text|Should -Not -Match 'toggleAll\('
        $text|Should -Match 'Save-AtlasHandoverChecklist';$text|Should -Match "State='NotVerified'"
    }
}

Describe 'Bilingual tool cards and search' {
    BeforeAll {
        $script:RepoRoot=Split-Path -Parent $PSScriptRoot
        . (Join-Path $PSScriptRoot 'SourceTestHelpers.ps1')
        . (Get-TestFunction $script:RepoRoot 'src/gui/MainWindow.ps1' 'Get-AtlasToolDisplay')
        . (Get-TestFunction $script:RepoRoot 'src/gui/MainWindow.ps1' 'Test-AtlasToolQuery')
        $script:Catalog=(Get-Content (Join-Path $script:RepoRoot 'config/tools.json') -Raw -Encoding UTF8|ConvertFrom-Json).tools
    }
    It 'has coherent English and Spanish labels for all 27 entries' {
        $script:Catalog.Count|Should -Be 27
        foreach($tool in $script:Catalog){$tool.nameEs|Should -Not -BeNullOrEmpty;$tool.descriptionEs|Should -Not -BeNullOrEmpty}
    }
    It 'renders Spanish explicitly and falls back to English for other languages' {
        $tool=$script:Catalog|Where-Object id -eq diagnostico-eventos
        (Get-AtlasToolDisplay -Tool $tool -Language es).Name|Should -Be 'Analizar eventos'
        (Get-AtlasToolDisplay -Tool $tool -Language fr).Name|Should -Be $tool.name
    }
    It 'finds either language without case or accent sensitivity' {
        $tool=$script:Catalog|Where-Object id -eq mod-personalizacion
        Test-AtlasToolQuery -Tool $tool -Query 'MENU INICIO'|Should -BeTrue
        Test-AtlasToolQuery -Tool $tool -Query 'windows settings'|Should -BeTrue
        Test-AtlasToolQuery -Tool $tool -Query 'impossible-token'|Should -BeFalse
    }
}
