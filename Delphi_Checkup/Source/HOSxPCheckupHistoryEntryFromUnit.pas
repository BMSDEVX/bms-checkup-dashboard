unit HOSxPCheckupHistoryEntryFromUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxPC, DBClient, cxContainer,
  ComCtrls, dxCore, cxDateUtils, cxLabel, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxGroupBox, dxLayoutControlAdapters,
  dxLayoutContainer, dxLayoutControl, ushldlg, TeEngine, TeeProcs, Chart, Series,
  TeeTools, TeePageNumTool, DateUtils, cxSplitter, dxBarBuiltInMenu, TeeGDIPlus,
  dxDateRanges, dxScrollbarAnnotations, AppEvnts;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupHistoryEntryFrom = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    VisitCDS: TClientDataSet;
    VisitDS: TDataSource;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    ChartPageControl: TcxPageControl;
    GeneralTabSheet: TcxTabSheet;
    LabTabSheet: TcxTabSheet;
    ChartLab: TChart;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    Splitter1: TSplitter;
    LabItemsDS: TDataSource;
    LabItemsCDS: TClientDataSet;
    cxGroupBox1: TcxGroupBox;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxButton2: TcxButton;
    GeneralPageControl: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cxTabSheet5: TcxTabSheet;
    cxTabSheet6: TcxTabSheet;
    ChartWeight: TChart;
    Series1: TLineSeries;
    ChartWaist: TChart;
    LineSeries1: TLineSeries;
    ChartPress: TChart;
    LineSeries2: TLineSeries;
    ChartBMI: TChart;
    LineSeries3: TLineSeries;
    ChartTool1: TPageNumTool;
    Series2: TLineSeries;
    Series3: TLineSeries;
    InformationPanel: TPanel;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxTabSheet2Show(Sender: TObject);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    FHN: string;
    procedure SetHN(const Value: string);
    procedure ShowDetail;
    { Private declarations }
  public
    { Public declarations }
    class procedure DoShowForm(aHN:String);
    property HN : string read FHN write SetHN;
  end;

var
  HOSxPCheckupHistoryEntryFrom: THOSxPCheckupHistoryEntryFrom;

implementation
uses HOSxPDMU, BMSCheckupDMU , CheckupMedicalFormUnit,
  BMSApplicationUtil,siauto ;

{$R *.dfm}
var fCheckupMedicalForm : TCheckupMedicalForm;

procedure THOSxPCheckupHistoryEntryFrom.cxButton1Click(Sender: TObject);
begin

 Close;

end;

procedure THOSxPCheckupHistoryEntryFrom.cxButton2Click(Sender: TObject);
var GraphCDS : TClientDataSet;
   vn_list, med_visit_list : string;
   firstDate, lastDate :string;
