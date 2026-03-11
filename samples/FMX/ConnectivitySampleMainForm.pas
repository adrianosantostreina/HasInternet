unit ConnectivitySampleMainForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation,
  Connectivity;

type
  TMainForm = class(TForm)
    btnCheck: TButton;
    lblResult: TLabel;
    procedure btnCheckClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.fmx}

procedure TMainForm.btnCheckClick(Sender: TObject);
begin
  if TConnectivity.HasInternet then
    lblResult.Text := 'Online'
  else
    lblResult.Text := 'Offline';
end;

end.
