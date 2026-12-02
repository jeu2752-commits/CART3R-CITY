#define MyAppName "CART3R CITY"
#ifndef MyAppVersion
  #define MyAppVersion "0.1.0"
#endif
#ifndef GameSource
  #define GameSource "..\\Build\\Windows"
#endif

[Setup]
AppId={{A7F2D10B-4A4D-4F91-9A2E-CC3C7A21D910}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\\CART3R CITY
DefaultGroupName={#MyAppName}
OutputDir=Output
OutputBaseFilename=CART3R_CITY_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
UninstallDisplayName={#MyAppName}

[Files]
Source: "{#GameSource}\\WindowsNoEditor\\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\\{#MyAppName}"; Filename: "{app}\\CART3R_CITY.exe"
Name: "{autodesktop}\\{#MyAppName}"; Filename: "{app}\\CART3R_CITY.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Créer un raccourci sur le Bureau"; GroupDescription: "Options supplémentaires :"

[Run]
Filename: "{app}\\CART3R_CITY.exe"; Description: "Lancer CART3R CITY"; Flags: postinstall nowait skipifsilent
