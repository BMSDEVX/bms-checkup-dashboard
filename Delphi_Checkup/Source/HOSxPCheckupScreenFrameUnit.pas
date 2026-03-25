unit HOSxPCheckupScreenFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, cxMemo, cxLabel, cxTextEdit, cxCurrencyEdit, dxLayoutControl,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, DB,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, DBClient,
  dxLayoutControlAdapters, StdCtrls, cxRadioGroup, ExtCtrls, siComp, siLangRT,
  dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupScreenFrame = class(TFrame)
    dxLayoutControl1: TdxLayoutControl;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox7: TcxDBCheckBox;
    cxDBCheckBox8: TcxDBCheckBox;
    cxDBCheckBox10: TcxDBCheckBox;
    cxDBCheckBox9: TcxDBCheckBox;
    cxDBCheckBox11: TcxDBCheckBox;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl1Item19: TdxLayoutItem;
    dxLayoutControl1Item21: TdxLayoutItem;
    dxLayoutControl1Group11: TdxLayoutGroup;
    dxLayoutControl2Group11: TdxLayoutGroup;
    dxLayoutControl2Group10: TdxLayoutGroup;
    dxLayoutControl2Item7: TdxLayoutItem;
    dxLayoutControl2Item8: TdxLayoutItem;
    dxLayoutControl2Item11: TdxLayoutItem;
    dxLayoutControl2Item12: TdxLayoutItem;
    dxLayoutControl2Group5: TdxLayoutGroup;
    dxLayoutControl2Item14: TdxLayoutItem;
    dxLayoutControl2Item13: TdxLayoutItem;
    dxLayoutControl2Item15: TdxLayoutItem;
    dxLayoutControl2Group8: TdxLayoutGroup;
    dxLayoutControl2Item17: TdxLayoutItem;
    dxLayoutControl1Group12: TdxLayoutGroup;
    dxLayoutControl1Item24: TdxLayoutItem;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBCheckBox20: TcxDBCheckBox;
    cxDBTextEdit15: TcxDBTextEdit;
    cxDBCheckBox21: TcxDBCheckBox;
    cxDBTextEdit16: TcxDBTextEdit;
    cxDBCheckBox12: TcxDBCheckBox;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxDBCheckBox26: TcxDBCheckBox;
    cxDBTextEdit21: TcxDBTextEdit;
    cxGrid4: TcxGrid;
    cxGrid4DBTableView1: TcxGridDBTableView;
    cxGrid4DBTableView1Column1: TcxGridDBColumn;
    cxGrid4DBTableView1Column2: TcxGridDBColumn;
    cxGrid4DBTableView1Column3: TcxGridDBColumn;
    cxGrid4Level1: TcxGridLevel;
    cxDBCheckBox27: TcxDBCheckBox;
    cxDBTextEdit22: TcxDBTextEdit;
    cxDBCheckBox28: TcxDBCheckBox;
    cxDBTextEdit23: TcxDBTextEdit;
    cxGrid5: TcxGrid;
    cxGrid5DBTableView1: TcxGridDBTableView;
    cxGrid5DBTableView1Column1: TcxGridDBColumn;
    cxGrid5DBTableView1Column2: TcxGridDBColumn;
    cxGrid5DBTableView1Column3: TcxGridDBColumn;
    cxGrid5Level1: TcxGridLevel;
    dxLayoutItem1: TdxLayoutItem;
    dxLayoutControl2Item2: TdxLayoutItem;
    dxLayoutControl2Item3: TdxLayoutItem;
    dxLayoutControl2Item4: TdxLayoutItem;
    dxLayoutGroup3: TdxLayoutGroup;
    dxLayoutControl2Item5: TdxLayoutItem;
    dxLayoutControl2Item6: TdxLayoutItem;
    dxLayoutControl2Group3: TdxLayoutGroup;
    dxLayoutControl2Item9: TdxLayoutItem;
    dxLayoutControl2Item10: TdxLayoutItem;
    dxLayoutControl2Group6: TdxLayoutGroup;
    dxLayoutControl2Group7: TdxLayoutGroup;
    dxLayoutControl2Group13: TdxLayoutGroup;
    dxLayoutControl2Item18: TdxLayoutItem;
    dxLayoutControl2Group2: TdxLayoutGroup;
    dxLayoutControl2Item19: TdxLayoutItem;
    dxLayoutControl2Group4: TdxLayoutGroup;
    dxLayoutControl2Item20: TdxLayoutItem;
    dxLayoutControl2Item21: TdxLayoutItem;
    dxLayoutControl2Group15: TdxLayoutGroup;
    dxLayoutControl2Item22: TdxLayoutItem;
    dxLayoutControl2Group16: TdxLayoutGroup;
    dxLayoutControl2Item16: TdxLayoutItem;
    dxLayoutControl2Group18: TdxLayoutGroup;
    dxLayoutControl2Item24: TdxLayoutItem;
    dxLayoutControl2Group17: TdxLayoutGroup;
    dxLayoutControl2Item23: TdxLayoutItem;
    dxLayoutControl2Item25: TdxLayoutItem;
    dxLayoutControl2Group19: TdxLayoutGroup;
    dxLayoutControl2Item26: TdxLayoutItem;
    dxLayoutControl2Group20: TdxLayoutGroup;
    dxLayoutControl2Item27: TdxLayoutItem;
    dxLayoutControl2Group21: TdxLayoutGroup;
    dxLayoutControl2Group22: TdxLayoutGroup;
    dxLayoutControl2Group9: TdxLayoutGroup;
    dxLayoutControl2Item28: TdxLayoutItem;
    dxLayoutControl2Item29: TdxLayoutItem;
    dxLayoutControl2Group14: TdxLayoutGroup;
    dxLayoutControl2Group12: TdxLayoutGroup;
    dxLayoutControl2Item30: TdxLayoutItem;
    dxLayoutControl2Item31: TdxLayoutItem;
    dxLayoutControl2Group23: TdxLayoutGroup;
    dxLayoutControl2Item32: TdxLayoutItem;
    dxLayoutControl2Group24: TdxLayoutGroup;
    dxLayoutControl2Group27: TdxLayoutGroup;
    ScreenCDS: TClientDataSet;
    ScreenDS: TDataSource;
    ScreenCheckCDS: TClientDataSet;
    ScreenCheckDS: TDataSource;
    ScreenOtherCDS: TClientDataSet;
    ScreenOtherDS: TDataSource;
    ScreenCheckTypeCDS: TClientDataSet;
    ScreenCheckTypeDS: TDataSource;
    ScreenOtherListCDS: TClientDataSet;
    ScreenOtherListDS: TDataSource;
    dxLayoutControl1Group2: TdxLayoutGroup;
    CheckOvstCDS: TClientDataSet;
    CheckOvstDS: TDataSource;
    dxLayoutControl1Group1: TdxLayoutGroup;
    cxDBCheckBox13: TcxDBCheckBox;
    dxLayoutControl1Item1: TdxLayoutItem;
    cxDBTextEdit6: TcxDBTextEdit;
    dxLayoutControl1Item2: TdxLayoutItem;
    dxLayoutControl1Group4: TdxLayoutGroup;
    cxDBCheckBox14: TcxDBCheckBox;
    dxLayoutControl1Item3: TdxLayoutItem;
    cxDBCheckBox15: TcxDBCheckBox;
    dxLayoutControl1Item4: TdxLayoutItem;
    cxDBTextEdit7: TcxDBTextEdit;
    dxLayoutControl1Item5: TdxLayoutItem;
    dxLayoutControl1Group5: TdxLayoutGroup;
    cxDBTextEdit8: TcxDBTextEdit;
    dxLayoutControl1Item6: TdxLayoutItem;
    dxLayoutControl1Group6: TdxLayoutGroup;
    dxLayoutControl1Group7: TdxLayoutGroup;
    cxDBCheckBox40: TcxDBCheckBox;
    cxDBCheckBox41: TcxDBCheckBox;
    cxDBCheckBox42: TcxDBCheckBox;
    cxDBCheckBox43: TcxDBCheckBox;
    cxDBCheckBox44: TcxDBCheckBox;
    cxDBCheckBox45: TcxDBCheckBox;
    cxDBCheckBox46: TcxDBCheckBox;
    cxDBCheckBox47: TcxDBCheckBox;
    cxDBTextEdit17: TcxDBTextEdit;
    dxLayoutControl1Item27: TdxLayoutItem;
    dxLayoutControl1Item28: TdxLayoutItem;
    dxLayoutControl1Group10: TdxLayoutGroup;
    dxLayoutControl1Item29: TdxLayoutItem;
    dxLayoutControl1Item30: TdxLayoutItem;
    dxLayoutControl1Item31: TdxLayoutItem;
    dxLayoutControl1Item32: TdxLayoutItem;
    dxLayoutControl1Item33: TdxLayoutItem;
    dxLayoutControl1Group15: TdxLayoutGroup;
    dxLayoutControl1Group16: TdxLayoutGroup;
    dxLayoutControl1Group13: TdxLayoutGroup;
    dxLayoutControl1Item34: TdxLayoutItem;
    dxLayoutControl1Item35: TdxLayoutItem;
    siLangRT1: TsiLangRT;
    procedure ScreenOtherCDSBeforePost(DataSet: TDataSet);
    procedure ScreenCheckCDSBeforePost(DataSet: TDataSet);
    procedure cxGrid4DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid5DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxDBTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit15KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit16KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit4KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit22KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit23KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBDateEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit9KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCheckBox1Click(Sender: TObject);
    procedure cxDBCheckBox3Click(Sender: TObject);
    procedure cxDBCheckBox20Click(Sender: TObject);
    procedure cxDBCheckBox21Click(Sender: TObject);
    procedure cxDBCheckBox2Click(Sender: TObject);
    procedure cxDBCheckBox6Click(Sender: TObject);
    procedure cxDBCheckBox27Click(Sender: TObject);
    procedure cxDBCheckBox28Click(Sender: TObject);
    procedure cxDBCheckBox12Click(Sender: TObject);
    procedure cxDBCheckBox26Click(Sender: TObject);
    procedure ScreenCDSBeforePost(DataSet: TDataSet);
    procedure cxDBCheckBox13Click(Sender: TObject);
    procedure cxDBCheckBox15Click(Sender: TObject);
    procedure cxDBCheckBox14Click(Sender: TObject);
  private
    firstVN : string;
    FVN: String;
    FHN: string;
    FScreenID : integer;
    FProgID: integer;
    procedure SetHN(const Value: string);
    procedure SetVN(const Value: String);
    procedure SetProgID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshData;
    procedure SaveData;

    property HN : string read FHN write SetHN;
    property VN : String read FVN write SetVN;
    property ProgID : integer read FProgID write SetProgID;

  end;

