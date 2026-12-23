#define MyAppName "ToAlign-B"
#define MyAppVersion "1.5.5"
#define MyAppPublisher "ToAlign"
#define MyAppId "{{30674081-EF70-482B-BFA7-BC39BD377CC5}"
#define MySourceDir "..\dist\ToAlign-B"

[Setup]
AppId={#MyAppId}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion} r5
AppPublisher={#MyAppPublisher}
DefaultDirName={localappdata}\Programs\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
DisableWelcomePage=yes
DisableDirPage=yes
DisableReadyPage=yes
DisableStartupPrompt=yes
OutputDir=..\dist\installer
OutputBaseFilename=ToAlign-B-Setup-v1.5.5
SetupIconFile=..\res\icon.ico
UninstallDisplayIcon={app}\ToAlign-B.exe
UninstallDisplayName={#MyAppName}
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Setup
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}
VersionInfoVersion=1.5.5.0
AllowNoIcons=yes
CloseApplications=yes
RestartApplications=no
SetupLogging=yes
InfoBeforeFile=privacy-notice.txt

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: checkedonce

[Files]
Source: "{#MySourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\ToAlign-B.exe"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\ToAlign-B.exe"; Tasks: desktopicon
Name: "{autoprograms}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"

[Run]
Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoLogo -NoProfile -ExecutionPolicy Bypass -File ""{app}\configure-toalign.ps1"""; StatusMsg: "Configuring ToAlign server..."; Flags: runhidden waituntilterminated runasoriginaluser
Filename: "{app}\ToAlign-B.exe"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall skipifsilent runasoriginaluser

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/IM ToAlign-B.exe /F"; Flags: runhidden; RunOnceId: "StopToAlignB"
