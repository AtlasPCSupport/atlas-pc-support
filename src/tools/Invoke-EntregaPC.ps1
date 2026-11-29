# ============================================================
# Invoke-EntregaPC  ->  PC Handover Report
#
# i18n: Option A (en default + full es secondary). Function name
# kept as Invoke-EntregaPC for tools.json compatibility.
# ============================================================

function Invoke-EntregaPC {
    [CmdletBinding()]
    param()


    $T = @{
        en = @{
            NeedAdmin1   = 'WARNING: This script needs Administrator permissions.'
            NeedAdmin2   = "Right-click the file and select 'Run with PowerShell' as administrator."
            HeaderSub    = '        P C   S U P P O R T              '
            HdrBar       = '========================================='
            CfgUser      = '--- CONFIGURING CURRENT USER: [{0}] ---'
            CancelHint   = "   (Type '0' at any time to cancel and go back)"
            AskFullName  = "   -> Customer's full name"
            AskPwdHint   = '   -> Password (blank: unchanged when editing; allowed only for new standard accounts)'
            AskPwdLbl    = '      Password'
            UpdName      = '   [OK] Display name updated to: {0}'
            UpdPwd       = '   [OK] Password set.'
            NoPwd        = '   [i] Existing password unchanged.'
            ErrFmt       = '   [ERROR] {0}'
            AdminNeedsPwd = 'Administrator accounts require a non-empty password.'
            BadRole      = 'Choose Y/S for administrator or N for standard user.'
            ReloadPanel  = 'Close and reopen the current Atlas panel before changing accounts.'
            TokenAccount = '   Account used by this window: {0}. Elevation with another login changes this account.'
            PartialUser  = 'Account {0} was created, but its group setup could not be completed.'
            SystemUser   = 'Built-in Windows accounts cannot be deleted by this tool.'
            CurrentUser  = 'The account used by this window cannot be deleted.'
            PwdResetWarn = 'Resetting a password can affect EFS, certificates and saved credentials. Verify recovery first.'
            PwdResetConfirm = "Type RESET to set a new password for '{0}' (anything else cancels)"
            PwdResetWord = 'RESET'
            ReturnHint   = "`n   Press ENTER to return to the main menu..."
            CreateUser   = '--- CREATING NEW USER ---'
            AskNewLogon  = '   -> Internal account name (e.g. jorge, no spaces)'
            AskNewDisp   = '   -> Display name (e.g. Jorge Martinez)'
            AskAdmin     = '   -> Make this user an Administrator? (Y/N)'
            UserCreated  = "   [OK] User '{0}' created."
            GrantedAdm   = '   [OK] Administrator permissions granted.'
            GrantedStd   = '   [OK] Standard user permissions granted.'
            RenameTitle  = '--- RENAME COMPUTER ---'
            CurrName     = '   Current name: {0}'
            AskNewName   = '   -> New name (0 to cancel)'
            BadName      = "`n   [ERROR] Invalid name. Only A-Z 0-9 and dash, max 15."
            EnterBack    = "`n   ENTER to go back"
            NameOk       = '   [OK] Name changed to: {0}'
            NeedReboot   = '   You must reboot the computer to apply.'
            BuildingHtml = '--- GENERATING HANDOVER CHECKLIST (HTML) ---'
            Gathering    = '   Gathering computer information...'
            ErrEquipo    = "Error getting computer info: {0}"
            ErrAct       = "Could not query activation."
            ErrUsers     = 'User list error: {0}'
            ErrDisks     = 'Disk error: {0}'
            BLNotAvail   = 'BitLocker not available: {0}'
            ErrVols      = 'Volume error: {0}'
            ErrHotfix    = 'HotFix error: {0}'
            NoNet        = 'No active interfaces.'
            HtmlSavedOk  = '   [OK] HTML report saved at:'
            OpeningBrw   = '   Opening in browser...'
            CouldNotSave = '   [ERROR] Could not save: {0}'
            HtmlLang     = 'en'
            HtmlTitle    = '{0} - Handover Checklist - {1}'
            HtmlSubTitle = 'Handover Checklist - {0}'
            HtmlMeta     = 'Generated: {0} - Operator: {1}'
            HtmlSecEquipo= 'Computer'
            HtmlSecAct   = 'Windows Activation'
            HtmlSecUsers = 'Users'
            HtmlULocal   = 'Enabled local accounts'
            HtmlUAdmin   = 'Administrators'
            HtmlSecBL    = 'BitLocker'
            HtmlBLNote   = 'Save Recovery Keys somewhere outside the PC (password manager, signed printout, customer folder).'
            HtmlSecDisks = 'Physical disks'
            HtmlVolumes  = 'Volumes'
            HtmlSecNet   = 'Network'
            HtmlSecDef   = 'Windows Defender'
            HtmlSecHF    = 'Latest updates (top 10)'
            HtmlSecChk   = 'Manual pre-handover checklist'
            HtmlSecSig   = 'Signatures'
            HtmlSigTech  = 'Technician signature'
            HtmlSigCust  = 'Customer signature'
            HtmlDateLine = 'Handover date: ____________________'
            HtmlFooter   = 'Atlas PC Support - Report generated automatically - Save this file or print to PDF for the record'
            BtnPrint     = '[Print / Save PDF]'
            BtnCheckAll  = '[Check all]'
            ColModel     = 'Model'
            ColSerial    = 'Serial'
            ColSize      = 'Size'
            ColHealth    = 'Health'
            ColType      = 'Type'
            ColDrive     = 'Drive'
            ColLabel     = 'Label'
            ColFree      = 'Free'
            ColTotal     = 'Total'
            ColFs        = 'FS'
            ColHotfix    = 'HotFix'
            ColInstalled = 'Installed'
            ColTypeKB    = 'Type'
            RowName      = 'Name'
            RowMaker     = 'Manufacturer'
            RowModel     = 'Model'
            RowBios      = 'BIOS Serial'
            RowOs        = 'OS'
            RowVer       = 'Version'
            RowBuild     = 'Build'
            RowArch      = 'Architecture'
            RowRam       = 'Total RAM'
            RowAvOn      = 'AV Enabled'
            RowAvRT      = 'RealTime Protection'
            RowAvSig     = 'AV Signature'
            ChkItems     = @(
                'Hardware tested (display, keyboard, touch, audio, USB, webcam, fingerprint)',
                'Battery at 100% and charger included',
                'Antivirus active and up to date',
                'BitLocker enabled and recovery key saved in a safe place',
                'Windows Update up to date',
                'Browser clean (no technician accounts saved)',
                'Customer account created with the correct name',
                'Password handed over physically or via secure channel',
                'Customer informed about warranty and contact',
                'Computer cleaned (dust, screen, keyboard)',
                'Customer documents recovered and restored',
                'Customer-requested programs installed'
            )
            RemoveUserTitle = '--- REMOVE USER ACCOUNT ---'
            ChangePwdTitle  = '--- CHANGE USER PASSWORD ---'
            NoUsersFound    = '   [!] No local user accounts found.'
            UserRemovedOk   = "   [OK] User account '{0}' deleted."
            AskNewPwdFor    = "   -> New password for '{0}' (type blindly and press ENTER. Leave blank for no password)"
            PwdChangedOk    = "   [OK] Password updated for '{0}'."
            NoPwdSetOk      = "   [OK] Password removed for '{0}'."
            MainOpt1     = '[ 1 ]  Hand over computer (current user: {0})'
            MainOpt2     = '[ 2 ]  Create an additional new user'
            MainOpt3     = '[ 3 ]  Remove a user account'
            MainOpt4     = '[ 4 ]  Change password of a user'
            MainOpt5     = '[ 5 ]  Rename computer'
            MainOpt6     = '[ 6 ]  Generate HANDOVER CHECKLIST (report)'
            MainOpt7     = '[ 7 ]  Quit and close tool'
            MainPrompt   = 'Select an option [1-7]'
            BadOption    = 'Invalid option.'
        }
        es = @{
            NeedAdmin1   = 'ATENCION: Este script necesita permisos de Administrador.'
            NeedAdmin2   = "Haz clic derecho en el archivo y selecciona 'Ejecutar con PowerShell' como administrador."
            HeaderSub    = '        P C   S U P P O R T              '
            HdrBar       = '========================================='
            CfgUser      = '--- CONFIGURANDO USUARIO ACTUAL: [{0}] ---'
            CancelHint   = "   (Escriba '0' en cualquier momento para cancelar y volver)"
            AskFullName  = '   -> Nombre y apellido del cliente'
            AskPwdHint   = '   -> Contrasena (vacia: no cambia al editar; permitida solo en nuevas cuentas estandar)'
            AskPwdLbl    = '      Clave'
            UpdName      = '   [OK] Nombre actualizado a: {0}'
            UpdPwd       = '   [OK] Contrasena establecida.'
            NoPwd        = '   [i] La contrasena existente no se modifico.'
            ErrFmt       = '   [ERROR] {0}'
            AdminNeedsPwd = 'Una cuenta administradora necesita una contrasena no vacia.'
            BadRole      = 'Elige S/Y para administrador o N para usuario estandar.'
            ReloadPanel  = 'Cierra y vuelve a abrir el panel Atlas actualizado antes de cambiar cuentas.'
            TokenAccount = '   Cuenta usada por esta ventana: {0}. Al elevar con otro usuario, esta es su cuenta.'
            PartialUser  = 'La cuenta {0} se creo, pero no se pudo completar su asignacion de grupo.'
            SystemUser   = 'Esta herramienta no permite eliminar cuentas integradas de Windows.'
            CurrentUser  = 'No se puede eliminar la cuenta usada por esta ventana.'
            PwdResetWarn = 'Restablecer la clave puede afectar EFS, certificados y credenciales guardadas. Verifica la recuperacion.'
            PwdResetConfirm = "Escribe CAMBIAR para establecer la clave de '{0}' (otra respuesta cancela)"
            PwdResetWord = 'CAMBIAR'
            ReturnHint   = "`n   Presione ENTER para volver al menu principal..."
            CreateUser   = '--- CREANDO NUEVO USUARIO ---'
            AskNewLogon  = '   -> Nombre interno de la cuenta (ej. jorge, sin espacios)'
            AskNewDisp   = '   -> Nombre completo para la pantalla (ej. Jorge Martinez)'
            AskAdmin     = '   -> Hacer a este usuario Administrador? (S/N)'
            UserCreated  = "   [OK] Usuario '{0}' creado correctamente."
            GrantedAdm   = '   [OK] Permisos de Administrador concedidos.'
            GrantedStd   = '   [OK] Permisos de Usuario Estandar concedidos.'
            RenameTitle  = '--- RENOMBRAR EQUIPO ---'
            CurrName     = '   Nombre actual: {0}'
            AskNewName   = '   -> Nuevo nombre (0 para cancelar)'
            BadName      = "`n   [ERROR] Nombre invalido. Solo A-Z 0-9 y guion, max 15."
            EnterBack    = "`n   ENTER para volver"
            NameOk       = '   [OK] Nombre cambiado a: {0}'
            NeedReboot   = '   Debe reiniciar el equipo para aplicar.'
            BuildingHtml = '--- GENERANDO CHECKLIST DE ENTREGA (HTML) ---'
            Gathering    = '   Recopilando informacion del equipo...'
            ErrEquipo    = 'Error obteniendo info equipo: {0}'
            ErrAct       = 'No se pudo consultar activacion.'
            ErrUsers     = 'Error usuarios: {0}'
            ErrDisks     = 'Error discos: {0}'
            BLNotAvail   = 'BitLocker no disponible: {0}'
            ErrVols      = 'Error volumenes: {0}'
            ErrHotfix    = 'Error HotFix: {0}'
            NoNet        = 'Sin interfaces activas.'
            HtmlSavedOk  = '   [OK] Reporte HTML guardado en:'
            OpeningBrw   = '   Abriendo en navegador...'
            CouldNotSave = '   [ERROR] No se pudo guardar: {0}'
            HtmlLang     = 'es'
            HtmlTitle    = '{0} - Checklist Entrega - {1}'
            HtmlSubTitle = 'Checklist de Entrega &mdash; {0}'
            HtmlMeta     = 'Generado: {0} &middot; Operador: {1}'
            HtmlSecEquipo= 'Equipo'
            HtmlSecAct   = 'Activacion Windows'
            HtmlSecUsers = 'Usuarios'
            HtmlULocal   = 'Locales habilitados'
            HtmlUAdmin   = 'Administradores'
            HtmlSecBL    = 'BitLocker'
            HtmlBLNote   = 'Guarda las Recovery Keys en un sitio fuera del PC (gestor de contrasenas, impresion firmada, carpeta cliente).'
            HtmlSecDisks = 'Discos fisicos'
            HtmlVolumes  = 'Volumenes'
            HtmlSecNet   = 'Red'
            HtmlSecDef   = 'Windows Defender'
            HtmlSecHF    = 'Ultimas actualizaciones (top 10)'
            HtmlSecChk   = 'Checklist manual pre-entrega'
            HtmlSecSig   = 'Firmas'
            HtmlSigTech  = 'Firma Tecnico'
            HtmlSigCust  = 'Firma Cliente'
            HtmlDateLine = 'Fecha entrega: ____________________'
            HtmlFooter   = 'Atlas PC Support - Reporte generado automaticamente - Guarda este archivo o impr. a PDF para registro'
            BtnPrint     = '[Imprimir / Guardar PDF]'
            BtnCheckAll  = '[Marcar todos]'
            ColModel     = 'Modelo'
            ColSerial    = 'Serial'
            ColSize      = 'Tamano'
            ColHealth    = 'Salud'
            ColType      = 'Tipo'
            ColDrive     = 'Drive'
            ColLabel     = 'Label'
            ColFree      = 'Libre'
            ColTotal     = 'Total'
            ColFs        = 'FS'
            ColHotfix    = 'HotFix'
            ColInstalled = 'Instalado'
            ColTypeKB    = 'Tipo'
            RowName      = 'Nombre'
            RowMaker     = 'Fabricante'
            RowModel     = 'Modelo'
            RowBios      = 'Serial BIOS'
            RowOs        = 'OS'
            RowVer       = 'Version'
            RowBuild     = 'Build'
            RowArch      = 'Arquitectura'
            RowRam       = 'RAM total'
            RowAvOn      = 'AV Enabled'
            RowAvRT      = 'RealTime Protection'
            RowAvSig     = 'AV Signature'
            ChkItems     = @(
                'Hardware probado (pantalla, teclado, tactil, audio, USB, webcam, lector huellas)',
                'Bateria al 100% y cargador incluido',
                'Antivirus activo y actualizado',
                'BitLocker activado y recovery key guardada en sitio seguro',
                'Windows Update al dia',
                'Navegador limpio (sin cuentas guardadas del tecnico)',
                'Usuario cliente creado con nombre correcto',
                'Password entregada fisicamente o por canal seguro',
                'Cliente informado sobre garantia y contacto',
                'Equipo limpio (polvo, pantalla, teclado)',
                'Documentos de cliente recuperados y restaurados',
                'Programas solicitados por el cliente instalados'
            )
            RemoveUserTitle = '--- QUITAR CUENTA DE USUARIO ---'
            ChangePwdTitle  = '--- CAMBIAR CONTRASENA DE USUARIO ---'
            NoUsersFound    = '   [!] No se encontraron cuentas locales de usuario.'
            UserRemovedOk   = "   [OK] Cuenta de usuario '{0}' eliminada correctamente."
            AskNewPwdFor    = "   -> Nueva contrasena para '{0}' (Escriba a ciegas y presione ENTER. Deje en blanco para sin clave)"
            PwdChangedOk    = "   [OK] Contrasena actualizada para '{0}'."
            NoPwdSetOk      = "   [OK] Se elimino la contrasena para '{0}'."
            MainOpt1     = '[ 1 ]  Entregar equipo (Usuario actual: {0})'
            MainOpt2     = '[ 2 ]  Crear un usuario nuevo adicional'
            MainOpt3     = '[ 3 ]  Quitar cuenta de usuario'
            MainOpt4     = '[ 4 ]  Cambiar contrasena de un usuario'
            MainOpt5     = '[ 5 ]  Renombrar equipo'
            MainOpt6     = '[ 6 ]  Generar CHECKLIST DE ENTREGA (reporte)'
            MainOpt7     = '[ 7 ]  Salir y cerrar herramienta'
            MainPrompt   = 'Seleccione una opcion [1-7]'
            BadOption    = 'Opcion no valida.'
        }
    }
    $lang = Get-AtlasToolLanguage
    if (-not $T.ContainsKey($lang)) { $lang = 'en' }
    $L = $T[$lang]
    $atlasToolkitReady = [bool](Get-Command Write-AtlasHeader -ErrorAction SilentlyContinue)

function Wait-AtlasReturn {
    param([string]$Message = $L.ReturnHint)
    $cleanMsg = ($Message -replace "^[`r`n\s]+", '').Trim()
    if ($atlasToolkitReady -and (Get-Command Wait-AtlasExit -ErrorAction SilentlyContinue)) {
        if ([string]::IsNullOrWhiteSpace($cleanMsg)) { $cleanMsg = 'Press ENTER to continue...' }
        Wait-AtlasExit -Message $cleanMsg
        return
    }
    if (-not [string]::IsNullOrWhiteSpace($Message)) {
        Write-Host $Message -ForegroundColor DarkGray
    }
    $null = Read-Host
}

if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning $L.NeedAdmin1
    Write-Warning $L.NeedAdmin2
    Wait-AtlasReturn -Message $L.ReturnHint
    return
}

