//
//  zLog for Windows 令和Edition Setup script
//
//  Copyright (C) 2026 JR8PPG.
//
//  This software is released under the MIT License.
//
[Setup]
WizardStyle=modern
ArchitecturesAllowed=x86compatible or x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

// アプリ名
AppName=zLog

// アプリ名＋バージョン
AppVerName=zLog 令和 Edition Version 3.0.5.0

// アーカイブ名
OutputBaseFilename=zLogSetup

// 初期インストールディレクトリ
DefaultDirName=D:\zlogwin

// 前回インストールフォルダを使う。 yesの場合、インストール先を聞かれない。
UsePreviousAppDir=no

// インストーラファイルのバージョン
VersionInfoVersion=3.0.5.0
// インストーラファイルの説明
VersionInfoDescription=zLog令和Edition セットアップ
// インストーラファイルのCOPYRIGHT
AppCopyright=COPYRIGHT(C) 2026 JR8PPG

// インストール前に情報／READMEの表示
//InfoBeforeFile=files\readme.txt

// インストール後に情報／READMEの表示
InfoAfterFile=files\readme.txt

// プログラムグループの選択ページの"禁止"の要否
DisableProgramGroupPage=yes

// デフォルトフォルダ名を追加するか
AppendDefaultDirName=no

[Types]
Name: "std"; Description: "標準セットアップ"
Name: "full"; Description: "フルセットアップ"
Name: "compact"; Description: "最小セットアップ"
Name: "custom"; Description: "カスタムセットアップ"; Flags: iscustom

[Components]
Name: "Main"; Description: "zLog基本ファイル"; Types: std full compact custom; Flags: fixed;
Name: "Options"; Description: "オプション"; Types: std full
Name: "Options\CfgDatJa"; Description: "ユーザー定義コンテスト（国内）"; Types: std full
Name: "Options\CfgDatDx"; Description: "ユーザー定義コンテスト（ＤＸ）"; Types: full
Name: "Options\Documents"; Description: "各種ドキュメント"; Types: std full
Name: "Options\Hamlog"; Description: "HAMLOGユーティリティー"; Types: full

[Tasks]
Name: desktopicon; Description: "デスクトップにアイコンを作成する"; GroupDescription: "追加のタスク:"; Components: Main

[Icons]
Name: "{userdesktop}\zLog"; Filename: "{app}\zlog.exe"; Components: Main; Tasks: desktopicon

[Files]
// x64 files
Source: files\x64\zlog.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\zlog.JPN; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\zlog_keyedit.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\zlog_telnet.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\libcrypto-3-x64.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\libssl-3-x64.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\x64\legacy-x64.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\hamlog\zlog_hamlogconv.exe; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\hamlog\HamlogLookup.exe; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: Is64BitInstallMode;
Source: files\hamlog\hamlog50.dll; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: Is64BitInstallMode;


// x86 files
Source: files\x86\zlog.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\zlog.JPN; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\zlog_keyedit.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\zlog_telnet.exe; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\libssl-3.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\legacy.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\x86\libcrypto-3.dll; DestDir: {app}; Components: Main; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\hamlog\zlog_hamlogconv.exe; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\hamlog\HamlogLookup.exe; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: not Is64BitInstallMode;
Source: files\hamlog\hamlog50.dll; DestDir: {app}; Components: "Options\Hamlog"; Flags: ignoreversion; Check: not Is64BitInstallMode;

// common files
// Source: files\zlog.ini; DestDir: {app};
Source: files\cty.dat; DestDir: {app}; Components: Main;
Source: files\cty_copyright.txt; DestDir: {app}; Components: Main;
Source: files\clusterlist.txt; DestDir: {app}; Components: Main; Flags: onlyifdoesntexist;
Source: files\ZLOGHELP.TXT; DestDir: {app}; Components: Main; Flags: onlyifdoesntexist;
Source: files\LICENSE.txt; DestDir: {app}; Components: Main; Flags: onlyifdoesntexist;

// CFG&DAT(JA)
Source: files\cfg_dat\*.cfg; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatJa"; BeforeInstall: BeforeCfgInstall; AfterInstall: AfterCfgInstall; Flags: uninsneveruninstall;
Source: files\cfg_dat\*.dat; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatJa"; Flags: uninsneveruninstall;

