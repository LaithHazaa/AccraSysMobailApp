[Setup]
AppId={{A1B2C3D4-E5F6-7890-1234-567890ABCDEF}
AppName=Shoe Store Manager
AppVersion=1.0
AppPublisher=Shoe Store
DefaultDirName={autopf}\ShoeStoreManager
DefaultGroupName=Shoe Store Manager
OutputDir=.\Output
OutputBaseFilename=ShoeStoreSetup
Compression=lzma
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "arabic"; MessagesFile: "compiler:Languages\Arabic.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; NOTE: Update the source path to match your build output directory
Source: "..\build\windows\x64\runner\Release\shoe_store_app.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\windows\x64\runner\Release\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\windows\x64\runner\Release\data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\.env"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Shoe Store Manager"; Filename: "{app}\shoe_store_app.exe"
Name: "{commondesktop}\Shoe Store Manager"; Filename: "{app}\shoe_store_app.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\shoe_store_app.exe"; Description: "{cm:LaunchProgram,Shoe Store Manager}"; Flags: nowait postinstall skipifsilent