implementation

{$R *.dfm}
uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit;

{ THOSxPCheckupScreenFrame }

procedure THOSxPCheckupScreenFrame.cxDBCheckBox12Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox13Click(Sender: TObject);
begin
   if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox14Click(Sender: TObject);
begin
   if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox15Click(Sender: TObject);
begin
   if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox1Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)

end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox20Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox21Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox26Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox27Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox28Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox2Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox3Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupScreenFrame.cxDBCheckBox6Click(Sender: TObject);
begin
  if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupScreenFrame.cxDBCurrencyEdit9KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBDateEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBLookupComboBox1KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBLookupComboBox2KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBLookupComboBox3KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit15KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit16KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit22KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit23KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit3KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxDBTextEdit4KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupScreenFrame.cxGrid4DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupScreenFrame.cxGrid5DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
   AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupScreenFrame.RefreshData;
begin
  ScreenOtherListCDS.Data := hosxp_getdataset('select * from ' +
    'ckup_scr_other_list_type');
  ScreenCheckTypeCDS.Data := hosxp_getdataset('select * from ' +
    'ckup_scr_other_chk_type');
end;

procedure THOSxPCheckupScreenFrame.SaveData;

begin


  if  ScreenCDS.State in [dsinsert,dsedit] then
      ScreenCDS.Post;

  if ScreenOtherCDS.State in [dsinsert, dsedit] then
      ScreenOtherCDS.Post;

  if ScreenCheckCDS.State in [dsinsert,dsedit] then
      ScreenCheckCDS.Post;

  if CheckOvstCDS.State in [dsinsert,dsedit] then
      CheckOvstCDS.Post;

  if ScreenCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(ScreenCDS,'select * from ckup_scr '+
      ' where vn =' +
        '"'+FVN+'"','','',FVN);
      ScreenCDS.MergeChangeLog;
  end;

  if CheckOvstCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(CheckOvstCDS,'select * from ckup_ovst where vn = '''+firstVN+''' '+
  ' and ckup_prog_id = '''+IntToStr(FProgID)+''' ','','',FVN);

    CheckOvstCDS.MergeChangeLog;

  end;

  if ScreenOtherCDS.ChangeCount > 0 then
  begin
      HOSxP_UpdateDelta_log(ScreenOtherCDS,'select * from ckup_scr_other '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ','','',FScreenID);
     ScreenOtherCDS.MergeChangeLog;
  end;

  if ScreenCheckCDS.ChangeCount > 0 then
  begin
      HOSxP_UpdateDelta_log(ScreenCheckCDS,'select * from ckup_scr_other_chk '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ','','',FScreenID);
     ScreenCheckCDS.MergeChangeLog;
  end;

end;

procedure THOSxPCheckupScreenFrame.ScreenCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsInsert,dsEdit] then
  begin

    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
    DataSet.FieldByName('staff').AsString   := FUserLogin;
  end;
  if CheckInputData(ScreenCDS) then
      MedicalStamp(FVN,FVN,FProgID,'checkup_service_screen');
end;

procedure THOSxPCheckupScreenFrame.ScreenCheckCDSBeforePost(DataSet: TDataSet);
begin
   if DataSet.State in [dsinsert] then
  begin
    repeat
     dataset.FieldByName('ckup_scr_other_chk_id').AsInteger :=
             GetSerialNumber('ckup_scr_other_chk_id');
    until getsqldata('select count(*) from ckup_scr_other_chk '+
          ' where ckup_scr_other_chk_id = '+IntToStr(dataset.FieldByName('ckup_scr_other_chk_id').AsInteger)+' ') = 0;
  end;

    DataSet.FieldByName('ckup_scr_id').AsInteger := FScreenID;
    DataSet.FieldByName('staff').AsString := FUserLogin;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupScreenFrame.ScreenOtherCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  repeat  dataset.FieldByName('ckup_scr_other_id').AsInteger :=
             GetSerialNumber('ckup_scr_other_id');
  until getsqldata('select count(*) from ckup_scr_other '+
        ' where ckup_scr_other_id = '''+
        IntToStr(dataset.FieldByName('ckup_scr_other_id').AsInteger)+''' ') = 0;

    DataSet.FieldByName('ckup_scr_id').AsInteger := FScreenID;
    DataSet.FieldByName('staff').AsString := FUserLogin;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupScreenFrame.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure THOSxPCheckupScreenFrame.SetProgID(const Value: integer);
begin
  FProgID := Value;
end;

procedure THOSxPCheckupScreenFrame.SetVN(const Value: String);
begin
  FVN := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  firstVN := VarToStr(getsqldata('select min(vn) from ckup_ovst '+
    ' where patient_hn = '''+FHN+''' and ckup_visit_status_type_id = 1 or ckup_visit_status_type_id = 2 '+
    ' and ckup_prog_id = '''+IntToStr(FProgID)+''' '));

  if firstVN = '' then
     firstVN := FVN;

  CheckOvstCDS.Data := hosxp_getdataset('select * from ckup_ovst where vn = '''+firstVN+''' '+
  ' and ckup_prog_id = '''+IntToStr(FProgID)+''' ');

  ScreenCDS.Data := HOSxP_GetDataSet('select * from ckup_scr where vn ="'+FVN+'" ');
  if ScreenCDS.FieldByName('ckup_scr_id').AsInteger > 0 then
  begin
     ScreenCDS.Edit;
     FScreenID := ScreenCDS.FieldByName('ckup_scr_id').AsInteger;
    

  end else
  begin

     repeat
      FScreenID := GetSerialNumber('ckup_scr_id');
     until getsqldata('select count(*) from ckup_scr '+
     ' where ckup_scr_id = '''+IntToStr(FScreenID)+''' ')=0 ;

     ScreenCDS.Append;
     ScreenCDS.FieldByName('ckup_scr_id').AsInteger := FScreenID;
     ScreenCDS.FieldByName('ckup_scr_date').AsDateTime := DB_datetime;
     ScreenCDS.FieldByName('ckup_scr_time').AsDateTime := DB_datetime;
     ScreenCDS.FieldByName('vn').AsString := FVN;

  end;

 cxDBTextEdit1.Enabled :=
    ScreenCDS.FieldByName('ckup_scr_smoke').AsString = 'Y';
 cxDBTextEdit2.Enabled :=
    ScreenCDS.FieldByName('ckup_scr_drink').AsString = 'Y';
 cxDBTextEdit3.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_exercise').AsString = 'Y';
 cxDBTextEdit4.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_nutrition').AsString = 'Y';
 cxDBTextEdit15.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_operate').AsString =  'Y';
 cxDBTextEdit22.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_food_fried').AsString = 'Y';
 cxDBTextEdit16.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_drugs').AsString =  'Y';
 cxDBTextEdit23.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_coffee').AsString =  'Y';
 cxDBLookupComboBox3.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_no_menses').AsString = 'Y';
 cxDBTextEdit21.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_hormon').AsString = 'Y';
 cxDBTextEdit6.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_admit').AsString =  'Y';
 cxDBTextEdit7.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_disabled_note').AsString = 'Y';
 cxDBTextEdit8.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_accident_note').AsString = 'Y';


   ScreenOtherCDS.Data := hosxp_getdataset('select * from ckup_scr_other '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ');

     if ScreenOtherCDS.RecordCount = 0 then
     begin
         ScreenOtherListCDS.First;
         while not ScreenOtherListCDS.Eof do
         begin
           ScreenOtherCDS.Append;
           ScreenOtherCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger :=
             ScreenOtherListCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger;
           ScreenOtherCDS.Post;
           ScreenOtherListCDS.Next;
         end;
     end;

     ScreenCheckCDS.Data := hosxp_getdataset('select * from ckup_scr_other_chk '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ');
     if ScreenCheckCDS.RecordCount = 0 then
     begin
         ScreenCheckTypeCDS.First;
         while not ScreenCheckTypeCDS.Eof do
         begin
           ScreenCheckCDS.Append;
           ScreenCheckCDS.FieldByName('ckup_scr_other_chk_type_id').AsInteger :=
             ScreenCheckTypeCDS.FieldByName('ckup_scr_other_chk_type_id').AsInteger;
           ScreenCheckCDS.Post;
           ScreenCheckTypeCDS.Next;
         end;
     end;
end;

initialization
THOSxPCheckupScreenFrame.classname;
end.
