program OpusStudio;

{ Z-Opus interactive studio for Lazarus/FPC.

  The codec units are referenced directly from the repository src folder with
  a relative search path, so the demo tree can be copied anywhere and rebuilt
  without an absolute library path.

  Scripted entry points:
    --selftest     run the selected round trip without showing the window
    --sweep        run every channel/frame-size/bitrate combination
    --shot         show the window, run one round trip, save PNG and exit
    --resizecheck  show, dump layout, resize, dump layout again, save PNG }

{$MODE OBJFPC}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Interfaces, Forms, SysUtils,
  OpusStudio_Frm in 'OpusStudio_Frm.pas' {OpusStudio_Form},
  OpusDemoCommon in '..\OpusDemoCommon.pas';
{$R *.res}

begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Z-Opus CELT Codec Studio';
  Application.CreateForm(TOpusStudio_Form, OpusStudio_Form);

  if DemoHasSwitch('--selftest') then
  begin
    OpusStudio_Form.Headless := True;
    DemoLogReset;
    try
      if OpusStudio_Form.RunSelfTest then
        Halt(0)
      else
        Halt(1);
    except
      on E: Exception do
      begin
        DemoLogLine(True, nil, 'EXCEPTION: ' + E.ClassName + ': ' + E.Message);
        Halt(2);
      end;
    end;
  end
  else if DemoHasSwitch('--sweep') then
  begin
    OpusStudio_Form.Headless := True;
    DemoLogReset;
    try
      if OpusStudio_Form.RunSweep then
        Halt(0)
      else
        Halt(1);
    except
      on E: Exception do
      begin
        DemoLogLine(True, nil, 'EXCEPTION: ' + E.ClassName + ': ' + E.Message);
        Halt(2);
      end;
    end;
  end
  else if DemoHasSwitch('--shot') then
  begin
    OpusStudio_Form.Show;
    Application.ProcessMessages;
    OpusStudio_Form.RunSelfTest;
    Application.ProcessMessages;
    if DemoHasSwitch('--dumpui') then
      DemoDumpUi(OpusStudio_Form, DemoFile('ui', '.log'));
    OpusStudio_Form.SaveExitArtifacts;
    Halt(0);
  end
  else if DemoHasSwitch('--resizecheck') then
  begin
    OpusStudio_Form.Show;
    Application.ProcessMessages;
    if DemoHasSwitch('--dumpui') then
      DemoDumpUi(OpusStudio_Form, DemoFile('ui_normal', '.log'));
    // Exercise the right/bottom anchors without touching control handles.
    OpusStudio_Form.ClientWidth := 1180;
    OpusStudio_Form.ClientHeight := 780;
    Application.ProcessMessages;
    if DemoHasSwitch('--dumpui') then
      DemoDumpUi(OpusStudio_Form, DemoFile('ui_resized', '.log'));
    OpusStudio_Form.SaveExitArtifacts;
    Halt(0);
  end;

  Application.Run;
end.