$Host.UI.RawUI.BackgroundColor = "Black"
$Host.UI.RawUI.ForegroundColor = "White"
Clear-Host

function Escribir-Centrado {
    param([string]$texto, [string]$color)
    $anchoConsola = $Host.UI.RawUI.WindowSize.Width
    $espacios = " " * ([math]::Max(0, [math]::Floor(($anchoConsola - $texto.Length) / 2)))
    Write-Host ($espacios + $texto) -ForegroundColor $color
}

function Mostrar-Encabezado {
    Clear-Host
    if ($atlasToolkitReady) {
        Write-Host ''
        Write-AtlasHeader -Title 'ATLAS PC SUPPORT' -Color Yellow
        Write-AtlasStep ($L.HeaderSub.Trim())
        Write-Host ''
        return
    }
    Write-Host "`n"
    Escribir-Centrado " █████╗ ████████╗██╗      █████╗ ███████╗" "DarkYellow"
    Escribir-Centrado "██╔══██╗╚══██╔══╝██║     ██╔══██╗██╔════╝" "DarkYellow"
    Escribir-Centrado "███████║   ██║   ██║     ███████║███████╗" "DarkYellow"
    Escribir-Centrado "██╔══██║   ██║   ██║     ██╔══██║╚════██║" "DarkYellow"
    Escribir-Centrado "██║  ██║   ██║   ███████╗██║  ██║███████║" "DarkYellow"
    Escribir-Centrado "╚═╝  ╚═╝   ╚═╝   ╚══════╝╚═╝  ╚═╝╚══════╝" "DarkYellow"
    Escribir-Centrado $L.HeaderSub "DarkYellow"
    Escribir-Centrado $L.HdrBar "DarkGray"
    Write-Host "`n"
}

