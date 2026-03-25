unit HOSxPCheckupDigitalCertEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Menus, StdCtrls, cxButtons, ExtCtrls, JvExControls,
  JvNavigationPane, cxGroupBox, cxCheckBox, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxSplitter, dxPDFCore, dxPDFBase, dxPDFText, dxPDFRecognizedObject,
  dxPDFDocument, dxBarBuiltInMenu, dxCustomPreview, dxPDFDocumentViewer,
  dxPDFViewer, DB, DBClient, Printers, OverbyteIcsLogger, OverbyteIcsWndControl,
  OverbyteIcsHttpProt, OverbyteIcsSslHttpRest,dateutils,
   IdCoder, IdCoder3to4,IdCoderMIME,DCPsha256,DCPripemd160, IdBaseComponent,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPSdxPDFViewerLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, cxClasses,IdHashSHA,IdHMACSHA1,IdSSLOpenSSL,
  cxMemo;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}

type
  THOSxPCheckupDigitalCertEntryForm = class(TForm)
    PatientInformationDetailGroupBox: TcxGroupBox;
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton4: TcxButton;
    cxButton3: TcxButton;
    Panel2: TPanel;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxSplitter1: TcxSplitter;
    cxDBCheckBox1: TcxCheckBox;
    QRGenCheckbox: TcxCheckBox;
    UATTestCheckbox: TcxCheckBox;
    dxPDFViewer1: TdxPDFViewer;
    DoctorCDS: TClientDataSet;
    DoctorDS: TDataSource;
    cxComboBox1: TcxComboBox;
    PrintCheckBox: TcxCheckBox;
    cxButton5: TcxButton;
    LoginHttpClient: TSslHttpRest;
    IcsLogger1: TIcsLogger;
    CertificateHttpClient: TSslHttpRest;
    cxSplitter2: TcxSplitter;
    DoctorTokenCDS: TClientDataSet;
    DoctorSignCDS: TClientDataSet;
    PatientCDS: TClientDataSet;
    cxLabel1: TcxLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    cxButton2: TcxButton;
    cxLabel2: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxLabel3: TcxLabel;
    cxTextEdit2: TcxTextEdit;
    DoctorCertCDS: TClientDataSet;
    DoctorCertDS: TDataSource;
    DoctorCertDocCDS: TClientDataSet;
    DoctorCertDocDS: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxPDFViewerReportLink;
    procedure cxButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxComboBox1PropertiesEditValueChanged(Sender: TObject);
    procedure PrintCheckBoxClick(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure LoginHttpClientRestRequestDone(Sender: TObject;
      RqType: THttpRequest; ErrCode: Word);
    procedure CertificateHttpClientHttpRestProg(Sender: TObject;
      LogOption: TLogOption; const Msg: string);
    procedure CertificateHttpClientRestRequestDone(Sender: TObject;
      RqType: THttpRequest; ErrCode: Word);
    procedure DoctorCertCDSBeforePost(DataSet: TDataSet);
    procedure cxButton4Click(Sender: TObject);
    procedure DoctorCertDocCDSBeforePost(DataSet: TDataSet);
    procedure LoginHttpClientHttpRestProg(Sender: TObject;
      LogOption: TLogOption; const Msg: string);
  private
    FVN: String;
    FPatientInformationFrame: TFrame;
    FHN: String;
    FProgramListID: integer;
    document_id : string;
    procedure SetVN(const Value: String);
    procedure SetHN(const Value: String);
    procedure addLog(str: string);
    procedure GetCertificate(token: String);
    procedure SetProgramListID(const Value: integer);
    procedure DoRefreshData;
    procedure DoSaveData;
    { Private declarations }
  public
    { Public declarations }
    class procedure DoShowForm(AVN, AHN: String;AProgramListID:integer);
    property VN: String read FVN write SetVN;
    property HN: String read FHN write SetHN;
    property ProgramListID : integer read FProgramListID write SetProgramListID;

  end;

var
  HOSxPCheckupDigitalCertEntryForm: THOSxPCheckupDigitalCertEntryForm;
  HashCID : String;

const
  URL_LOGIN_PRD = 'https://healthic.inet.co.th/auth-ecredential/api/v1/login/service';
  URL_E_CRE_PRD = 'https://healthic.inet.co.th/ecredential/api/v4/vaccine-certificate/verifiable-credential/multi-sign-ssl/pdf/cad';

implementation

uses hosxpdmu,JOSE.Core.Builder, JOSE.Core.JWK,bmsapplicationutil, JOSE.Core.JWT,BMSApplicationConstUnit,syncommons, siauto,bmsencryptionutil, thaidate,rtti;
{$R *.dfm}
 function ValidateAndGetJWTPayload(aKey,
  aCompactToken: String): String;
   var
  LToken: TJWT;
begin
   simain.logmessage('THOSxPJWTLibrary.ValidateAndGetJWTPayload aKey:'+aKey);
   simain.logmessage('THOSxPJWTLibrary.ValidateAndGetJWTPayload aToken:'+aCompactToken);
  // writeln('ValidateAndGetJWTPayload');
  result := '';
  try
    try
        LToken := TJOSE.Verify(aKey, aCompactToken, TJWTClaims);
    except on E: Exception do
        simain.LogError('ValidateAndGetJWTPayload:'+E.Message);
    end;


    if Assigned(LToken) then
    begin
      try
        if LToken.Verified then
        begin
          // writeln('LToken Verified !');
               result := LToken.Claims.JSON.ToJSON;



        end;
      finally
        LToken.Free;
      end;
    end
    else
    begin
      simain.LogError('LToken not assigned');
      // writeln('LToken not assigned ');
    end;
  except
    on E: Exception do
    begin
      simain.LogError('ValidateAndGetJWTPayload:'+E.Message);
      // writeln('Error : ' + E.Message);
    end;
  end;
end;
procedure base64toPDF(s,filename:string);
var
    MStream:TMemoryStream;
    Decoder:TIdDecoderMIME;
    Base64: string;
begin
    Decoder := TIdDecoderMIME.Create(nil);
    MStream := TMemoryStream.Create;
    Base64 := s;
    Decoder.DecodeStream(Base64,MStream);
    MStream.SaveToFile(filename);
    FreeAndNil(Decoder);
    FreeAndNil(MStream);
end;
function getSha256(HashString: String): String;
var
  aHash: TIdHashSHA256;
begin
  LoadOpenSSLLibrary;
  try
    if not(TIdHashSHA256.IsAvailable) then
      raise Exception.Create('HashSHA256 Isn''t available!');

    aHash := TIdHashSHA256.Create;
    try
      Result := LowerCase(aHash.HashStringAsHex(HashString));
    finally
      aHash.Free;
    end;
  finally
    UnLoadOpenSSLLibrary;
  end;
end;
function ConvertFileToBase64(const AInFileName:string):String;
var
  SourceStr: TFileStream;
  Encoder: TIdEncoderMIME;
begin

    SourceStr := TFileStream.Create(AInFileName, fmOpenRead);
    try
      Encoder := TIdEncoderMIME.Create(nil);
      try
        Result := Encoder.Encode(SourceStr);
      finally
        Encoder.Free;
      end;
    finally
      SourceStr.Free;
    end;

end;
procedure THOSxPCheckupDigitalCertEntryForm.addLog(str: string);
begin
  SiMain.LogMessage(str);
end;

procedure THOSxPCheckupDigitalCertEntryForm.CertificateHttpClientHttpRestProg(
  Sender: TObject; LogOption: TLogOption; const Msg: string);
begin
 addLog(Msg);
end;

procedure THOSxPCheckupDigitalCertEntryForm.CertificateHttpClientRestRequestDone(
  Sender: TObject; RqType: THttpRequest; ErrCode: Word);
var
  json: string;
  v, ReponseArray, ItemsArray: variant;
  i: integer;
  errStr: String;
begin
 Screen.Cursor := crDefault;


  if ErrCode <> 0 then
  begin

    errStr := 'Request failed, error #' + IntToStr(ErrCode) + '. Status = ' +
      IntToStr(CertificateHttpClient.StatusCode) + ' - ' +
      CertificateHttpClient.ReasonPhrase;

    addLog(errStr);

    MessageDlg('พบข้อผิดพลาด API [credential] '#10#13 + errStr, mtError, [mbOK], 0);

    Abort;

  end;

  addLog('Request done, StatusCode #' + IntToStr(CertificateHttpClient.StatusCode));
  json := String(CertificateHttpClient.ResponseRaw);
  addLog('reponse' + json);

  if IsValidJSON(json) then
  begin
    v := _json(json);


    if vartostr(v.status_result.status_message_en) = 'success'  then
//     if vartostr(v.status_message_en) = 'success'  then
    begin

      addLog('reponse document_id: ' + v.result.document_id);
      addLog('reponse pdf_data: ' + v.result.pdf_data);
      document_id :=  v.result.document_id;
      base64toPDF(v.result.pdf_data,GetTempDir+'/checkup_certificate_inet.pdf');
      Application.ProcessMessages;

      // display pdf from api
      if FileExists(GetTempDir+'/checkup_certificate_inet.pdf') then
      dxPDFViewer1.LoadFromFile(GetTempDir+'/checkup_certificate_inet.pdf');

      // can save
      DoRefreshData;
      cxButton4.Enabled := true;

    end
    else
    begin
      MessageDlg('พบข้อผิดพลาด API [credential] '#10#13 + v.status_result.status_message_th, mtError, [mbOK], 0);
      Abort;
    end;

  end;
end;

procedure THOSxPCheckupDigitalCertEntryForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupDigitalCertEntryForm.cxButton2Click(Sender: TObject);
var
  doctorCode: String;
begin
  doctorCode := ExecuteRTTIFunction('DoctorSearchFormUnit.TDoctorSearchForm',
    'DoShowForm', []).AsString;
  if (doctorCode = '') then
    Exit;
  cxLookupComboBox1.EditValue := doctorCode;
end;

procedure THOSxPCheckupDigitalCertEntryForm.cxButton4Click(Sender: TObject);
begin
 DoSaveData;
 if PrintCheckBox.Checked then
 begin
  dxComponentPrinter1Link1.Preview(True);
 end;

 Close;
end;

procedure THOSxPCheckupDigitalCertEntryForm.cxButton5Click(Sender: TObject);
var
  s,jwt_token,jwt_expire: string;
  v, jsonbody: variant;
  Async: Boolean;
  StatCode: integer;
begin
    {jwt_token:='';
     jwt_expire:= GetUserVariable('CHECKUP-PROVIDER-JWT-EXPIRE-DATETIME');
     SiMain.LogDebug('CHECKUP-PROVIDER-JWT-EXPIRE-DATETIME>>jwt_expire:'+jwt_expire);

      if jwt_expire<>'' then
      begin

       if (jwt_expire) < (FormatDateTime('yyyy-mm-dd hh:nn:ss',GetServerDateTime)) then
       begin
         SiMain.LogDebug('jwt is expired') ;
         jwt_token:='';
       end else
       begin
        SiMain.LogDebug('jwt is not expire');
        jwt_token := GetUserVariableText('CHECKUP-PROVIDER-JWT');
       end;


      end;


      if jwt_token='' then
      begin

        jwt_token:= ExecuteRTTIFunction ('HOSxPCheckupProviderIDLoginFormUnit.THOSxPCheckupProviderIDLoginForm','DoShowForm',[]).AsString;
        SiMain.LogDebug('jwt_token:'+jwt_token);
        if jwt_token='' then
        begin
          ShowMessage('invalid token!');
          exit;
        end;
      end;     }

         DoctorSignCDS.Data:= HOSxP_GetDataSet('select * from doctor_signature '
      +'where doctor_code = '''+vartostr(cxLookupComboBox1.EditValue)+'''');
      if DoctorSignCDS.RecordCount=0 then
      begin
        ShowMessage('ไม่พบข้อมูล ลายเซ็น  ของแพทย์!');
        exit;
      end;

     if FProviderIDAccessToken = '' then
    begin
      if not DoCheckAndShowProviderIDLogin then
      begin

      showmessage('Invalid Provider ID');
      exit;

      end
    end;


      if  FProviderIDAccessToken <> '' then
      GetCertificate(FProviderIDAccessToken);

//  if (cxTextEdit1.Text='') or  (cxTextEdit2.Text='') then
//  begin
//     ShowMessage('กรุณากรอกข้อมูล Diagnosis และ Symptom ให้ครบ! ');
//     exit;
//  end;

{  document_id:='';
  DoctorTokenCDS.Data := HOSxP_GetDataSet(' SELECT  * FROM  doctor_token_account  '
  + ' WHERE token_account_type_id = 1  '
  + ' and doctor_code = '''+vartostr(cxLookupComboBox1.EditValue)+'''');


  if DoctorTokenCDS.RecordCount=0 then
  begin
    ShowMessage('ไม่พบข้อมูล token  ของแพทย์!');
    exit;
  end;

   DoctorSignCDS.Data:= HOSxP_GetDataSet('select * from doctor_signature '
    +'where doctor_code = '''+vartostr(cxLookupComboBox1.EditValue)+'''');

  if DoctorSignCDS.RecordCount=0 then
  begin
    ShowMessage('ไม่พบข้อมูล ลายเซ็น  ของแพทย์!');
    exit;
  end;



  jsonbody := _obj([]);
  jsonbody.service_id := DoctorTokenCDS.FieldByName('key1').AsString;
  jsonbody.service_secret := DoctorTokenCDS.FieldByName('key2').AsString;

  Screen.Cursor := crHourGlass;

  LoginHttpClient.RestParams.Clear;
  LoginHttpClient.ExtraHeaders.Clear;
  LoginHttpClient.ContentTypePost := 'application/json';


    StatCode := LoginHttpClient.RestRequest(httpPOST,
      URL_LOGIN_PRD, Async, jsonbody);

  if Async then
    addLog('Async request started')
  else
  begin
    addLog('Sync request completed, Status ' + IntToStr(StatCode));
    // for sync we can process the result here instead of HttpRest1RestRequestDone
  end;
        }
end;

procedure THOSxPCheckupDigitalCertEntryForm.PrintCheckBoxClick(Sender: TObject);
begin
  if PrintCheckBox.Checked then
    SetUserVariable('THOSxPCheckupDigitalCertEntryForm.PrintCheckBox', 'Y')
  else
    SetUserVariable('THOSxPCheckupDigitalCertEntryForm.PrintCheckBox', 'N')

end;

procedure THOSxPCheckupDigitalCertEntryForm.
  cxComboBox1PropertiesEditValueChanged(Sender: TObject);
begin
  SetUserVariable('THOSxPCheckupDigitalCertEntryForm.cxComboBox1',
    cxComboBox1.Text);
end;

procedure THOSxPCheckupDigitalCertEntryForm.DoctorCertCDSBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ckup_cert_id').AsInteger :=
   GetSerialNumberChkExist('ckup_cert_id','ckup_cert','ckup_cert_id');

  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('hn').AsString := FHN;

  DataSet.FieldByName('ckup_ovst_id').AsInteger := FProgramListID;

  DataSet.FieldByName('ckup_issue_date').AsDateTime := GetServerDate;
  DataSet.FieldByName('ckup_issue_date_time').AsDateTime := GetServerDateTime;

  DataSet.FieldByName('doctor_code').AsString := VarToStr(cxLookupComboBox1.EditValue);
  DataSet.FieldByName('ckup_staff_entry').AsString := flgn;

  DataSet.FieldByName('ckup_diagnosis').AsString := cxTextEdit1.Text;
  DataSet.FieldByName('ckup_symptom').AsString := cxTextEdit2.Text;

 if UATTestCheckbox.Checked then
 DataSet.FieldByName('ckup_cert_system_test').AsString := 'Y'
 else   DataSet.FieldByName('ckup_cert_system_test').AsString := 'N';


end;

procedure THOSxPCheckupDigitalCertEntryForm.DoctorCertDocCDSBeforePost(
  DataSet: TDataSet);
begin
   DataSet.FieldByName('ckup_cert_doc_id').AsInteger :=
   GetSerialNumberChkExist('ckup_cert_doc_id','ckup_cert_doc','ckup_cert_doc_id');

   DataSet.FieldByName('ckup_cert_id').AsInteger := DoctorCertCDS.FieldByName('ckup_cert_id').AsInteger;

   DataSet.FieldByName('ckup_cert_doc_number').AsString := document_id;
   TBlobField(DataSet.FieldByName('ckup_cert_doc_data')).LoadFromFile(GetTempDir+'/checkup_certificate_inet.pdf');

end;

procedure THOSxPCheckupDigitalCertEntryForm.DoRefreshData;
begin
   DoctorCertCDS.Data := HOSxP_GetDataSet('select * from ckup_cert limit 0');
   DoctorCertCDS.Append;


   DoctorCertDocCDS.Data := HOSxP_GetDataSet('select * from ckup_cert_doc limit 0');
   DoctorCertDocCDS.Append;
end;

procedure THOSxPCheckupDigitalCertEntryForm.DoSaveData;
begin

   if DoctorCertCDS.State in [dsInsert] then
      DoctorCertCDS.Post;

   if DoctorCertCDS.ChangeCount>0 then
   begin
       HOSxP_UpdateDelta_log(DoctorCertCDS,'select * from ckup_cert where ckup_cert_id='
       +DoctorCertCDS.FieldByName('ckup_cert_id').AsString,'','','');
       DoctorCertCDS.MergeChangeLog;
   end;


   if DoctorCertDocCDS.State in [dsInsert] then
      DoctorCertDocCDS.Post;

   if DoctorCertDocCDS.ChangeCount>0 then
   begin
       HOSxP_UpdateDelta_log(DoctorCertDocCDS,'select * from ckup_cert_doc where ckup_cert_doc_id='
       +DoctorCertDocCDS.FieldByName('ckup_cert_doc_id').AsString,'','','');
       DoctorCertDocCDS.MergeChangeLog;

      ExecuteSQL('update ckup_ovst  set digital_cert=''Y'' where ckup_ovst_id='+IntToStr(FProgramListID));

   end;

end;

class procedure THOSxPCheckupDigitalCertEntryForm.DoShowForm(AVN, AHN: String;AProgramListID:integer);
var
  FHOSxPCheckupDigitalCertEntryForm: THOSxPCheckupDigitalCertEntryForm;
begin
  FHOSxPCheckupDigitalCertEntryForm := THOSxPCheckupDigitalCertEntryForm.Create
    (application);
  try

    FHOSxPCheckupDigitalCertEntryForm.ProgramListID := AProgramListID;
    FHOSxPCheckupDigitalCertEntryForm.HN := AHN;
    FHOSxPCheckupDigitalCertEntryForm.VN := AVN;
    FHOSxPCheckupDigitalCertEntryForm.ShowModal;

  finally
    FHOSxPCheckupDigitalCertEntryForm.Free;
  end;
end;

procedure THOSxPCheckupDigitalCertEntryForm.FormCreate(Sender: TObject);
begin
  DoctorCDS.Data := HOSxP_GetDataSet('select * from doctor where active=''Y''');
  cxComboBox1.properties.items.assign(printer.Printers);
  cxComboBox1.Text := GetUserVariable
    ('THOSxPCheckupDigitalCertEntryForm.cxComboBox1');

  if GetUserVariable('THOSxPCheckupDigitalCertEntryForm.PrintCheckBox') = 'Y' then
    PrintCheckBox.Checked := true;

//  UATTestCheckbox.Checked := true;

   cxDBCheckBox1.Checked := true;

end;

procedure THOSxPCheckupDigitalCertEntryForm.GetCertificate(token: String);
var
  pdfBase64,jpgBase64,address1,address2,Age: string;
  jsonsubbody, jsonsubbody2, jsonsubbody3, jsonsubbody4, jsonsubbody5,
  jsonbody: variant;
  Async: Boolean;
  StatCode, i, j: integer;
  ar: TValueArray;
  Path, ReportName, FilePDFName,FileJPGName,SignatureRectangle: string;
  cds:TClientDataSet;
    ts:TStringList;
begin

  FilePDFName :=  GetTempDir+ '\checkup_digital_cert_form.pdf';
  FileJPGName :=  GetTempDir+ '\checkup_digital_cert_form.jpg';

  ReportName := GetHOSVariable('checkup_digital_cert_form');
  if ReportName='' then
  begin
     ShowMessage('ไม่ได้ตั้งค่า Report  Certificate!');
     exit;
  end;


  if GetSQLIntegerData('select count(*) as cc from reporttemplate where name = '''+ReportName+'''') = 0 then
   begin
     ShowMessage('ไม่พบรายงาน '+ReportName+' ในระบบ!');
     exit;
  end;




  setlength(ar, 1);
  ar[0] := FVN;

  try
    safeloadpackage('ReportBuilderPackage.bpl');
    ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm',
      'PrintReportWithParamNoUIPDF', [ReportName, TValue.From(ar),
      FilePDFName]);

  Except
    on e: Exception do
      SiMain.LogError('PrintReportWithParamNoUIPDF>Error Report Generate Image:'
        + e.Message);
  end;


  try


    dxPDFViewer1.LoadFromFile(FilePDFName);

    pdfBase64:=  ConvertFileToBase64(FilePDFName);

    TBlobField(DoctorSignCDS.FieldByName('signature_jpeg_blob')).SaveToFile(FileJPGName);
    Application.ProcessMessages;
    jpgBase64:=  ConvertFileToBase64(FileJPGName);


    jsonbody := _obj([]);
    jsonbody.cid_sha256 := HashCID;

    jsonbody.hospital_code:= fhospitalcode;

    jsonbody.his_code:= '013';

    jsonbody.is_test := UATTestCheckbox.Checked;
    jsonbody.close_qrcode := not  QRGenCheckbox.Checked;
    jsonbody.provider_access_token := token;

    // json_description
    jsonsubbody := _obj([]);


    address1 := GetSQLStringData('select sys_value from sys_var where sys_name=''HOSPITAL_ADDRESS1''');
    address2 := GetSQLStringData('select sys_value from sys_var where sys_name=''HOSPITAL_ADDRESS2''');


    // creator
    jsonsubbody2 := _obj([]);
    jsonsubbody2.addressLocality := address1+' '+address2;
    jsonsubbody2.affiliation := fhospitalname;
    jsonsubbody2.identifier := GetSQLStringData('select licenseno from doctor '
    +' where code ='''+VarToStr(cxLookupComboBox1.EditValue)+'''');

    jsonsubbody2.name := GetSQLStringData('select name from doctor '
    +' where code ='''+VarToStr(cxLookupComboBox1.EditValue)+'''');

    jsonsubbody.documentType := 'MEDICAL-CERT';
    jsonsubbody.creator := jsonsubbody2;
    // end creator


    Age := inttostr(YearsBetween(GetServerDate,PatientCDS.FieldByName('birthday').AsDateTime));

    // patient

    jsonsubbody2 := _obj([]);
    jsonsubbody2.globalLocationNumber := PatientCDS.FieldByName('cid').AsString;
    jsonsubbody2.name :=  PatientCDS.FieldByName('ptname').AsString;
    jsonsubbody2.nationality := PatientCDS.FieldByName('nationality').AsString;
    jsonsubbody2.suggestedMaxAge := Age;

    jsonsubbody.patient := jsonsubbody2;

    // end patient
    {
    // medicalCondition
    jsonsubbody2 := _Arr([]);

      jsonsubbody3 := _obj([]);

      jsonsubbody3.diagnosis := cxTextEdit1.Text; //diagnosis

      jsonsubbody4 := _Arr([]);


      jsonsubbody4.Add(cxTextEdit2.Text); // symptom

      jsonsubbody3.signOrSymptom := jsonsubbody4;
      jsonsubbody2.Add(jsonsubbody3);


    jsonsubbody.medicalCondition := jsonsubbody2;
      // end medicalCondition
      }

    jsonbody.json_description := jsonsubbody;

    // end  json_description

  // pdf_sign
    jsonsubbody := _obj([]);
    jsonsubbody.pdfData := pdfBase64;
    jsonsubbody.reason := 'ใบรับรองแพทย์ (ตรวจสุขภาพ)';
    jsonsubbody.location := 'TH';
    jsonsubbody.certifyLevel := 'NON-CERTIFY';
    jsonsubbody.hashAlgorithm := 'sha-256';
    jsonsubbody.overwriteOriginal := true;


    jsonbody.pdf_sign := jsonsubbody;
    // end pdf_sign

    cds:=TClientDataSet.Create(nil);
    try
      cds.Data := HOSxP_GetDataSet('select *  '
      +' from  reporttemplate_doctor_sig_pos '
      +' where name='''+ReportName+'''');

      if cds.RecordCount>0 then
      SignatureRectangle:= cds.FieldByName('ratio_left').AsString+','+cds.FieldByName('ratio_bottom').AsString+','+
      cds.FieldByName('ratio_width').AsString+','+cds.FieldByName('ratio_height').AsString
      else
      SignatureRectangle := '0.561,0.292,0.287,0.045';

    finally
    cds.Free;
    end;



    // signature
    jsonsubbody := _arr([]);
    jsonsubbody2 := _obj([]);
//    jsonsubbody2.service_id :=DoctorTokenCDS.FieldByName('key1').AsString;
//    jsonsubbody2.service_secret :=  DoctorTokenCDS.FieldByName('key2').AsString;
    jsonsubbody2.visibleSignature := 'graphic';
    jsonsubbody2.visibleSignatureImagePath :=  jpgBase64;
    jsonsubbody2.visibleSignatureRectangle := SignatureRectangle;
    jsonsubbody2.visibleSignaturePage := 1;

    jsonsubbody.add(jsonsubbody2);


    jsonbody.signature := jsonsubbody;
    // end signature


    SiMain.LogMessage('digital cert:request:'+vartostr(jsonbody));
    Screen.Cursor := crHourGlass;

    CertificateHttpClient.RestParams.Clear;
    CertificateHttpClient.ExtraHeaders.Clear;
//    CertificateHttpClient.ExtraHeaders.Add
//      ('Authorization: Bearer '+token);
    CertificateHttpClient.ContentTypePost := 'application/json';


      StatCode := CertificateHttpClient.RestRequest(httpPOST,URL_E_CRE_PRD, Async,jsonbody);

    if Async then
      addLog('Async request started')
    else
    begin
      addLog('Sync request completed, Status ' + IntToStr(StatCode));
      // for sync we can process the result here instead of HttpRest1RestRequestDone
    end;


  except on E: Exception do
   SiMain.LogError(e.Message);
  end;
end;

procedure THOSxPCheckupDigitalCertEntryForm.LoginHttpClientHttpRestProg(
  Sender: TObject; LogOption: TLogOption; const Msg: string);
begin
 addLog(Msg);
end;

procedure THOSxPCheckupDigitalCertEntryForm.LoginHttpClientRestRequestDone
  (Sender: TObject; RqType: THttpRequest; ErrCode: Word);
var
  json: string;
  v, ReponseArray, ItemsArray: variant;
  i: integer;
  errStr: String;
begin
  Screen.Cursor := crDefault;

  if ErrCode <> 0 then
  begin

    errStr := 'Request failed, error #' + IntToStr(ErrCode) + '. Status = ' +
      IntToStr(LoginHttpClient.StatusCode) + ' - ' +
      LoginHttpClient.ReasonPhrase;

    addLog(errStr);

    MessageDlg('พบข้อผิดพลาด API [Authen] '#10#13 + errStr, mtError, [mbOK], 0);

    Abort;

  end;

  addLog('Request done, StatusCode #' + IntToStr(LoginHttpClient.StatusCode));
  json := String(LoginHttpClient.ResponseRaw);
  addLog('reponse' + json);

  if IsValidJSON(json) then
  begin
    v := _json(json);
    addLog('valid json');
    if LoginHttpClient.StatusCode=200 then
    begin
      addLog('reponse jwt_token: ' + v.result.jwt_token);
      GetCertificate(v.result.jwt_token);
    end
    else
    begin

      MessageDlg('พบข้อผิดพลาด API [Authen] '#10#13 + v.message+'=>'+v.result, mtError, [mbOK], 0);

      exit;
    end;

  end;

end;

procedure THOSxPCheckupDigitalCertEntryForm.SetHN(const Value: String);
begin
  FHN := Value;
end;

procedure THOSxPCheckupDigitalCertEntryForm.SetProgramListID(
  const Value: integer);
begin
  FProgramListID := Value;
end;

procedure THOSxPCheckupDigitalCertEntryForm.SetVN(const Value: String);
begin
  FVN := Value;
  SafeLoadPackage('OPDRegistryPackage.bpl');

  if (not Assigned(FPatientInformationFrame)) then
  begin
    FPatientInformationFrame :=
      TFrame(ExecuteRTTIFunction
      ('PatientInformationType2FrameUnit.TPatientInformationType2Frame',
      'Create', [PatientInformationDetailGroupBox]).AsObject);
    FPatientInformationFrame.Parent := PatientInformationDetailGroupBox;
    FPatientInformationFrame.Align := alclient;
  end;
  SetRTTIObjectProperty(FPatientInformationFrame, 'HN', FHN);
  SetRTTIObjectProperty(FPatientInformationFrame, 'VN', FVN);

  cxLookupComboBox1.EditValue := fdoctor_code;

  PatientCDS.Data := HOSxP_GetDataSet('select pa.cid,concat(pa.pname,pa.fname,'' '',pa.lname) ptname, '
  +' n.name nationality,pa.birthday '
  +' from patient pa '
  +' left join nationality n on n.nationality=pa.nationality  '
  +' where pa.hn='''+FHN+'''');

  HashCID:= getSha256(PatientCDS.FieldByName('cid').AsString);
end;
 initialization
THOSxPCheckupDigitalCertEntryForm.classname;
end.