begin
    firstDate := FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date);
    lastDate := FormatDateTime('yyyy-mm-dd',cxDateEdit2.Date);
    vn_list := GetSQLSubQueryData('select vn from ckup_ovst '+
    ' where patient_hn = '''+FHN+''' and '+DateFieldSQL('vstdate')+' between '''+firstdate+''' and '''+lastdate+''' ');
    GraphCDS := TClientDataSet.Create(nil);

  if chartPageControl.ActivePage = GeneralTabSheet then
  begin
    GraphCDS.Data := hosxp_getdataset('select * from ckup_scr '+
                  ' where vn in ('+vn_list+') ');

    ChartWeight.Series[0].clear;
    ChartWeight.Series[0].Clear;
    ChartWaist.Series[0].Clear;
    ChartPress.Series[0].Clear;
    ChartPress.Series[1].Clear;
    ChartBMI.Series[0].Clear;

    GraphCDS.First;
    while not GraphCDS.eof do
    begin
      ChartWeight.Series[0].AddXY(GraphCDS.FieldByName('ckup_scr_date').AsDateTime,
        GraphCDS.FieldByName('ckup_scr_weight').AsInteger,'',clHotLight);
      ChartWaist.Series[0].AddXY(GraphCDS.FieldByName('ckup_scr_date').AsDateTime,
        GraphCDS.FieldByName('ckup_scr_waist').AsInteger,'',clDefault);
      ChartPress.Series[0].AddXY(GraphCDS.FieldByName('ckup_scr_date').AsDateTime,
        GraphCDS.FieldByName('ckup_scr_bps').AsInteger,'',clDefault);
      ChartPress.Series[1].AddXY(GraphCDS.FieldByName('ckup_scr_date').AsDateTime,
        GraphCDS.FieldByName('ckup_scr_bpd').AsInteger,'',clDefault);
      ChartBMI.Series[0].AddXY(GraphCDS.FieldByName('ckup_scr_date').AsDateTime,
        GraphCDS.FieldByName('ckup_scr_bmi').AsInteger,'',clDefault);
      GraphCDS.Next;
    end;
  end else
  begin

     med_visit_list := GetSQLSubQueryData('select ckup_medical_visit_id from ckup_medical_visit '+
                    ' where vn in ('+vn_list+') ');

   LabItemsCDS.Data := hosxp_getdataset('  select DISTINCT li.lab_items_code, li.lab_items_name  '+
    '  from ckup_medical_service cms  '+
    '  left outer join lab_items li  '+
    '     on cms.ckup_med_serv_items_code = li.lab_items_code   '+
    '  where cms.ckup_prog_detail_type_id in (2,3)  '+
    '  and cms.ckup_medical_visit_id in ('+med_visit_list+')'+
    '  and cms.ckup_med_serv_items_code is not null  ');

    GraphCDS.Data := hosxp_getdataset('select * from ckup_medical_service '+
                  ' where ckup_medical_visit_id in ('+med_visit_list+') '+
                  ' and ckup_med_serv_items_code = '''+LabItemsCDS.FieldByName('lab_items_code').AsString+''' ');

    ChartLab.Series[0].Clear;
     GraphCDS.First;
    while not GraphCDS.eof do
    begin
      if GraphCDS.FieldByName('ckup_med_serv_result').AsString <> '' then
      ChartLab.Series[0].AddXY(GraphCDS.FieldByName('ckup_med_serv_result_date').AsDateTime,
        GraphCDS.FieldByName('ckup_med_serv_result').AsInteger,'',clHotLight);

      GraphCDS.Next;
    end;
  end;

    if Assigned(GraphCDS) then

    GraphCDS.Free;
end;

procedure THOSxPCheckupHistoryEntryFrom.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin

   ShowDetail;


end;

procedure THOSxPCheckupHistoryEntryFrom.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupHistoryEntryFrom.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupHistoryEntryFrom.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var GraphCDS : TClientDataSet;
   vn_list, med_visit_list : string;
   firstDate, lastDate :string;
begin

    firstDate := FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date);
    lastDate := FormatDateTime('yyyy-mm-dd',cxDateEdit2.Date);
    vn_list := GetSQLSubQueryData('select vn from ckup_ovst '+
    ' where patient_hn = '''+FHN+''' and '+DateFieldSQL('vstdate')+' between '''+firstdate+''' and '''+lastdate+''' ');
    GraphCDS := TClientDataSet.Create(nil);

    med_visit_list := GetSQLSubQueryData('select ckup_medical_visit_id from ckup_medical_visit '+
                    ' where vn in ('+vn_list+') ');

   GraphCDS.Data := hosxp_getdataset('select * from ckup_medical_service '+
                  ' where ckup_medical_visit_id in ('+med_visit_list+') '+
                  ' and ckup_med_serv_items_code = '''+LabItemsCDS.FieldByName('lab_items_code').AsString+''' ');
    ChartLab.Series[0].Clear;
     GraphCDS.First;
    while not GraphCDS.eof do
    begin
      if GraphCDS.FieldByName('ckup_med_serv_result').AsString <> '' then
        ChartLab.Series[0].AddXY(GraphCDS.FieldByName('ckup_med_serv_result_date').AsDateTime,
             GraphCDS.FieldByName('ckup_med_serv_result').AsInteger,
             '',clHotLight);

      GraphCDS.Next;
    end;

   GraphCDS.Free;

end;

procedure THOSxPCheckupHistoryEntryFrom.cxTabSheet2Show(Sender: TObject);
begin
    ChartLab.Series[0].Clear;
    ChartWeight.Series[0].Clear;
    ChartWaist.Series[0].Clear;
    ChartPress.Series[0].Clear;
    ChartPress.Series[1].Clear;
    ChartBMI.Series[0].Clear;
end;

class procedure THOSxPCheckupHistoryEntryFrom.DoShowForm(aHN: String);
 var FHOSxPCheckupHistoryEntryFrom : THOSxPCheckupHistoryEntryFrom ;
begin
 simain.logdebug('DoShowForm');
  FHOSxPCheckupHistoryEntryFrom := THOSxPCheckupHistoryEntryFrom.Create(Application);
  try
    FHOSxPCheckupHistoryEntryFrom.HN := aHN;
    FHOSxPCheckupHistoryEntryFrom.ShowModal;
  finally
//    FHOSxPCheckupHistoryEntryFrom.Free;
  end;
end;

procedure THOSxPCheckupHistoryEntryFrom.SetHN(const Value: string);
begin
  FHN := Value;
  cxDateEdit1.Date := incYear(DB_datetime,-1);
  cxDateEdit2.Date := DB_datetime;
  fCheckupMedicalForm := TCheckupMedicalForm.Create(nil);
  fCheckupMedicalForm.Parent := InformationPanel;

  VisitCDS.Data := hosxp_getdataset('select ov.vstdate, ov.vn, pty.name, ov.ckup_prog_id, '+
    ' pg.ckup_prog_name, ov.ckup_report_result_date, st.ckup_service_type_name from ckup_ovst ov '+
    '  left outer join ckup_prog pg on ov.ckup_prog_id = ' +
            ' pg.ckup_prog_id        ' +
    ' left outer join pttype pty on ov.pttype = pty.pttype '+
    ' left outer join ckup_service_type st '+
    '  on ov.ckup_service_type_id = st.ckup_service_type_id'+
    ' where ov.patient_hn = '''+FHN+''' '+
    ' order by ov.vn desc ');

  ShowDetail;
  ChartWeight.Series[0].Clear;
  ChartWaist.Series[0].Clear;
  ChartPress.Series[0].Clear;
  ChartPress.Series[1].Clear;
  ChartBMI.Series[0].Clear;
  ChartLab.Series[0].Clear;
end;

procedure THOSxPCheckupHistoryEntryFrom.ShowDetail;
begin
    fCheckupMedicalForm.HN := FHN;
   if VisitCDS.RecordCount > 0 then
   begin
     try

      fCheckupMedicalForm.ProgramListID := VisitCDS.FieldByName(
         'ckup_prog_id').AsString;
      fCheckupMedicalForm.VN := VisitCDS.FieldByName('vn').AsString;
      fCheckupMedicalForm.VisibleButton;
     except

     end;
   end;
    fCheckupMedicalForm.Show;
end;
 initialization
THOSxPCheckupHistoryEntryFrom.classname;
end.