function Modificar-UsuarioActual {
    try {
        if (-not (Get-Command Get-AtlasCurrentUserSid -ErrorAction SilentlyContinue)) { throw $L.ReloadPanel }
        $user = Get-LocalUser -SID (Get-AtlasCurrentUserSid) -ErrorAction Stop
        if (-not $user.SID) { throw 'The account used by this window is not a verified local account.' }
        $userName = $user.Name
    } catch {
        Write-Host ($L.ErrFmt -f $_.Exception.Message) -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }
    Escribir-Centrado ($L.CfgUser -f $userName) "Cyan"
    Write-Host ($L.TokenAccount -f $userName) -ForegroundColor Yellow
    Write-Host ""
    Write-Host $L.CancelHint -ForegroundColor DarkGray
    Write-Host ""

    $newDisplayName = Read-Host $L.AskFullName
    if ($newDisplayName -eq "0") { return }

    Write-Host $L.AskPwdHint -ForegroundColor Yellow
    $securePassword = Read-Host $L.AskPwdLbl -AsSecureString

    try {
        if (![string]::IsNullOrWhiteSpace($newDisplayName)) {
            Set-LocalUser -SID $user.SID -FullName $newDisplayName -ErrorAction Stop
            Write-Host ("`n" + ($L.UpdName -f $newDisplayName)) -ForegroundColor Green
        }
        if ($securePassword.Length -gt 0) {
            Write-Host $L.PwdResetWarn -ForegroundColor Yellow
            $confirm = Read-Host ($L.PwdResetConfirm -f $userName)
            if ($confirm -ne $L.PwdResetWord) { return }
            Set-LocalUser -SID $user.SID -Password $securePassword -ErrorAction Stop
            Write-Host $L.UpdPwd -ForegroundColor Green
        } else {
            Write-Host ("`n" + $L.NoPwd) -ForegroundColor Green
        }
    } catch {
        Write-Host ("`n" + ($L.ErrFmt -f $_.Exception.Message)) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.ReturnHint
}

function Crear-NuevoUsuario {
    Escribir-Centrado $L.CreateUser "Cyan"
    Write-Host ""
    Write-Host $L.CancelHint -ForegroundColor DarkGray
    Write-Host ""

    $newUser = Read-Host $L.AskNewLogon
    if ($newUser -eq "0" -or [string]::IsNullOrWhiteSpace($newUser)) { return }

    $newDisplayName = Read-Host $L.AskNewDisp
    if ($newDisplayName -eq "0") { return }

    Write-Host $L.AskPwdHint -ForegroundColor Yellow
    $securePassword = Read-Host $L.AskPwdLbl -AsSecureString

    $esAdmin = Read-Host $L.AskAdmin
    if ($esAdmin -eq "0") { return }
    $esAdmin = ([string]$esAdmin).Trim()
    if ($esAdmin -notmatch '^[sSyYnN]$') {
        Write-Host $L.BadRole -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }
    $makeAdmin = $esAdmin -match '^[sSyY]$'
    if ($makeAdmin -and $securePassword.Length -eq 0) {
        Write-Host $L.AdminNeedsPwd -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    $createdUser = $null
    try {
        if ($securePassword.Length -gt 0) {
            $createdUser = New-LocalUser -Name $newUser -FullName $newDisplayName -Password $securePassword -PasswordNeverExpires:$true -ErrorAction Stop
        } else {
            $createdUser = New-LocalUser -Name $newUser -FullName $newDisplayName -NoPassword -ErrorAction Stop
        }
        if (-not $createdUser.SID) { throw 'The new account SID could not be verified.' }
        $groupSid = if ($makeAdmin) { 'S-1-5-32-544' } else { 'S-1-5-32-545' }
        $members = @(Get-LocalGroupMember -SID $groupSid -ErrorAction Stop)
        if ([string]$createdUser.SID -notin @($members | ForEach-Object { [string]$_.SID })) {
            Add-LocalGroupMember -SID $groupSid -Member ([string]$createdUser.SID) -ErrorAction Stop
        }
        $members = @(Get-LocalGroupMember -SID $groupSid -ErrorAction Stop)
        if ([string]$createdUser.SID -notin @($members | ForEach-Object { [string]$_.SID })) {
            throw 'The requested group membership could not be verified.'
        }
        Write-Host ("`n" + ($L.UserCreated -f $newUser)) -ForegroundColor Green
        Write-Host $(if ($makeAdmin) { $L.GrantedAdm } else { $L.GrantedStd }) -ForegroundColor Green
    } catch {
        if ($createdUser.SID) { Write-Host ($L.PartialUser -f $newUser) -ForegroundColor Yellow }
        Write-Host ("`n" + ($L.ErrFmt -f $_.Exception.Message)) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.ReturnHint
}

function Get-AtlasLocalUsersList {
    try {
        return @(Get-LocalUser -ErrorAction Stop)
    } catch {
        return @(Get-CimInstance -OperationTimeoutSec 10 Win32_UserAccount -Filter "LocalAccount=True" -ErrorAction SilentlyContinue | ForEach-Object {
            [pscustomobject]@{ Name = $_.Name; SID = $_.SID; Enabled = -not $_.Disabled; FullName = $_.FullName }
        })
    }
}

function Quitar-UsuarioLocal {
    Escribir-Centrado $L.RemoveUserTitle "Cyan"
    Write-Host ""
    Write-Host $L.CancelHint -ForegroundColor DarkGray
    Write-Host ""

    $users = Get-AtlasLocalUsersList
    if ($users.Count -eq 0) {
        Write-Host $L.NoUsersFound -ForegroundColor Yellow
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    Write-Host "   Local Accounts:" -ForegroundColor Cyan
    for ($i = 0; $i -lt $users.Count; $i++) {
        $u = $users[$i]
        $statusStr = if ($u.Enabled) { "Enabled" } else { "Disabled" }
        $dispStr = if ($u.FullName) { " ($($u.FullName))" } else { "" }
        Write-Host ("   [{0}] {1}{2} - Status: {3}" -f ($i + 1), $u.Name, $dispStr, $statusStr) -ForegroundColor White
    }
    Write-Host ""

    $sel = Read-Host "   Select user number to remove (0 to cancel)"
    if ($sel -eq '0' -or [string]::IsNullOrWhiteSpace($sel)) { return }

    $index = 0
    if (-not [int]::TryParse($sel, [ref]$index) -or $index -lt 1 -or $index -gt $users.Count) {
        Write-Host "`n   [ERROR] Invalid selection." -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    $target = $users[$index - 1]
    $targetUser = $target.Name
    try {
        if (-not (Get-Command Assert-AtlasLocalAdminRetention -ErrorAction SilentlyContinue)) { throw $L.ReloadPanel }
        if (-not $target.SID) { throw 'The selected account SID could not be verified.' }
        if ([string]$target.SID -eq (Get-AtlasCurrentUserSid)) { throw $L.CurrentUser }
        if ([string]$target.SID -match '-(500|501|503|504)$') { throw $L.SystemUser }
    } catch {
        Write-Host ($L.ErrFmt -f $_.Exception.Message) -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    $confirm = Read-Host ("`n   ARE YOU SURE you want to DELETE user '$targetUser'? Type 'DELETE' to confirm")
    if ($confirm -ne 'DELETE' -and $confirm -ne 'BORRAR') {
        Write-Host "   [X] Cancelled. Account '$targetUser' was NOT deleted." -ForegroundColor Yellow
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    try {
        Assert-AtlasLocalAdminRetention -TargetSid ([string]$target.SID)
        Remove-LocalUser -SID $target.SID -ErrorAction Stop
        $remaining = @(Get-LocalUser -ErrorAction Stop | Where-Object { [string]$_.SID -eq [string]$target.SID })
        if ($remaining.Count) { throw 'The account still exists after removal.' }
        Write-Host ("`n" + ($L.UserRemovedOk -f $targetUser)) -ForegroundColor Green
    } catch {
        Write-Host ("`n" + ($L.ErrFmt -f $_.Exception.Message)) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.ReturnHint
}

function Cambiar-PasswordUsuario {
    Escribir-Centrado $L.ChangePwdTitle "Cyan"
    Write-Host ""
    Write-Host $L.CancelHint -ForegroundColor DarkGray
    Write-Host ""

    $users = Get-AtlasLocalUsersList
    if ($users.Count -eq 0) {
        Write-Host $L.NoUsersFound -ForegroundColor Yellow
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    Write-Host "   Local Accounts:" -ForegroundColor Cyan
    for ($i = 0; $i -lt $users.Count; $i++) {
        $u = $users[$i]
        $statusStr = if ($u.Enabled) { "Enabled" } else { "Disabled" }
        $dispStr = if ($u.FullName) { " ($($u.FullName))" } else { "" }
        Write-Host ("   [{0}] {1}{2} - Status: {3}" -f ($i + 1), $u.Name, $dispStr, $statusStr) -ForegroundColor White
    }
    Write-Host ""

    $sel = Read-Host "   Select user number to change password (0 to cancel)"
    if ($sel -eq '0' -or [string]::IsNullOrWhiteSpace($sel)) { return }

    $index = 0
    if (-not [int]::TryParse($sel, [ref]$index) -or $index -lt 1 -or $index -gt $users.Count) {
        Write-Host "`n   [ERROR] Invalid selection." -ForegroundColor Red
        Wait-AtlasReturn -Message $L.ReturnHint
        return
    }

    $target = $users[$index - 1]
    $targetUser = $target.Name

    Write-Host ($L.AskNewPwdFor -f $targetUser) -ForegroundColor Yellow
    $securePassword = Read-Host $L.AskPwdLbl -AsSecureString

    try {
        if ($securePassword.Length -eq 0) {
            Write-Host $L.NoPwd -ForegroundColor Yellow
            return
        }
        Write-Host $L.PwdResetWarn -ForegroundColor Yellow
        $confirm = Read-Host ($L.PwdResetConfirm -f $targetUser)
        if ($confirm -ne $L.PwdResetWord) { return }
        if (-not $target.SID) { throw 'The selected account SID could not be verified.' }
        Set-LocalUser -SID $target.SID -Password $securePassword -ErrorAction Stop
        Write-Host ("`n" + ($L.PwdChangedOk -f $targetUser)) -ForegroundColor Green
    } catch {
        Write-Host ("`n" + ($L.ErrFmt -f $_.Exception.Message)) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.ReturnHint
}

function Renombrar-Equipo {
    Escribir-Centrado $L.RenameTitle "Cyan"
    Write-Host ""
    $actual = $env:COMPUTERNAME
    Write-Host ($L.CurrName -f $actual) -ForegroundColor White
    Write-Host ""
    $nuevo = Read-Host $L.AskNewName
    if ($nuevo -eq "0" -or [string]::IsNullOrWhiteSpace($nuevo)) { return }
    if ($nuevo -notmatch '^[A-Za-z0-9\-]{1,15}$') {
        Write-Host $L.BadName -ForegroundColor Red
        Wait-AtlasReturn -Message $L.EnterBack
        return
    }
    try {
        Rename-Computer -NewName $nuevo -Force -ErrorAction Stop
        Write-Host ("`n" + ($L.NameOk -f $nuevo)) -ForegroundColor Green
        Write-Host $L.NeedReboot -ForegroundColor Yellow
    } catch {
        Write-Host ("`n" + ($L.ErrFmt -f $_.Exception.Message)) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.EnterBack
}

function Get-EntregaNetworkProtection {
    $network = Invoke-AtlasInventoryRead -Source 'IPv4 addresses' -Query { Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop }
    $defender = Invoke-AtlasInventoryRead -Source 'Defender' -Query {
        $status = Get-MpComputerStatus -ErrorAction Stop
        if ($null -eq $status -or $null -eq $status.AntivirusEnabled -or $null -eq $status.RealTimeProtectionEnabled) { throw 'Incomplete Defender response' }
        $status
    }
    [pscustomobject]@{ Network=$network; Defender=$defender }
}

function _Esc-Html {
    param([string]$Text)
    if ($null -eq $Text) { return '' }
    return ([System.Net.WebUtility]::HtmlEncode($Text))
}

function _Row {
    param([string]$Label, [string]$Value)
    $v = _Esc-Html $Value
    $l = _Esc-Html $Label
    return "<tr><th>$l</th><td>$v</td></tr>"
}

function _Brighten-Hex {
    param([string]$Hex, [int]$Delta = 35)
    if (-not $Hex) { return $Hex }
    $h = $Hex.TrimStart('#')
    if ($h.Length -ne 6) { return $Hex }
    try {
        $r = [Math]::Min(255, [Convert]::ToInt32($h.Substring(0,2),16) + $Delta)
        $g = [Math]::Min(255, [Convert]::ToInt32($h.Substring(2,2),16) + $Delta)
        $b = [Math]::Min(255, [Convert]::ToInt32($h.Substring(4,2),16) + $Delta)
        return ('#{0:X2}{1:X2}{2:X2}' -f $r, $g, $b)
    } catch { return $Hex }
}

function _Darken-Hex {
    param([string]$Hex, [int]$Delta = 35)
    if (-not $Hex) { return $Hex }
    $h = $Hex.TrimStart('#')
    if ($h.Length -ne 6) { return $Hex }
    try {
        $r = [Math]::Max(0, [Convert]::ToInt32($h.Substring(0,2),16) - $Delta)
        $g = [Math]::Max(0, [Convert]::ToInt32($h.Substring(2,2),16) - $Delta)
        $b = [Math]::Max(0, [Convert]::ToInt32($h.Substring(4,2),16) - $Delta)
        return ('#{0:X2}{1:X2}{2:X2}' -f $r, $g, $b)
    } catch { return $Hex }
}

function _Load-AtlasBrand {
    $defaults = @{
        Name          = 'Atlas PC Support'
        Accent        = '#FF5500'
        Secondary     = '#002147'
    }
    $candidates = @()
    if ($env:USERPROFILE)    { $candidates += (Join-Path $env:USERPROFILE 'branding.json') }
    if ($env:LOCALAPPDATA)   { $candidates += (Join-Path $env:LOCALAPPDATA 'AtlasPC\branding.json') }
    if ($env:APPDATA)        { $candidates += (Join-Path $env:APPDATA 'AtlasPC\branding.json') }
    $candidates += (Join-Path (Get-Location) 'branding.json')
    foreach ($p in $candidates) {
        if ($p -and (Test-Path -LiteralPath $p)) {
            try {
                $obj = Get-Content -LiteralPath $p -Raw -Encoding UTF8 | ConvertFrom-Json -ErrorAction Stop
                if ($obj) {
                    if ($obj.brand -and $obj.brand.shortName) { $defaults.Name = [string]$obj.brand.shortName }
                    elseif ($obj.brand -and $obj.brand.name)  { $defaults.Name = [string]$obj.brand.name }
                    if ($obj.theme -and $obj.theme.accentColor)    { $defaults.Accent    = [string]$obj.theme.accentColor }
                    if ($obj.theme -and $obj.theme.secondaryColor) { $defaults.Secondary = [string]$obj.theme.secondaryColor }
                    break
                }
            } catch {}
        }
    }
    $defaults.AccentHover   = _Brighten-Hex $defaults.Accent 30
    $defaults.SecondaryDark = _Darken-Hex   $defaults.Secondary 15
    return $defaults
}

function Generar-ChecklistEntrega {
    $handoverDir = Get-AtlasReportDir -SubFolder 'Handover'
    Write-Host 'Checklist manual: ENTER inicia uno nuevo; para continuar indica su ID de 32 caracteres.'
    $handoverId = (Read-Host 'Handover ID').Trim()
    if (-not $handoverId) { $handoverId = [guid]::NewGuid().ToString('N') }
    if ($handoverId -cnotmatch '^[a-f0-9]{32}$') { throw 'Invalid handover ID.' }
    $checklistPath = Join-Path $handoverDir ($handoverId + '.json')
    $otherLanguage = if ($lang -eq 'es') { 'en' } else { 'es' }
    $checklist = Get-AtlasHandoverChecklist -Path $checklistPath -Items $L.ChkItems -AlternateItems $T[$otherLanguage].ChkItems
    if (-not (Test-Path -LiteralPath $checklistPath)) {
        Save-AtlasHandoverChecklist -Path $checklistPath -Checklist $checklist
    }
    do {
        foreach ($row in $checklist.Items) { Write-Host "[$($row.Id)] $($row.State): $($row.Text)" }
        $selection = Read-Host 'Numero para registrar confirmacion; ENTER genera el informe'
        if (-not $selection) { break }
        $number = 0
        if (-not [int]::TryParse($selection,[ref]$number) -or $number -lt 1 -or $number -gt $checklist.Items.Count) { continue }
        $row = $checklist.Items[$number-1]
        $state = Read-Host 'C=confirmacion manual, NA=no aplica, R=pendiente'
        if ($state -eq 'R') { $row.State='NotVerified'; $row.CheckedUtc=$null; $row.Evidence=$null }
        elseif ($state -in @('C','NA')) {
            $note = Read-Host 'Evidencia o motivo (sin claves, contrasenas ni datos personales)'
            if ([string]::IsNullOrWhiteSpace($note) -or $note.Length -gt 500) { Write-AtlasWarn 'Evidencia requerida, maximo 500 caracteres.'; continue }
            $row.State = if ($state -eq 'C') { 'ManualConfirmed' } else { 'NotApplicable' }
            $row.Evidence = $note
            $row.CheckedUtc = [datetime]::UtcNow.ToString('o')
        } else { continue }
        Save-AtlasHandoverChecklist -Path $checklistPath -Checklist $checklist
    } while ($true)
    $trace = Get-AtlasReportTrace -Tool 'PC Handover'
    Write-Host "Checklist persistente: $checklistPath"
    Escribir-Centrado $L.BuildingHtml "Cyan"
    Write-Host ""
    Write-Host $L.Gathering -ForegroundColor Yellow

    $brand         = _Load-AtlasBrand
    $brandName     = $brand.Name
    $accent        = $brand.Accent
    $accentHover   = $brand.AccentHover
    $secondary     = $brand.Secondary
    $secondaryDark = $brand.SecondaryDark

    $now = Get-Date
    $generated = $now.ToString('yyyy-MM-dd HH:mm:ss')
    $hostName  = $env:COMPUTERNAME
    $userName  = $env:USERNAME

    $equipoRows = @()
    try {
        $cs   = Get-CimInstance -OperationTimeoutSec 10 Win32_ComputerSystem -ErrorAction Stop
        $os   = Get-CimInstance -OperationTimeoutSec 10 Win32_OperatingSystem -ErrorAction Stop
        $bios = Get-CimInstance -OperationTimeoutSec 10 Win32_BIOS -ErrorAction SilentlyContinue
        $biosSerial = if ($bios -and $bios.SerialNumber) { [string]$bios.SerialNumber } else { 'N/A' }
        $equipoRows += _Row $L.RowName  $hostName
        $equipoRows += _Row $L.RowMaker ($cs.Manufacturer)
        $equipoRows += _Row $L.RowModel ($cs.Model)
        $equipoRows += _Row $L.RowBios  $biosSerial
        $equipoRows += _Row $L.RowOs    ($os.Caption)
        $equipoRows += _Row $L.RowVer   ($os.Version)
        $equipoRows += _Row $L.RowBuild ($os.BuildNumber)
        $equipoRows += _Row $L.RowArch  ($os.OSArchitecture)
        $equipoRows += _Row $L.RowRam   (("{0:N1} GB" -f ($cs.TotalPhysicalMemory/1GB)))
    } catch {
        $equipoRows += "<tr><td colspan='2' class='err'>$($L.ErrEquipo -f (_Esc-Html $_.Exception.Message))</td></tr>"
    }

    $activacion = ''
    try {
        $activationProbe = Invoke-AtlasNativeProcess -FilePath (Join-Path $env:SystemRoot 'System32\cscript.exe') -Arguments ('//Nologo "{0}" /xpr' -f (Join-Path $env:SystemRoot 'System32\slmgr.vbs')) -TimeoutSeconds 20
        if ($activationProbe.State -ne 'Correct' -or $activationProbe.StdoutTruncated) { throw 'Activation query not evaluated or incomplete.' }
        $activacion = _Esc-Html ($activationProbe.Stdout.Trim() + "`nLocal report only; entitlement not verified.")
    } catch {
        $activacion = "<span class='err'>$($L.ErrAct)</span>"
    }

    $usuariosHtml = ''
    $adminsHtml   = ''
    try {
        $enabledUsers = @(Get-AtlasLocalUsersList | Where-Object { $_.Enabled })
        if ($enabledUsers.Count) {
            $usuariosHtml = ($enabledUsers | ForEach-Object {
                $full = if ($_.FullName) { " ($(_Esc-Html $_.FullName))" } else { '' }
                "<li>$(_Esc-Html $_.Name)$full</li>"
            }) -join ''
        } else {
            $usuariosHtml = '<li class="muted">N/A</li>'
        }
        $adminMembers = @(Get-LocalGroupMember -SID 'S-1-5-32-544' -ErrorAction Stop)
        if ($adminMembers.Count) {
            $adminsHtml = ($adminMembers | ForEach-Object { "<li>$(_Esc-Html $_.Name)</li>" }) -join ''
        } else {
            $adminsHtml = '<li class="muted">N/A</li>'
        }
    } catch {
        $usuariosHtml = "<li class='err'>$($L.ErrUsers -f (_Esc-Html $_.Exception.Message))</li>"
    }

    $bitlockerRows = @()
    try {
        $vols = Get-BitLockerVolume -ErrorAction Stop
        foreach ($v in $vols) {
            $status = "$(_Esc-Html $v.VolumeStatus) - Protection: $(_Esc-Html $v.ProtectionStatus) - Enc: $($v.EncryptionPercentage)%"
            $rk = $v.KeyProtector | Where-Object { $_.KeyProtectorType -eq 'RecoveryPassword' }
            $keys = ''
            foreach ($r in $rk) {
                $keyLine = if ($r.RecoveryPassword) { "ID: $($r.KeyProtectorId) | Key: $($r.RecoveryPassword)" } else { "ID: $($r.KeyProtectorId)" }
                $keys += "<div class='key-block'><code>$(_Esc-Html $keyLine)</code></div>"
            }
            $bitlockerRows += "<tr><th>$(_Esc-Html $v.MountPoint)</th><td>$status$keys</td></tr>"
        }
    } catch {
        $bitlockerRows += "<tr><td colspan='2' class='err'>$($L.BLNotAvail -f (_Esc-Html $_.Exception.Message))</td></tr>"
    }

    $discosHtml = ''
    try {
        $discosHtml += "<table class='mini'><thead><tr><th>$($L.ColModel)</th><th>$($L.ColSerial)</th><th>$($L.ColSize)</th><th>$($L.ColHealth)</th><th>$($L.ColType)</th></tr></thead><tbody>"
        Get-PhysicalDisk -ErrorAction Stop | ForEach-Object {
            $health = _Esc-Html "$($_.HealthStatus)"
            $cls = if ($_.HealthStatus -eq 'Healthy') { 'ok' } elseif ($_.HealthStatus -eq 'Warning') { 'warn' } else { 'err' }
            $diskSerial = if ($_.SerialNumber) { ([string]$_.SerialNumber).Trim() } else { 'N/A' }
            $discosHtml += "<tr><td>$(_Esc-Html $_.FriendlyName)</td><td>$(_Esc-Html $diskSerial)</td><td>$("{0:N0} GB" -f ($_.Size/1GB))</td><td class='$cls'>$health</td><td>$(_Esc-Html $_.MediaType)</td></tr>"
        }
        $discosHtml += '</tbody></table>'
    } catch {
        $discosHtml = "<p class='err'>$($L.ErrDisks -f (_Esc-Html $_.Exception.Message))</p>"
    }

    $volumenesHtml = ''
    try {
        $volumenesHtml += "<table class='mini'><thead><tr><th>$($L.ColDrive)</th><th>$($L.ColLabel)</th><th>$($L.ColFree)</th><th>$($L.ColTotal)</th><th>$($L.ColFs)</th></tr></thead><tbody>"
        Get-Volume -ErrorAction Stop | Where-Object { $_.DriveLetter } | Sort-Object DriveLetter | ForEach-Object {
            $pctFree = if ($_.Size -gt 0) { [int](($_.SizeRemaining/$_.Size)*100) } else { 0 }
            $cls = if ($pctFree -lt 10) { 'err' } elseif ($pctFree -lt 20) { 'warn' } else { 'ok' }
            $volLabel = if ($_.FileSystemLabel) { [string]$_.FileSystemLabel } else { '' }
            $volumenesHtml += "<tr><td><strong>$($_.DriveLetter):</strong></td><td>$(_Esc-Html $volLabel)</td><td class='$cls'>$("{0:N1} GB" -f ($_.SizeRemaining/1GB)) ($pctFree%)</td><td>$("{0:N1} GB" -f ($_.Size/1GB))</td><td>$(_Esc-Html $_.FileSystem)</td></tr>"
        }
        $volumenesHtml += '</tbody></table>'
    } catch {
        $volumenesHtml = "<p class='err'>$($L.ErrVols -f (_Esc-Html $_.Exception.Message))</p>"
    }

    $hotfixHtml = ''
    try {
        $hotfixHtml += "<table class='mini'><thead><tr><th>$($L.ColHotfix)</th><th>$($L.ColInstalled)</th><th>$($L.ColTypeKB)</th></tr></thead><tbody>"
        Get-HotFix -ErrorAction Stop | Sort-Object InstalledOn -Descending | Select-Object -First 10 | ForEach-Object {
            $installedDate = if ($_.InstalledOn) { $_.InstalledOn.ToString('yyyy-MM-dd') } else { '' }
            $hotfixHtml += "<tr><td><code>$(_Esc-Html $_.HotFixID)</code></td><td>$(_Esc-Html $installedDate)</td><td>$(_Esc-Html $_.Description)</td></tr>"
        }
        $hotfixHtml += '</tbody></table>'
    } catch {
        $hotfixHtml = "<p class='err'>$($L.ErrHotfix -f (_Esc-Html $_.Exception.Message))</p>"
    }

    $coverage = Get-EntregaNetworkProtection
    $redHtml = '<p class="muted">NotEvaluated: network query unavailable; check capabilities and access.</p>'
    if ($coverage.Network.State -eq 'Observed') {
        $ips = @($coverage.Network.Items | Where-Object { $_.IPAddress -notlike '169.*' -and $_.IPAddress -notlike '127.*' })
        if ($ips.Count) {
            $redHtml = '<ul>'
            foreach ($ip in $ips) {
                $redHtml += "<li><strong>$(_Esc-Html $ip.InterfaceAlias):</strong> <code>$(_Esc-Html $ip.IPAddress)/$($ip.PrefixLength)</code></li>"
            }
            $redHtml += '</ul>'
        } else { $redHtml = "<p class='muted'>$($L.NoNet)</p>" }
    }
    $defenderRows = @(_Row 'Coverage' 'NotEvaluated: Defender query unavailable; check capabilities and access.')
    if ($coverage.Defender.State -eq 'Observed') {
        $mp = @($coverage.Defender.Items)[0]
        $defenderRows = @(_Row $L.RowAvOn ([string]$mp.AntivirusEnabled))
        $defenderRows += _Row $L.RowAvRT ([string]$mp.RealTimeProtectionEnabled)
        $defenderRows += _Row $L.RowAvSig ([string]$mp.AntivirusSignatureLastUpdated)
    }

    $checklistHtml = '<p>Manual evidence only. Missing items remain NotVerified. Edit through Atlas and regenerate this report.</p>'
    foreach ($row in $checklist.Items) {
        $checked = if ($row.State -eq 'ManualConfirmed') { 'checked' } else { '' }
        $checklistHtml += "<label class='check'><input type='checkbox' disabled $checked><span>$(_Esc-Html $row.Text): <strong>$(_Esc-Html $row.State)</strong> — $(_Esc-Html $row.Evidence) $(_Esc-Html $row.CheckedUtc)</span></label>"
    }
    $checklistHtml += '<pre>' + (_Esc-Html ($trace | ConvertTo-Json)) + '</pre>'

    $equipoTable    = $equipoRows    -join ''
    $bitlockerTable = $bitlockerRows -join ''
    $defenderTable  = $defenderRows  -join ''

    $titleStr = $L.HtmlTitle -f $brandName, $hostName
    $subtitleStr = $L.HtmlSubTitle -f $hostName
    $metaStr = $L.HtmlMeta -f $generated, $userName
    $htmlLang = $L.HtmlLang
    $titleEsc = _Esc-Html $titleStr

    $html = @"
<!DOCTYPE html>
<html lang="$htmlLang">
<head>
<meta charset="utf-8"/>
<title>$titleEsc</title>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<style>
  :root {
    --bg: #0f141b;
    --surface: #171d26;
    --surface-alt: #1e2631;
    --border: #2c3444;
    --accent: $accent;
    --accent-hover: $accentHover;
    --secondary: $secondary;
    --secondary-dark: $secondaryDark;
    --text: #e5e7eb;
    --muted: #9ca3af;
    --ok: #22c55e;
    --warn: #eab308;
    --err: #ef4444;
    --radius: 10px;
  }
  * { box-sizing: border-box; }
  body { margin: 0; background: var(--bg); color: var(--text); font-family: -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif; font-size: 14px; line-height: 1.5; }
  .wrap { max-width: 960px; margin: 0 auto; padding: 24px; }
  header { background: linear-gradient(135deg, var(--secondary) 0%, var(--accent) 100%); color: white; padding: 32px 24px; border-radius: var(--radius); margin-bottom: 24px; box-shadow: 0 6px 24px rgba(0,0,0,0.35); }
  header h1 { margin: 0 0 4px 0; font-size: 28px; letter-spacing: -0.5px; }
  header .subtitle { opacity: .85; font-size: 14px; }
  header .meta { margin-top: 12px; font-size: 12px; opacity: .75; }
  section { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius); padding: 20px 24px; margin-bottom: 16px; }
  section h2 { margin: 0 0 12px 0; font-size: 16px; color: var(--accent-hover); letter-spacing: .5px; text-transform: uppercase; border-bottom: 1px solid var(--border); padding-bottom: 8px; }
  table { border-collapse: collapse; width: 100%; font-size: 13px; }
  table th, table td { text-align: left; padding: 6px 10px; border-bottom: 1px solid var(--border); }
  table th { color: var(--muted); font-weight: 500; white-space: nowrap; width: 30%; }
  table.mini th, table.mini td { padding: 5px 8px; font-size: 12px; }
  table.mini thead th { background: var(--surface-alt); color: var(--accent-hover); font-weight: 600; text-transform: uppercase; font-size: 11px; letter-spacing: .5px; border-bottom: 2px solid var(--border); }
  code { background: var(--surface-alt); padding: 2px 6px; border-radius: 4px; font-size: 12px; color: #cbd5e1; }
  pre { background: var(--surface-alt); padding: 10px; border-radius: 6px; white-space: pre-wrap; font-size: 12px; }
  ul { margin: 4px 0; padding-left: 20px; }
  li { margin: 2px 0; }
  .muted { color: var(--muted); }
  .small { font-size: 11px; }
  .ok { color: var(--ok); font-weight: 500; }
  .warn { color: var(--warn); font-weight: 500; }
  .err { color: var(--err); font-weight: 500; }
  .key-block { margin-top: 4px; background: var(--surface-alt); padding: 8px; border-radius: 4px; border-left: 3px solid var(--warn); }
  .key-block code { background: transparent; color: var(--warn); font-size: 13px; font-weight: 600; letter-spacing: .5px; }
  .check { display: flex; align-items: flex-start; padding: 10px 12px; margin: 4px 0; background: var(--surface-alt); border-radius: 6px; cursor: pointer; transition: background .15s; border: 1px solid transparent; }
  .check:hover { background: #252d3a; border-color: var(--border); }
  .check input[type=checkbox] { flex-shrink: 0; width: 18px; height: 18px; margin-right: 10px; accent-color: var(--accent); cursor: pointer; }
  .check input[type=checkbox]:checked + span { color: var(--ok); text-decoration: line-through; opacity: .7; }
  .check span { flex: 1; }
  .signature-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-top: 16px; }
  .signature-box { padding: 30px 10px 10px; border-top: 2px solid var(--border); text-align: center; color: var(--muted); font-size: 12px; min-height: 80px; }
  .toolbar { position: sticky; top: 10px; z-index: 10; display: flex; gap: 10px; justify-content: flex-end; margin-bottom: 12px; }
  .btn { background: var(--accent); color: white; border: 0; border-radius: 6px; padding: 10px 18px; font-size: 13px; cursor: pointer; font-weight: 500; transition: background .15s; }
  .btn:hover { background: var(--accent-hover); }
  .btn.secondary { background: var(--surface-alt); color: var(--text); border: 1px solid var(--border); }
  footer { margin-top: 32px; padding: 16px; text-align: center; color: var(--muted); font-size: 11px; }
  @media print {
    body { background: white !important; color: black !important; font-size: 11pt; }
    .wrap { max-width: 100%; padding: 0; }
    header { background: white !important; color: black !important; border: 2px solid var(--secondary); box-shadow: none; page-break-after: avoid; }
    header h1, header .subtitle { color: var(--secondary) !important; }
    section { background: white !important; border: 1px solid #999 !important; color: black !important; page-break-inside: avoid; }
    section h2 { color: var(--secondary) !important; border-color: #999; }
    table th, table td { border-bottom: 1px solid #ccc !important; color: black !important; }
    table.mini thead th { background: #eee !important; color: var(--secondary) !important; }
    code, pre { background: #f5f5f5 !important; color: black !important; }
    .check { background: white !important; border: 1px solid #999 !important; break-inside: avoid; }
    .key-block { background: #fff8e6 !important; color: #666 !important; }
    .key-block code { color: #7a5a00 !important; }
    .muted { color: #666 !important; }
    .toolbar, .no-print { display: none !important; }
    .signature-box { border-top: 2px solid black; color: black; }
    a { color: black; text-decoration: none; }
  }
</style>
</head>
<body>
<div class="wrap">
<div class="toolbar no-print">
  <button class="btn" onclick="window.print()">$($L.BtnPrint)</button>
</div>
<header>
  <h1>$(_Esc-Html $brandName)</h1>
  <div class="subtitle">$subtitleStr</div>
  <div class="meta">$metaStr</div>
</header>
<section><h2>$($L.HtmlSecEquipo)</h2><table>$equipoTable</table></section>
<section><h2>$($L.HtmlSecAct)</h2><pre>$activacion</pre></section>
<section>
  <h2>$($L.HtmlSecUsers)</h2>
  <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px">
    <div><h3 style="margin:0 0 6px;font-size:13px;color:var(--muted);text-transform:uppercase">$($L.HtmlULocal)</h3><ul>$usuariosHtml</ul></div>
    <div><h3 style="margin:0 0 6px;font-size:13px;color:var(--muted);text-transform:uppercase">$($L.HtmlUAdmin)</h3><ul>$adminsHtml</ul></div>
  </div>
</section>
<section><h2>$($L.HtmlSecBL)</h2><table>$bitlockerTable</table><p class="small muted">$($L.HtmlBLNote)</p></section>
<section><h2>$($L.HtmlSecDisks)</h2>$discosHtml<h3 style="margin:16px 0 6px;font-size:13px;color:var(--muted);text-transform:uppercase">$($L.HtmlVolumes)</h3>$volumenesHtml</section>
<section><h2>$($L.HtmlSecNet)</h2>$redHtml</section>
<section><h2>$($L.HtmlSecDef)</h2><table>$defenderTable</table></section>
<section><h2>$($L.HtmlSecHF)</h2>$hotfixHtml</section>
<section><h2>$($L.HtmlSecChk)</h2>$checklistHtml</section>
<section>
  <h2>$($L.HtmlSecSig)</h2>
  <div class="signature-grid">
    <div class="signature-box">$($L.HtmlSigTech)<br/><span class="small">$(_Esc-Html $userName)</span></div>
    <div class="signature-box">$($L.HtmlSigCust)<br/><span class="small">_______________________</span></div>
  </div>
  <p class="small muted" style="margin-top:12px">$($L.HtmlDateLine)</p>
</section>
<footer>$($L.HtmlFooter)</footer>
</div>
</body>
</html>
"@

    try {
        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        $out = Join-Path $handoverDir "handover-$handoverId-$stamp.html"
        Set-Content -LiteralPath $out -Value $html -Encoding UTF8 -ErrorAction Stop
        Write-Host ""
        Write-Host $L.HtmlSavedOk -ForegroundColor Green
        Write-Host "   $out" -ForegroundColor White
        Write-Host ""
        Write-Host $L.OpeningBrw -ForegroundColor DarkGray
        try { Start-Process $out } catch {
            try { Start-Process 'explorer.exe' -ArgumentList $out } catch {}
        }
    } catch {
        Write-Host ""
        Write-Host ($L.CouldNotSave -f $_.Exception.Message) -ForegroundColor Red
    }
    Wait-AtlasReturn -Message $L.EnterBack
}

while ($true) {
    Mostrar-Encabezado

    $l1 = $L.MainOpt1 -f $env:USERNAME
    $l2 = $L.MainOpt2
    $l3 = $L.MainOpt3
    $l4 = $L.MainOpt4
    $l5 = $L.MainOpt5
    $l6 = $L.MainOpt6
    $l7 = $L.MainOpt7

    $maxLen = [math]::Max($l1.Length, [math]::Max($l2.Length, [math]::Max($l3.Length, [math]::Max($l4.Length, [math]::Max($l5.Length, [math]::Max($l6.Length, $l7.Length))))))

    Escribir-Centrado $l1.PadRight($maxLen) "White"
    Escribir-Centrado $l2.PadRight($maxLen) "White"
    Escribir-Centrado $l3.PadRight($maxLen) "White"
    Escribir-Centrado $l4.PadRight($maxLen) "White"
    Escribir-Centrado $l5.PadRight($maxLen) "White"
    Escribir-Centrado $l6.PadRight($maxLen) "Green"
    Escribir-Centrado $l7.PadRight($maxLen) "DarkGray"
    Write-Host ""

    $textoPrompt = $L.MainPrompt
    $ancho = $Host.UI.RawUI.WindowSize.Width
    $espacios = " " * ([math]::Max(0, [math]::Floor(($ancho - $textoPrompt.Length - 2) / 2)))
    Write-Host $espacios -NoNewline
    $opcion = Read-Host $textoPrompt

    switch ($opcion) {
        '1' { Mostrar-Encabezado; Modificar-UsuarioActual }
        '2' { Mostrar-Encabezado; Crear-NuevoUsuario }
        '3' { Mostrar-Encabezado; Quitar-UsuarioLocal }
        '4' { Mostrar-Encabezado; Cambiar-PasswordUsuario }
        '5' { Mostrar-Encabezado; Renombrar-Equipo }
        '6' { Mostrar-Encabezado; Generar-ChecklistEntrega }
        '7' { Clear-Host; return }
        default { Escribir-Centrado $L.BadOption "Red"; Start-Sleep -s 1 }
    }
}
}