// CFG&DAT(DX)
Source: files\cfg_dat_dx\arrl160\*.cfg; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; BeforeInstall: BeforeCfgInstall; AfterInstall: AfterCfgInstall; Flags: uninsneveruninstall;
Source: files\cfg_dat_dx\arrl160\*.dat; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; Flags: uninsneveruninstall;
Source: files\cfg_dat_dx\dxcfg12\*.cfg; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; BeforeInstall: BeforeCfgInstall; AfterInstall: AfterCfgInstall; Flags: uninsneveruninstall;
Source: files\cfg_dat_dx\dxcfg12\*.dat; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; Flags: uninsneveruninstall;
Source: files\cfg_dat_dx\eudx\*.cfg; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; BeforeInstall: BeforeCfgInstall; AfterInstall: AfterCfgInstall; Flags: uninsneveruninstall;
Source: files\cfg_dat_dx\eudx\*.dat; DestDir: "{code:MyCfgDatFolder}"; Components: "Options\CfgDatDx"; Flags: uninsneveruninstall;

// Documents
Source: "files\zlog_v3050_release_note.pdf"; DestDir: {app}; Components: "Options\Documents";
Source: "files\zlog_v3050_release_note (RTTY).pdf"; DestDir: {app}; Components: "Options\Documents";
Source: "files\zlog_v3050_release_note (抜粋).pdf"; DestDir: {app}; Components: "Options\Documents";

