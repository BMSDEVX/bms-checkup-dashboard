unit HOSxPCheckupScreenBPFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, ComCtrls, dxCore, cxDateUtils, cxLabel,
  cxCurrencyEdit, cxSpinEdit, cxTimeEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxGroupBox, DBClient, siComp, siLangRT, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupScreenBPForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxDateEdit1: TcxDateEdit;
    cxTimeEdit1: TcxTimeEdit;
    cxCurrencyEdit1: TcxCurrencyEdit;
    cxCurrencyEdit2: TcxCurrencyEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxButton3: TcxButton;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    BPCDS: TClientDataSet;
    BPDS: TDataSource;
    siLangRT1: TsiLangRT;
    cxLabel5: TcxLabel;
    cxCurrencyEdit3: TcxCurrencyEdit;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton3Click(Sender: TObject);
    procedure BPCDSBeforePost(DataSet: TDataSet);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    FVN: string;
    Fbps: double;
    Fbpd: double;
    procedure SetVN(const Value: string);
    procedure Setbps(const Value: double);
    procedure Setbpd(const Value: double);
    { Private declarations }
  public
    { Public declarations }
    property VN : string read FVN write SetVN;
    property bps : double read Fbps write Setbps;
    property bpd : double read Fbpd write Setbpd;
  end;

var
  HOSxPCheckupScreenBPForm: THOSxPCheckupScreenBPForm;

implementation
uses HOSxPDMU, BMSCheckupDMU;
{$R *.dfm}

procedure THOSxPCheckupScreenBPForm.BPCDSBeforePost(DataSet: TDataSet);
begin
 if DataSet.State in [dsinsert] then
 begin
    repeat
      DataSet.FieldByName('opdscreen_bp_id').AsInteger := GetSerialNumber('opdscreen_bp_id');
    until getsqldata('select count(*) from opdscreen_bp '+
    ' where opdscreen_bp_id = '''+
    DataSet.FieldByName('opdscreen_bp_id').AsString+''' ') = 0 ;
 end;

  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('screen_date').AsDateTime := cxDateEdit1.Date;
  DataSet.FieldByName('screen_time').AsDateTime := cxTimeEdit1.Time;
  DataSet.FieldByName('bps').AsFloat := cxCurrencyEdit1.Value;
  DataSet.FieldByName('bpd').AsFloat := cxCurrencyEdit2.Value;

end;

procedure THOSxPCheckupScreenBPForm.cxButton1Click(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupScreenBPForm.cxButton2Click(Sender: TObject);
begin

    if BPCDS.State in [dsinsert,dsedit] then
       BPCDS.Post;


    if BPCDS.ChangeCount > 0 then
    begin
       HOSxP_UpdateDelta_log(BPCDS,'select * from opdscreen_bp '+
             ' where vn = '''+FVN+''' ','','',FVN);
       BPCDS.MergeChangeLog;
    end;
    BPCDS.Last;
    Fbps := BPCDS.FieldByName('bps').AsFloat;
    Fbpd := BPCDS.FieldByName('bpd').AsFloat;
    Close;
    ModalResult := mrOk;
end;

procedure THOSxPCheckupScreenBPForm.cxButton3Click(Sender: TObject);
begin
 if (cxCurrencyEdit1.Value = 0) or (cxCurrencyEdit2.Value = 0) then
     Exit;

  if BPCDS.Active then
  begin
    if cxButton3.Tag = 0 then
       BPCDS.Append
    else if cxButton3.Tag = 99 then
       BPCDS.edit;
    BPCDS.Post;
  end;
  cxCurrencyEdit1.Clear;
  cxCurrencyEdit2.clear;

   cxButton3.Caption := 'เพิ่ม';
   cxButton3.Tag := 0;

end;

procedure THOSxPCheckupScreenBPForm.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if BPCDS.RecordCount = 0 then
     Exit;

   cxButton3.Caption := 'แก้ไข';
   cxButton3.Tag := 99;
   cxCurrencyEdit1.Value := BPCDS.FieldByName('bps').AsFloat;
   cxCurrencyEdit2.Value := BPCDS.FieldByName('bpd').AsFloat;


end;

procedure THOSxPCheckupScreenBPForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupScreenBPForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := cafree;
end;

procedure THOSxPCheckupScreenBPForm.Setbpd(const Value: double);
begin
  Fbpd := Value;
end;

procedure THOSxPCheckupScreenBPForm.Setbps(const Value: double);
begin
  Fbps := Value;
end;

procedure THOSxPCheckupScreenBPForm.SetVN(const Value: string);
begin
  FVN := Value;
  cxDateEdit1.Date := DB_datetime;
  cxTimeEdit1.Time := DB_datetime;

  BPCDS.Data := hosxp_getdataset('select * from opdscreen_bp '+
             ' where vn = '''+FVN+''' ');
  try
   cxCurrencyEdit3.Value := getsqldata('select case when o.pulse is null then c.ckup_scr_pulse else o.pulse end '+
   ' from opdscreen o '+
   ' inner join ckup_scr c on o.vn = c.vn '+
   ' where o.vn = '''+FVN+''' ');
  except

  end;
end;
initialization
THOSxPCheckupScreenBPForm.classname;

end.
