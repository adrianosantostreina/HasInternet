program ConnectivitySample;

uses
  System.StartUpCopy,
  FMX.Forms,
  ConnectivitySampleMainForm in 'ConnectivitySampleMainForm.pas' {MainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