[#Dirs]
Name: "{app}\cfg_dat"
Name: "{app}\log"
Name: "{app}\backup"
Name: "{app}\voice"
Name: "{app}\spc"
Name: "{app}\plugin"

[#INI]
Filename: "zlog.ini"; Section: "Preferences"; Key: "RootPath"; String: "%ZLOG_ROOT%"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "Preferences"; Key: "CFGDATPath"; String: "cfg_dat"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "Preferences"; Key: "LogsPath"; String: "log"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "Preferences"; Key: "BackUpPath"; String: "backup"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "Preferences"; Key: "SoundPath"; String: "voice"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "SuperCheck"; Key: "Folder"; String: "spc"; Flags: createkeyifdoesntexist;
Filename: "zlog.ini"; Section: "zylo"; Key: "path"; String: "plugin"; Flags: createkeyifdoesntexist;

[Languages]
Name: japanese; MessagesFile: compiler:Languages\Japanese.isl

[Code]
var
  UserPage: TInputQueryWizardPage;
  UserPage2: TInputQueryWizardPage;
  UserPage3: TInputOptionWizardPage;
  BakString: string;
  RootFolder: string;
  CfgDatFolder: string;

function MyCfgDatFolder(Param: String): string;
begin
   Result := CfgDatFolder;
end;

function isfullpath(path: string): Boolean;
begin
   if Copy(path, 2, 2) = ':\' then begin
      Result := True;
   end
   else  begin
      Result := False;
   end;
end;
  
procedure CheckOldDat(folder: string; datfile: string);
var
   S: string;
   D: string;
begin
   S := folder + '\' + datfile;
   D := folder + '\' + datfile + BakString;
   if FileExists(S) then begin
      if FileExists(D) then begin
         DeleteFile(D);
      end;
      RenameFile(S, D);

      MsgBox(S + ' を、' + datfile + BakString + ' へリネームしました.', mbInformation, MB_OK);

      Exit;
   end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
   S1,S2,S3,S4,S5,S6,S7,S8: string;
   ini: string;
begin
   if CurStep = ssPostInstall then begin
      ini := ExpandConstant('{app}') + '\zlog.ini';
      S2 := GetIniString('Preferences', 'CFGDATPath', 'cfg_dat', ini);
      S3 := GetIniString('Preferences', 'LogsPath', 'log', ini);
      S4 := GetIniString('Preferences', 'BackUpPath', 'backup', ini);
      S5 := GetIniString('Preferences', 'SoundPath', 'voice', ini);
      S6 := GetIniString('SuperCheck', 'Folder', 'spc', ini);
      S7 := GetIniString('zylo', 'path', 'plugin', ini);
      S8 := GetIniString('Preferences', 'BsResumePath', 'RESUME', ini);
   
      CreateDir(CfgDatFolder);
      CreateDir(RootFolder + '\' + S3);
      CreateDir(RootFolder + '\' + S4);
      CreateDir(RootFolder + '\' + S5);
      CreateDir(RootFolder + '\' + S6);
      CreateDir(RootFolder + '\' + S7);
      CreateDir(RootFolder + '\' + S8);
      
      if RootFolder = ExpandConstant('{app}') then begin
         SetIniString('Preferences', 'RootPath', '%ZLOG_ROOT%', ini);
      end
      else begin
         SetIniString('Preferences', 'RootPath', RootFolder, ini);
      end;
      
      SetIniString('Preferences', 'CFGDATPath', S2, ini);
      SetIniString('Preferences', 'LogsPath', S3, ini);
      SetIniString('Preferences', 'BackUpPath', S4, ini);
      SetIniString('Preferences', 'SoundPath', S5, ini);
      SetIniString('SuperCheck', 'Folder', S6, ini);
      SetIniString('zylo', 'path', S7, ini);
      SetIniString('Preferences', 'BsResumePath', S8, ini);

      // ステーション情報
      S1 := UpperCase(UserPage.Values[0]);
      S2 := UserPage.Values[1];
      S3 := UserPage.Values[2];
      S4 := UserPage2.Values[0];
      S5 := UserPage2.Values[1];
      SetIniString('Categories', 'MyCall', S1, ini);
      SetIniString('Profiles', 'Province/State', S2, ini);
      SetIniString('Profiles', 'City', S3, ini);
      SetIniString('Profiles', 'CQZone', S4, ini);
      SetIniString('Profiles', 'IARUZone', S5, ini);
      
      // 操作方法
      if UserPage3.Values[0] = True then begin
         SetIniInt('OPERATE_STYLE', 'mode', 0, ini);
      end
      else begin
         SetIniInt('OPERATE_STYLE', 'mode', 1, ini);
      end;
   end;
end;

procedure InitializeWizard;
var
   ini: string;
begin
   { Create the pages }
   UserPage := CreateInputQueryPage(wpSelectDir,
      'ステーション情報', 'コンテストに必要な情報を入力してください。', 'コールサイン,都道府県コード,市郡コードを入力してください。');
   UserPage.Add('コールサイン:', False);
   UserPage.Add('都道府県($V)コード:', False);
   UserPage.Add('市郡($Q)コード:', False);

   UserPage2 := CreateInputQueryPage(UserPage.ID,
      'ステーション情報', 'コンテストに必要な情報を入力してください。', 'CQゾーン,ITUゾーン番号を入力してください。');
   UserPage2.Add('CQ Zone($Z):', False);
   UserPage2.Add('ITU Zone($I):', False);
   
   UserPage3 := CreateInputOptionPage(UserPage2.ID,
      'カスタマイズ', '操作方法', '操作方法を選択してください。（後で変更できます）', True, False);
   UserPage3.Add('オリジナルモード（標準）');
   UserPage3.Add('Ｅｎｔｅｒキーモード');

   BakString := '.' + GetDateTimeString('yyyymmdd', #0, #0);
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var
   ini: string;
   S1, S2: string;
   n: Integer;
begin
   if CurPageID = wpSelectDir then begin
      ini := ExpandConstant('{app}') + '\zlog.ini';

      if FileExists(ini) = False then begin
         FileCopy('files\zlog.ini', ini, False);
      end;

      S1 := GetIniString('Preferences', 'RootPath', '%ZLOG_ROOT%', ini);
      S2 := GetIniString('Preferences', 'CFGDATPath', 'cfg_dat', ini);
   
      if S1 = '%ZLOG_ROOT%' then begin
         RootFolder := ExpandConstant('{app}');
      end
      else begin
         RootFolder := S1;
      end;

      if isfullpath(S2) then begin
         CfgDatFolder := S2;
      end
      else begin 
         CfgDatFolder := RootFolder + '\' + S2;
      end;

      // ステーション情報
      UserPage.Values[0] := GetIniString('Categories', 'MyCall', '', ini);
      UserPage.Values[1] := GetIniString('Profiles', 'Province/State', '', ini);
      UserPage.Values[2] := GetIniString('Profiles', 'City', '', ini);
      UserPage2.Values[0] := GetIniString('Profiles', 'CQZone', '25', ini);
      UserPage2.Values[1] := GetIniString('Profiles', 'IARUZone', '45', ini);
      
      // 操作方法
      n := GetIniInt('OPERATE_STYLE', 'mode', 0, 0, 1, ini);
      UserPage3.Values[n] := True;
   end;

   if CurPageID = wpInfoAfter then begin
      CheckOldDat(CfgDatFolder, 'XPO.DAT');
      CheckOldDat(RootFolder, 'XPO.DAT');
      CheckOldDat(CfgDatFolder, 'ACAG.DAT');
      CheckOldDat(RootFolder, 'ACAG.DAT');
      CheckOldDat(RootFolder, 'ARDX.DAT');
      CheckOldDat(RootFolder, 'ARRL10.DAT');
   end;
   
   Result := True;
end;

procedure CopyCfgItem(from_cfg, to_cfg: TStringList; item: string);
var
   i: Integer;
   S: string;
   line: string;
begin
   line := '';
   for i := 0 to from_cfg.Count - 1 do begin
      S := from_cfg.Strings[i];
      if item = UpperCase(Copy(S, 1, Length(item))) then begin
         line := S;
         Break;
      end;
   end;

   if line = '' then begin
      Exit;
   end;
   
   for i := 0 to to_cfg.Count - 1 do begin
      S := to_cfg.Strings[i];
      if item = UpperCase(Copy(S, 1, Length(item))) then begin
         to_cfg.Strings[i] := line;
         Break;
      end;
   end;   
end;

procedure BeforeCfgInstall();
var
   dstfile: string;
begin
   dstfile := CurrentFileName;
   StringChange(dstfile, '{app}', ExpandConstant('{app}'));

   if FileExists(dstfile) = True then begin
      FileCopy(dstfile, dstfile + BakString, False);
   end;
end;

procedure AfterCfgInstall();
var
   SRC: TStringList;
   DST: TStringList;
   S1, S2: string;
   srcfile, dstfile: string;
begin
   SRC := TStringList.Create();
   DST := TStringList.Create();

   dstfile := CurrentFileName;
   StringChange(dstfile, '{app}', ExpandConstant('{app}'));

   srcfile := dstfile + BakString;
         
   // 新ファイル
   if FileExists(srcfile) = True then begin
      // 元ファイル
      SRC.LoadFromFile(srcfile);
      
      DST.LoadFromFile(dstfile);

      // 中身が同じならスキップ
      S1 := SRC.Text;
      S2 := DST.Text;
      if S1 = S2 then begin
         SRC.Free();
         DST.Free();
         DeleteFile(srcfile);
         Exit;
      end;
      
      // 元ファイル(DST)から新ファイル(SRC)に項目コピー
      CopyCfgItem(SRC, DST, 'PROV');
      CopyCfgItem(SRC, DST, 'CITY');
      CopyCfgItem(SRC, DST, 'F1_A');
      CopyCfgItem(SRC, DST, 'F2_A');
      CopyCfgItem(SRC, DST, 'F3_A');
      CopyCfgItem(SRC, DST, 'F4_A');
      CopyCfgItem(SRC, DST, 'F5_A');
      CopyCfgItem(SRC, DST, 'F6_A');
      CopyCfgItem(SRC, DST, 'F7_A');
      CopyCfgItem(SRC, DST, 'F8_A');
      CopyCfgItem(SRC, DST, 'F1_B');
      CopyCfgItem(SRC, DST, 'F2_B');
      CopyCfgItem(SRC, DST, 'F3_B');
      CopyCfgItem(SRC, DST, 'F4_B');
      CopyCfgItem(SRC, DST, 'F5_B');
      CopyCfgItem(SRC, DST, 'F6_B');
      CopyCfgItem(SRC, DST, 'F7_B');
      CopyCfgItem(SRC, DST, 'F8_B');

      // dstfileに保存
      DST.SaveToFile(dstfile);
   end;
      
   SRC.Free();
   DST.Free();
end;

function CheckCfgFile(): Boolean;
begin
   Result := True;
end;