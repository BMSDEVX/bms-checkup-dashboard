unit CheckupLabXrayResultOtherVisitFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, DBClient, cxContainer, cxLabel,
  cxDBLookupComboBox, cxGroupBox, cxCalendar, cxCheckBox, cxPC, cxNavigator,
  siComp, siLangRT, dxBarBuiltInMenu, dxSkinsCore, dxSkinsDefaultPainters,
  dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckupLabXrayResultOtherVisitForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton4: TcxButton;
    LabItemsCDS: TClientDataSet;
    LabItemsDS: TDataSource;
    cxLabel1: TcxLabel;
    LabResultCDS: TClientDataSet;
    LabResultDS: TDataSource;
    cxGroupBox3: TcxGroupBox;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    Panel2: TPanel;
    VisitCDS: TClientDataSet;
    VisitDS: TDataSource;
    XrayResultCDS: TClientDataSet;
    XrayResultDS: TDataSource;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxGrid3: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1Column1: TcxGridDBColumn;
    cxGrid3DBTableView1Column6: TcxGridDBColumn;
    cxGrid3DBTableView1Column2: TcxGridDBColumn;
    cxGrid3DBTableView1Column5: TcxGridDBColumn;
    cxGrid3DBTableView1Column3: TcxGridDBColumn;
    cxGrid3DBTableView1Column4: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    siLangRT1: TsiLangRT;
    cxButton2: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton4Click(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid3DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid2DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGrid1DBTableView1CustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure cxGrid1DBTableView1Column6GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGrid3DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxButton2Click(Sender: TObject);
    procedure cxTabSheet1Show(Sender: TObject);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxTabSheet2Show(Sender: TObject);
  private
    FHN: string;
    FVN: string;
    fLabFrame : TFrame;
    fXrayFrame : TFrame;

    FResultUse: String;

    procedure setHN(const Value: string);
    procedure setVN(const Value: string);

    { Private declarations }

  public
    { Public declarations }
    icode :string;
    ordertypeid : integer;
    property HN :string read FHN write setHN;
    property VN : string read FVN write setVN;
    property ResultUse : String read FResultUse write FResultUse;
    class function DoShowFormUseOrder(xHN:string) : string;
  end;

var
  CheckupLabXrayResultOtherVisitForm: TCheckupLabXrayResultOtherVisitForm;

implementation

uses  HOSxPDMU,BMSCheckupDMU, ThaiDate, ApplicationLanguageModuleUnit,
 BMSApplicationUtil;

{$R *.dfm}

{ TLabGroupResultForm }

procedure TCheckupLabXrayResultOtherVisitForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxButton2Click(Sender: TObject);
begin
   safeloadpackage('ReportBuilderPackage.bpl');
  ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[FVN,'CHECKUP']);
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxButton4Click(Sender: TObject);
begin
  ordertypeid := 0;
  if cxPageControl1.ActivePage = cxTabSheet1 then
  begin

   if not (FVN = '') then
   begin
    if LabResultCDS.FieldByName('lab_items_sub_group_code').AsString = '' then
    begin
      icode := LabResultCDS.FieldByName('icode').AsString;
      ordertypeid := 2;
    end
    else begin
      icode := LabResultCDS.FieldByName('group_icode').AsString;
      ordertypeid := 3;
    end;
     FVN := VisitCDS.FieldByName('vn').AsString;
   end else
   begin
    if Assigned(fLabFrame) then
    begin
      FResultUse :='LAB;'+TClientDataSet(fLabFrame.FindComponent('LabHeadCDS')).FieldByName('vn').AsString+';'+TClientDataSet(fLabFrame.FindComponent('LabHeadCDS')).FieldByName('lab_order_number').AsString;

    end;
   end;

  end else
  begin
   if not (FVN='') then
   begin
      icode := XrayResultCDS.FieldByName('icode').AsString;
    ordertypeid := 4;
    FVN := VisitCDS.FieldByName('vn').AsString;
   end else
   begin
    if Assigned(fXrayFrame) then
    begin
      FResultUse :='XRY;'+TClientDataSet(fXrayFrame.FindComponent('XRayReportCDS')).FieldByName('vn').AsString+
        ';'+TClientDataSet(fXrayFrame.FindComponent('XRayReportCDS')).FieldByName('xn').AsString;

    end;
   end;

  end;

  close;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if cxPageControl1.ActivePage = cxTabSheet1 then
  begin
     if LabResultCDS.Active then
     begin
       if LabResultCDS.FieldByName('lab_items_sub_group_code').AsString = '' then
          cxLabel3.Caption := 'Lab Item : '+LabResultCDS.FieldByName(
            'lab_items_name').AsString
       else cxLabel3.Caption := 'Lab Group : '+LabResultCDS.FieldByName(
            'lab_items_sub_group_name').AsString
     end;
  end;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid1DBTableView1Column6GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = '' then
       AText := 'Lab Item'
  else AText := 'Lab Group : '+AText;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid1DBTableView1CustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
begin
  ACanvas.Brush.Color := clGray;
  ACanvas.Font.Color := clYellow;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid2DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
 // ShowMessage('vn : '+VisitCDS.FieldByName('vn').AsString);

