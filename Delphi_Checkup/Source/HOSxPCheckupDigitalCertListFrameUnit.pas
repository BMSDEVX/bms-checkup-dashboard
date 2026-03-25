unit HOSxPCheckupDigitalCertListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, ExtCtrls, cxControls, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, DB, cxDBData, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxTextEdit, cxLabel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxSplitter, cxGroupBox, ImgList, cxImageList, dxPDFCore, dxPDFBase, dxPDFText,
  dxPDFRecognizedObject, dxPDFDocument, dxBarBuiltInMenu, dxCustomPreview,
  dxPDFDocumentViewer, dxPDFViewer, DBClient, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPSdxPDFViewerLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore;
 {$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupDigitalCertListFrame = class(TFrame)
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxGroupBox1: TPanel;
    cxSplitter1: TcxSplitter;
    cxGroupBox2: TcxGroupBox;
    Panel2: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGroupBox3: TcxGroupBox;
    cxGroupBox4: TcxGroupBox;
    cxLabel1: TcxLabel;
    dxPDFViewer1: TdxPDFViewer;
    DoctorCertCDS: TClientDataSet;
    DoctorCertDS: TDataSource;
    DoctorCDS: TClientDataSet;
    DoctorDS: TDataSource;
    cxLookupComboBox1: TcxLookupComboBox;
    DoctorCertDocCDS: TClientDataSet;
    DoctorCertDocDS: TDataSource;
    cxButton2: TcxButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxPDFViewerReportLink;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    FVN: String;
    FHN: String;
    FProgramListID: integer;
    procedure SetVN(const Value: String);
    procedure SetHN(const Value: String);
    procedure SetProgramListID(const Value: integer);
    procedure DoRefreshData;
    { Private declarations }
  public
    { Public declarations }
    property VN: String read FVN write SetVN;
    property HN: String read FHN write SetHN;
    property ProgramListID : integer read FProgramListID write SetProgramListID;
  end;

  const URL_E_CRE_PRD = 'healthic.inet.co.th';

implementation

uses hosxpdmu, bmsapplicationutil,siauto,BMSApplicationConstUnit,syncommons;

{$R *.dfm}

procedure THOSxPCheckupDigitalCertListFrame.cxButton1Click(Sender: TObject);
begin
  ExecuteRTTIFunction
    ('HOSxPCheckupDigitalCertEntryFormUnit.THOSxPCheckupDigitalCertEntryForm',
    'DoShowForm', [FVN, FHN,FProgramListID]);

  DoRefreshData;
end;

procedure THOSxPCheckupDigitalCertListFrame.cxButton2Click(Sender: TObject);
begin
 if not DoctorCertDocCDS.Active then exit;
 if DoctorCertDocCDS.RecordCount = 0  then exit;

 dxComponentPrinter1Link1.Preview(True);

end;

procedure THOSxPCheckupDigitalCertListFrame.cxButton3Click(Sender: TObject);
begin

//  ExecuteRTTIFunction
//    ('HOSxPCheckupDigitalCertEntryFormUnit.THOSxPCheckupDigitalCertEntryForm',
//    'DoShowForm', [FVN, FHN,FProgramListID,DoctorCertCDS.FieldByName('ckup_cert_id')]);
//
//  DoRefreshData;
end;

procedure THOSxPCheckupDigitalCertListFrame.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var AStream : TMemoryStream;
begin
 if not DoctorCertCDS.Active then exit;
 if DoctorCertCDS.RecordCount = 0 then exit;

 DoctorCertDocCDS.Data := HOSxP_GetDataSet('select * from ckup_cert_doc '
 +' where ckup_cert_id='+DoctorCertCDS.FieldByName('ckup_cert_id').AsString);

 if DoctorCertDocCDS.RecordCount>0 then
 begin
      AStream:=TMemoryStream.Create;
      try
        TBlobField(DoctorCertDocCDS.FieldByName('ckup_cert_doc_data')).SaveToStream(AStream);
        AStream.Position := 0;
        dxPDFViewer1.LoadFromStream(AStream);

        cxLookupComboBox1.EditValue := DoctorCertCDS.FieldByName('doctor_code').AsString;
      finally
        AStream.Free;
      end;
 end;

end;

procedure THOSxPCheckupDigitalCertListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText:= IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupDigitalCertListFrame.DoRefreshData;
begin

 DoctorCertCDS.Data := HOSxP_GetDataSet('select * from ckup_cert '
 +' where hn='''+FHN+''''
 +' order by ckup_cert_id desc');

end;

procedure THOSxPCheckupDigitalCertListFrame.N1Click(Sender: TObject);
 var s,jwt_expire,docid: string;
    v,jsonbody:variant;
    tc:TClientDataSet;
begin
   if not DoctorCertCDS.Active then exit;
   if DoctorCertCDS.RecordCount = 0 then exit;

   docid:= GetSQLStringData('select ckup_cert_doc_number from ckup_cert_doc where ckup_cert_doc_id='+DoctorCertCDS.FieldByName('ckup_cert_id').AsString);

   if docid='' then
   begin
     ShowMessage('invalid document id!');
     exit;
   end;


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
     if FProviderIDAccessToken = '' then
    begin
      if not DoCheckAndShowProviderIDLogin then
      begin

      showmessage('Invalid Provider ID');
      exit;

      end
    end;


      jsonbody:=_obj([]);

      jsonbody.document_id:= docid;

      SiMain.LogDebug('delete docs json request:'+VarToStr(jsonbody));

      s:= PostCurlWithContentType(URL_E_CRE_PRD,'443'
      ,'/ecredential/api/v1/vaccine-certificate/verifiable-credential/delete-document',jsonbody,FProviderIDAccessToken,'application/json',true);

      SiMain.LogDebug('delete docs json response:'+s);
    if IsValidJSON(s) then
    begin
      v := _json(s);
      if  v.exists('statusCode') then
      begin
          MessageDlg('พบข้อผิดพลาด API [ยกเลิกรายการ] '#10#13 + v.msg, mtError, [mbOK], 0);
          exit;
      end else
       if vartostr(v.message) = 'DELETED'  then
      begin

         tc:=TClientDataSet.Create(nil);
         try
           tc.Data := HOSxP_GetDataSet('select * from ckup_cert where ckup_cert_id='+DoctorCertCDS.FieldByName('ckup_cert_id').AsString);
           if tc.RecordCount>0 then
           begin


             tc.Delete;

             if tc.ChangeCount>0 then
             begin
                 HOSxP_UpdateDelta_log(tc,'select * from ckup_cert where ckup_cert_id='
                 +DoctorCertCDS.FieldByName('ckup_cert_id').AsString,'','','');
                 tc.MergeChangeLog;
             end;
           end;

           tc.Data := HOSxP_GetDataSet('select * from ckup_cert_doc where ckup_cert_id='+DoctorCertCDS.FieldByName('ckup_cert_id').AsString);
           if tc.RecordCount>0 then
           begin


             tc.Delete;

             if tc.ChangeCount>0 then
             begin
                 HOSxP_UpdateDelta_log(tc,'select * from ckup_cert_doc where ckup_cert_id='
                 +DoctorCertCDS.FieldByName('ckup_cert_id').AsString,'','','');
                 tc.MergeChangeLog;
             end;
           end;

         finally
           tc.Free;
         end;




        ShowMessage('ยกเลิกรายการ สำเร็จ');
        DoRefreshData;

      end else
      begin
        MessageDlg('พบข้อผิดพลาด API [ยกเลิกรายการ] '#10#13 + v.message, mtError, [mbOK], 0);

      end;
    end;
end;

procedure THOSxPCheckupDigitalCertListFrame.SetHN(const Value: String);
begin
  FHN := Value;
  DoctorCDS.Data := HOSxP_GetDataSet('select * from doctor where active=''Y''');
  DoRefreshData;
end;

procedure THOSxPCheckupDigitalCertListFrame.SetProgramListID(
  const Value: integer);
begin
  FProgramListID := Value;
end;

procedure THOSxPCheckupDigitalCertListFrame.SetVN(const Value: String);
begin
  FVN := Value;
end;

initialization
THOSxPCheckupDigitalCertListFrame.classname;
end.
