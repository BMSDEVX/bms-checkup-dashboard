unit HOSxPCheckupEarEntryFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxMemo, cxDBEdit, cxGroupBox,
  cxRadioGroup, cxTextEdit, cxCheckBox, dxLayoutControl,
  dxLayoutControlAdapters, TeEngine, Series, ExtCtrls, TeeProcs, Chart,
  cxCurrencyEdit, Menus, StdCtrls, cxButtons, cxLabel, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, DBClient, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, siComp, siLangRT, TeeGDIPlus,
  dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupEarEntryFrame = class(TFrame)
    dxLayoutControl3: TdxLayoutControl;
    cxDBMemo3: TcxDBMemo;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl3Group3: TdxLayoutGroup;
    dxLayoutControl3Item19: TdxLayoutItem;
    Chart1: TChart;
    dxLayoutControl3Item3: TdxLayoutItem;
    dxLayoutControl3Group1: TdxLayoutGroup;
    Series1: TFastLineSeries;
    Series2: TFastLineSeries;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dxLayoutControl3Item4: TdxLayoutItem;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    EarCDS: TClientDataSet;
    EarDS: TDataSource;
    EarDetailCDS: TClientDataSet;
    EarDetailDS: TDataSource;
    cxButton1: TcxButton;
    dxLayoutControl3Item1: TdxLayoutItem;
    dxLayoutControl3Group2: TdxLayoutGroup;
    dxLayoutControl3Group4: TdxLayoutGroup;
    HertzCDS: TClientDataSet;
    HertzDS: TDataSource;
    cxDBRadioGroup1: TcxDBRadioGroup;
    dxLayoutControl3Item2: TdxLayoutItem;
    cxDBRadioGroup2: TcxDBRadioGroup;
    dxLayoutControl3Item5: TdxLayoutItem;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    dxLayoutControl3Item6: TdxLayoutItem;
    siLangRT1: TsiLangRT;
    dxLayoutControl3Item7: TdxLayoutItem;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    dxLayoutControl3Group5: TdxLayoutGroup;
    Series3: TLineSeries;
    Series4: TPointSeries;
    Series5: TPointSeries;
    procedure EarCDSBeforePost(DataSet: TDataSet);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure EarDetailCDSBeforePost(DataSet: TDataSet);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxDBRadioGroup1PropertiesChange(Sender: TObject);
    procedure cxDBRadioGroup2PropertiesChange(Sender: TObject);
  private
    FProgramID: integer;
    FMedicalVisitID: integer;
    FEarID : integer;
    FVN: string;
    procedure SetMedicalVisitID(const Value: integer);
    procedure setProgramID(const Value: integer);
    procedure setVN(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property VN :string read FVN write setVN;
    property ProgramID : integer read FProgramID write setProgramID;
    property MedicalVisitID : integer  read FMedicalVisitID write SetMedicalVisitID;
    procedure SaveData;
    procedure DeleteData;
    procedure ReadOnly;
  end;
 var HOSxPCheckupEarEntryFrame : THOSxPCheckupEarEntryFrame;
implementation

uses BMSCheckupDMU, HOSxPDMU, ApplicationLanguageModuleUnit;

{$R *.dfm}

{ THOSxPCheckupThootEntryFrame }

procedure THOSxPCheckupEarEntryFrame.cxButton1Click(Sender: TObject);
begin
  Chart1.Series[0].Clear;
  Chart1.Series[1].Clear;
  Chart1.Series[2].Clear;
  Chart1.Series[3].Clear;
  Chart1.Series[4].Clear;
  if EarDetailCDS.State in [dsinsert,dsedit] then
     EarDetailCDS.Post;

  EarDetailCDS.First;
  while not  EarDetailCDS.Eof do
  begin
        Chart1.Series[0].AddXY(EarDetailCDS.FieldByName('ckup_ear_hertz').AsFloat,
          EarDetailCDS.FieldByName('ckup_ear_right_db').AsFloat,'',clRed);
        Chart1.Series[1].AddXY(EarDetailCDS.FieldByName('ckup_ear_hertz').AsFloat,
          EarDetailCDS.FieldByName('ckup_ear_left_db').AsFloat,'',clGreen);
        Chart1.Series[2].AddXY(EarDetailCDS.FieldByName('ckup_ear_hertz').AsFloat,
          25,'',clBlue);

        Chart1.Series[3].AddXY(EarDetailCDS.FieldByName('ckup_ear_hertz').AsFloat,
          EarDetailCDS.FieldByName('ckup_ear_right_db').AsFloat,'',clRed);
        Chart1.Series[4].AddXY(EarDetailCDS.FieldByName('ckup_ear_hertz').AsFloat,
          EarDetailCDS.FieldByName('ckup_ear_left_db').AsFloat,'',clGreen);
       
       EarDetailCDS.Next;
  end;
end;

procedure THOSxPCheckupEarEntryFrame.cxDBRadioGroup1PropertiesChange(
  Sender: TObject);
begin
//    if TcxDBRadioGroup(sender).ItemIndex = 1 then
//        cxDBLookupComboBox1.Properties.ReadOnly := false;
end;

procedure THOSxPCheckupEarEntryFrame.cxDBRadioGroup2PropertiesChange(
  Sender: TObject);
begin
//   if TcxDBRadioGroup(sender).ItemIndex = 1 then
//        cxDBLookupComboBox1.Properties.ReadOnly := false;
end;

procedure THOSxPCheckupEarEntryFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupEarEntryFrame.cxGrid1Enter(Sender: TObject);
begin
{   if EarDetailCDS.Active then
     EarDetailCDS.Append;  }
end;

procedure THOSxPCheckupEarEntryFrame.DeleteData;
begin
  if EarCDS.State in [dsedit,dsinsert] then
     EarCDS.Cancel;
  if EarCDS.RecordCount > 0 then
     EarCDS.Delete;
  if EarCDS.ChangeCount > 0 then
     hosxp_updatedelta(EarCDS.Delta,'select * from ckup_ear_head '+
  ' where ckup_ear_head_id = '''+IntToStr(FEarID)+''' ');

  EarDetailCDS.First;
  while not EarDetailCDS.Eof do
  begin
      EarDetailCDS.Delete;

  end;

  if EarDetailCDS.ChangeCount > 0 then
    hosxp_updatedelta(EarDetailCDS.Delta,'select * from ckup_ear_detail '+
  ' where ckup_ear_head_id = '''+IntToStr(FEarID)+''' ');

end;

procedure THOSxPCheckupEarEntryFrame.EarCDSBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;
  if FProgramID > 0 then
    DataSet.FieldByName('ckup_prog_id').AsInteger := FProgramID;
  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupEarEntryFrame.EarDetailCDSBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('ckup_ear_head_id').AsInteger := FEarID;

  if DataSet.State in [dsinsert] then
  begin
    repeat
      DataSet.FieldByName('ckup_ear_detail_id').AsInteger := GetSerialNumber('ckup_ear_detail_id');
    until getsqldata('select count(*) from ckup_ear_detail '+
     ' where ckup_ear_detail_id = '''+DataSet.FieldByName('ckup_ear_detail_id').AsString+''' ') = 0 ;
  end;
  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupEarEntryFrame.ReadOnly;
 var i:integer;
begin
 EarCDS.ReadOnly := true;
 EarDetailCDS.ReadOnly := true;


end;

procedure THOSxPCheckupEarEntryFrame.SaveData;
var firstVN : string;
begin
  if EarCDS.State in [dsinsert,dsedit] then
      EarCDS.Post;
  if EarCDS.ChangeCount > 0 then
  begin
   firstVN := VarToStr(getsqldata('select vn from ckup_medical_visit '+
   ' where ckup_medical_visit_id = '''+inttostr(FMedicalVisitID)+''' '));

   if CheckInputData(EarCDS) then
      MedicalStamp(FVN,firstVN,FProgramID,'checkup_service_ear');

    HOSxP_UpdateDelta_log(EarCDS,'select * from ckup_ear_head '+
  ' where ckup_ear_head_id = '''+IntToStr(FEarID)+''' ','','',FMedicalVisitID);
  end;

  if EarDetailCDS.State in [dsinsert, dsedit] then
     EarDetailCDS.Post;
  if EarDetailCDS.ChangeCount > 0 then
  begin
   HOSxP_UpdateDelta_log(EarDetailCDS,'select * from ckup_ear_detail '+
  ' where ckup_ear_head_id = '''+IntToStr(FEarID)+''' ','','',FEarID);
  end;

end;

procedure THOSxPCheckupEarEntryFrame.SetMedicalVisitID(const Value: integer);
begin
  FMedicalVisitID := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  EarCDS.Data := HOSxP_GetDataSet('select * from ckup_ear_head '+
   ' where ckup_medical_visit_id ='''+IntToStr(FMedicalVisitID)+''' ');

  FEarID := EarCDS.FieldByName('ckup_ear_head_id').AsInteger;
  if FEarID = 0 then
  begin
     repeat
        FEarID := GetSerialNumber('ckup_ear_head_id');
     until GetSQLData('select count(*) from ckup_ear_head '+
           ' where ckup_ear_head_id ='''+IntToStr(FEarID)+''' ') = 0 ;
  end;
   EarCDS.Data := HOSxP_GetDataSet('select * from ckup_ear_head '+
   ' where ckup_ear_head_id ='''+IntToStr(FEarID)+''' ');

  if EarCDS.RecordCount > 0 then
  begin
      EarCDS.Edit;
      FEarID := EarCDS.FieldByName('ckup_ear_head_id').AsInteger;
  end else
  begin

     EarCDS.Append;
     EarCDS.FieldByName('ckup_ear_head_id').AsInteger := FEarID;

  end;
//
//   cxDBLookupComboBox1.Properties.ReadOnly := (
//        EarCDS.FieldByName(
//       'ckup_ear_head_left_result').AsString = 'N')
//       or
//       (EarCDS.FieldByName(
//       'ckup_ear_head_right_result').AsString = 'N')
//       or EarCDS.FieldByName(
//       'ckup_ear_head_left_result').IsNull
//       or EarCDS.FieldByName(
//       'ckup_ear_head_right_result').IsNull;


  EarDetailCDS.Data := hosxp_getdataset('select * from ckup_ear_detail '+
  '  where ckup_ear_head_id = '''+IntToStr(FEarID)+''' ');
  if EarDetailCDS.RecordCount > 0 then
  begin
     EarDetailCDS.Edit;
     cxButton1Click(self);
  end
  else begin
   hertzCDS.data := hosxp_getdataset('select * from ckup_ear_hertz_type');
   HertzCDS.First;
   while not HertzCDS.Eof do
   begin
      EarDetailCDS.Append;
      EarDetailCDS.FieldByName('ckup_ear_hertz').AsInteger := HertzCDS.FieldByName(
        'ckup_ear_hertz_type_name').AsInteger;
      EarDetailCDS.Post;
      HertzCDS.Next;
   end;

  end;

end;

procedure THOSxPCheckupEarEntryFrame.setProgramID(const Value: integer);
begin
  FProgramID := Value;
end;

procedure THOSxPCheckupEarEntryFrame.setVN(const Value: string);
begin
  FVN := Value;
end;
 initialization
THOSxPCheckupEarEntryFrame.classname;
end.
