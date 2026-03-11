unit Connectivity;

interface

type
  TConnectivity = class
  public
    /// <summary>
    ///   Retorna True se o dispositivo possui conexão de rede ativa.
    ///   Android: consulta ConnectivityManager via JNI (sem fazer requisição).
    ///   Windows e demais plataformas: retorna True (fallback para debug).
    /// </summary>
    class function HasInternet: Boolean; static;
  end;

implementation

{$IFDEF ANDROID}
uses
  Androidapi.Helpers,
  Androidapi.JNI.Net,
  Androidapi.JNI.GraphicsContentViewText;

class function TConnectivity.HasInternet: Boolean;
var
  ConnManager: JConnectivityManager;
  NetInfo: JNetworkInfo;
begin
  Result := False;
  try
    ConnManager := TJConnectivityManager.Wrap(
      TAndroidHelper.Context.getSystemService(
        TJContext.JavaClass.CONNECTIVITY_SERVICE));
    if Assigned(ConnManager) then
    begin
      NetInfo := ConnManager.getActiveNetworkInfo;
      Result := Assigned(NetInfo) and NetInfo.isConnected;
    end;
  except
    Result := False;
  end;
end;
{$ELSE}
class function TConnectivity.HasInternet: Boolean;
begin
  Result := True;
end;
{$ENDIF}

end.