end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid2DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  if not VisitCDS.Active then
     Exit;
  if VisitCDS.RecordCount = 0 then
     Exit;

 if not (FVN = '') then
 begin
     LabResultCDS.Data := hosxp_getdataset('  select  o.lab_items_code, i.icode, i.lab_items_name,  '+
  '  o.lab_items_sub_group_code,s.group_icode, s.lab_items_sub_group_name, h.report_date,   '+
  '  h.result_note ,o.lab_order_result ,o.lab_order_remark, i.lab_items_normal_value      '+
  '  ,h.order_date as vstdate '+
  '  from lab_head h                                                      '+
  '  inner join lab_order o on h.lab_order_number = o.lab_order_number    '+
  '  inner join lab_items i on o.lab_items_code = i.lab_items_code        '+
  '  left outer join lab_items_sub_group s on o.lab_items_sub_group_code = s.lab_items_sub_group_code  '+
  '  where h.vn = '''+trim(VisitCDS.FieldByName('vn').AsString)+''' ');

  XrayResultCDS.Data := hosxp_getdataset('select h.vn, '+
  '  r.report_text as resultx, h.order_date_time as vstdate, '+
  '  r.xray_note, i.xray_items_name, t.name as xray_t_name, i.icode, r.report_date   '+
  '  from xray_head h   '+
  '  inner join xray_report r on h.vn = r.vn    '+
  '  inner join xray_items i on r.xray_items_code = i.xray_items_code    '+
  '  left outer join xray_type t on r.xray_type = t.xray_type '+
  '  where h.vn ='''+trim(VisitCDS.FieldByName('vn').AsString)+''' ');
 end else
 begin
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    if Assigned(fLabFrame) then
    begin
       SetRTTIObjectProperty(fLabFrame,'VN',FVN);
       SetRTTIObjectProperty(fLabFrame,'HN',FHN);

    end;
  end;
 end;

end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid3DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if cxPageControl1.ActivePage = cxTabSheet2 then
  begin
     if XrayResultCDS.Active then
     begin
        cxLabel3.Caption := 'Xray Item : '+XrayResultCDS.FieldByName(
            'xray_items_name').AsString
     end;
  end;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxGrid3DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxTabSheet1Show(
  Sender: TObject);

begin
 if FVN = '' then
 begin
  if not Assigned(fLabFrame) then
  begin
   SafeLoadPackage('HOSxPLabOrderPackage.bpl');
   fLabFrame := TFrame(ExecuteRTTIFunction('HOSxPLabOrderHistoryListFrameUnit.THOSxPLabOrderHistoryListFrame',
    'Create',[cxTabSheet1]).AsObject);
   fLabFrame.Parent := cxTabSheet1;
   fLabFrame.Align := alClient;
   SetRTTIObjectProperty(fLabFrame,'VN',FVN);
   SetRTTIObjectProperty(fLabFrame,'HN',FHN);
   ExecuteRTTIObjectMethod(fLabFrame,'SetReadOnly',[]);
   cxGroupBox1.Visible := false;
  end;
 end;
end;

procedure TCheckupLabXrayResultOtherVisitForm.cxTabSheet2Show(
  Sender: TObject);
begin
 if FVN = '' then
 begin
  if not Assigned(fXrayFrame) then
  begin
   SafeLoadPackage('HOSxPRadiologyPackage.bpl');
   fXrayFrame := TFrame(ExecuteRTTIFunction('HOSxPXRayOrderHistoryListFrameUnit.THOSxPXRayOrderHistoryListFrame',
    'Create',[cxTabSheet2]).AsObject);
   fXrayFrame.Parent := cxTabSheet2;
   fXrayFrame.Align := alClient;
   ExecuteRTTIObjectMethod(fXrayFrame,'SetViewOnlyMode',[]);
   SetRTTIObjectProperty(fXrayFrame,'VN',FVN);
   SetRTTIObjectProperty(fXrayFrame,'HN',FHN);

   cxGroupBox2.Visible := false;
  end;
 end;
end;

class function TCheckupLabXrayResultOtherVisitForm.DoShowFormUseOrder(
  xHN: string): string;
  var aform : TCheckupLabXrayResultOtherVisitForm;
begin
  aform := TCheckupLabXrayResultOtherVisitForm.Create(nil);
  try
    aform.HN := xHN;
    aform.ShowModal;
    result := aform.FResultUse;
  finally

  end;

end;

procedure TCheckupLabXrayResultOtherVisitForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TCheckupLabXrayResultOtherVisitForm.FormCreate(Sender: TObject);
begin
  LabItemsCDS.Data := HOSxP_GetDataSet('select * from lab_items');
end;

procedure TCheckupLabXrayResultOtherVisitForm.setHN(const Value: string);
begin
  FHN := Value;
  cxGrid1DBTableView1Column6.GroupBy(1,true);

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

 { VisitCDS.Data := hosxp_getdataset('select vn,vstdate from opitemrece '+
  ' where hn ="'+FHN+'" '+
  ' and vn <> "'+FVN+'" and income in (''06'',''07'',''08'')'+
  ' group by vn,vstdate order by vn desc ');  }
 if not (FVN = '') then
 begin
   VisitCDS.Data := hosxp_getdataset(' select vn,vstdate from ovst ' +
  ' where vn in ('+GetSQLSubQueryData(
  ' select vn from lab_head '+
  ' where hn = "'+FHN+'" '+
  ' and vn <> "'+FVN+'" '+
  ' group by vn  '+
  ' union '+
  ' select vn from xray_head '+
  ' where hn = "'+FHN+'" '+
  ' and vn <> "'+FVN+'" '+
  ' group by vn  ')+')');
 end else
 begin
  cxGroupBox3.Visible := false;
  cxTabSheet1Show(nil);
//  cxPageControl1.Visible := false;
 end;
end;

procedure TCheckupLabXrayResultOtherVisitForm.setVN(const Value: string);
begin
  FVN := Value;
end;
    initialization
TCheckupLabXrayResultOtherVisitForm.classname;
end.
