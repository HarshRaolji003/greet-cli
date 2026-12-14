#ifndef MyAppVersion
  #define MyAppVersion "dev"
#endif

[Setup]
AppId={{8E7C9F3A-4B2D-4E81-9A6C-1D5F2B3E4A70}
AppName=greet
AppVersion={#MyAppVersion}
AppPublisher=HarshRaolji003
AppPublisherURL=https://github.com/HarshRaolji003/greet-cli
DefaultDirName={localappdata}\Programs\greet
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=dist
OutputBaseFilename=greet-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ChangesEnvironment=yes
SetupIconFile=assets\greet.ico
UninstallDisplayIcon={app}\greet.ico

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "dist\greet.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "assets\greet.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\greet"; Filename: "{sys}\cmd.exe"; Parameters: "/k greet.exe -h"; WorkingDir: "{app}"; IconFilename: "{app}\greet.ico"; Comment: "Open greet CLI"
Name: "{autodesktop}\greet"; Filename: "{sys}\cmd.exe"; Parameters: "/k greet.exe -h"; WorkingDir: "{app}"; IconFilename: "{app}\greet.ico"; Comment: "Open greet CLI"; Tasks: desktopicon

[Code]
const
  EnvironmentKey = 'Environment';

procedure AddToUserPath(const Dir: string);
var
  Paths: string;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, EnvironmentKey, 'Path', Paths) then
    Paths := '';

  if Pos(';' + Uppercase(Dir) + ';', ';' + Uppercase(Paths) + ';') > 0 then
    Exit;

  if (Paths <> '') and (Paths[Length(Paths)] <> ';') then
    Paths := Paths + ';';
  Paths := Paths + Dir;

  RegWriteExpandStringValue(HKEY_CURRENT_USER, EnvironmentKey, 'Path', Paths);
end;

procedure RemoveFromUserPath(const Dir: string);
var
  Paths: string;
  NewPaths: string;
  P: Integer;
  Item: string;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, EnvironmentKey, 'Path', Paths) then
    Exit;

  NewPaths := '';
  while Paths <> '' do
  begin
    P := Pos(';', Paths);
    if P > 0 then
    begin
      Item := Copy(Paths, 1, P - 1);
      Delete(Paths, 1, P);
    end
    else
    begin
      Item := Paths;
      Paths := '';
    end;

    if (Item <> '') and (Uppercase(Item) <> Uppercase(Dir)) then
    begin
      if NewPaths <> '' then
        NewPaths := NewPaths + ';';
      NewPaths := NewPaths + Item;
    end;
  end;

  RegWriteExpandStringValue(HKEY_CURRENT_USER, EnvironmentKey, 'Path', NewPaths);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    AddToUserPath(ExpandConstant('{app}'));
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then
    RemoveFromUserPath(ExpandConstant('{app}'));
end;
