unit HOSxPCheckupProviderIDLoginFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvExControls, JvNavigationPane, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, StdCtrls, cxButtons, ExtCtrls, WebView;

type
  THOSxPCheckupProviderIDLoginForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    WebView: TWebView;
    procedure cxButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure WebViewWebResourceReceived(Sender: TObject;
      const Request: TWebResourceRequest;
      const Response: TWebResourceResponseView);
    procedure WebViewWebResourceRequested(Sender: TObject;
      const Request: TWebResourceRequest; var Response: TWebResourceResponse);
    procedure WebViewNavigationStarting(Sender: TObject; const Uri: string;
      UserInitiated, Redirected: Boolean; const RequestHeaders: THeaders;
      NavigationId: UInt64; var Cancel: Boolean);
  private

    procedure DoRefreshData;
    { Private declarations }
  public
    { Public declarations }
    class function DoShowForm: string;
  end;

var
  HOSxPCheckupProviderIDLoginForm: THOSxPCheckupProviderIDLoginForm;
  jwt: string;
  redirectSuccess: Boolean;

implementation

uses hosxpdmu, bmsapplicationutil, siauto, syncommons;

{$R *.dfm}

procedure THOSxPCheckupProviderIDLoginForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupProviderIDLoginForm.DoRefreshData;
begin

  WebView.Uri :=
    'https://moph.id.th/oauth/redirect?response_type=code&client_id=9adaeaec-f199-44b2-8219-53346114fc7a&redirect_uri=http://127.0.0.1:28888&scope=ProviderID&state=17354B949C88409D93F94FE15F450ED7';

  WebView.Active := True;
  redirectSuccess := false;
end;

class function THOSxPCheckupProviderIDLoginForm.DoShowForm: string;
var
  FHOSxPCheckupProviderIDLoginForm: THOSxPCheckupProviderIDLoginForm;
begin
  FHOSxPCheckupProviderIDLoginForm := THOSxPCheckupProviderIDLoginForm.Create
    (Application);
  try
    FHOSxPCheckupProviderIDLoginForm.ShowModal;
  finally
    Result := jwt;
    FHOSxPCheckupProviderIDLoginForm.Free;
  end;
end;

procedure THOSxPCheckupProviderIDLoginForm.FormShow(Sender: TObject);
begin
  DoRefreshData;
end;

procedure THOSxPCheckupProviderIDLoginForm.WebViewNavigationStarting
  (Sender: TObject; const Uri: string; UserInitiated, Redirected: Boolean;
  const RequestHeaders: THeaders; NavigationId: UInt64; var Cancel: Boolean);

var
  redirectToken, r: string;
  jsonbody, v: variant;
  function getJWT(str: string): string;
  var
    ts: TStringList;
    i: integer;
    token: string;
  begin

    ts := TStringList.Create;
    try

      ts.Delimiter := '&';
      ts.StrictDelimiter := True;
      ts.DelimitedText := trim(str);
      SiMain.LogDebug('redirect:' + str);
      for i := 0 to ts.Count - 1 do
      begin

        if ts[i] = 'scope=ProviderID' then
          break;

        token := token + ts[i];
      end;
    finally
      ts.Free;
    end;

    Result := StringReplace(token, 'http://127.0.0.1:28888/?code=', '',
      [rfReplaceAll, rfIgnoreCase]);
  end;

begin
  SiMain.LogMessage('WebViewNavigationStarting : ' + Uri);

  if not redirectSuccess then
    if pos('http://127.0.0.1:28888/?code=', Uri) > 0 then
    begin
      redirectSuccess := True;
      redirectToken := getJWT(Uri);
      SiMain.LogDebug('redirectToken:' + redirectToken);

      jsonbody := _obj([]);
      jsonbody.grant_type := 'authorization_code';
      jsonbody.code := redirectToken;
      jsonbody.redirect_uri := 'http://127.0.0.1:28888';
      jsonbody.client_id := '9adaeaec-f199-44b2-8219-53346114fc7a';
      jsonbody.client_secret := 'KFjr0kc2fdw7p3MTIvHAjmfHqwm0tXmEouvnTGL5';

      SiMain.LogMessage('moph.id>>json request:' + VarToStr(jsonbody));

      r := PostCurlWithContentType('moph.id.th','443','/api/v1/token',
        jsonbody,'', 'application/json', True);

      SiMain.LogMessage('moph.id>>response:' + r);

      if IsValidJSON(r) then
      begin
        v := _json(r);
        if vartostrdef(v.status, '') = 'success' then
        begin
           jwt := v.data.access_token;
           SiMain.LogDebug('access_token:' + jwt);
            jsonbody := _obj([]);
            jsonbody.client_id := '4f85415d-b356-4eb4-aacd-5695a6b9d2bc';
            jsonbody.secret_key := 'jDWetPKKH4aPmCRFhb91GKTyBUDuRwES';
            jsonbody.token_by := 'Health ID';
            jsonbody.token := jwt;

            SiMain.LogMessage('provider>>json request:' + VarToStr(jsonbody));
            r := PostCurlWithContentType('provider.id.th','443','/api/v1/services/token',
            jsonbody,'', 'application/json', True);
            SiMain.LogMessage('provider>>response:' + r);
              if IsValidJSON(r) then
             begin
                  v := _json(r);
                   if vartostrdef(v.status, '') = '200' then
                   begin
                    jwt := v.data.access_token;

                    SetUserVariable('CHECKUP-PROVIDER-JWT-EXPIRE-DATETIME',v.data.expiration_date);
                    SetUserVariableText('CHECKUP-PROVIDER-JWT',jwt);

                    Close
                   end  else
                   begin
                      jwt:='';
                      ShowMessage(vartostrdef(v.message_th,'-'));
                      Close;
                   end;
             end;


        end else ShowMessage(r);

      end;

//      SiMain.LogDebug('access_token:' + jwt);
//      Close;
    end;
end;

procedure THOSxPCheckupProviderIDLoginForm.WebViewWebResourceReceived
  (Sender: TObject; const Request: TWebResourceRequest;
  const Response: TWebResourceResponseView);
var
  token: string;
begin
  // SiMain.LogMessage('WebViewWebResourceReceived : '+request.Uri);

end;

procedure THOSxPCheckupProviderIDLoginForm.WebViewWebResourceRequested
  (Sender: TObject; const Request: TWebResourceRequest;
  var Response: TWebResourceResponse);
begin
  // SiMain.LogDebug('WebViewWebResourceRequested : '+request.Uri);
  //
  // if pos('products.htm',request.Uri)>0 then
  // begin
  //
  // end;
end;
 initialization
THOSxPCheckupProviderIDLoginForm.classname;
end.
