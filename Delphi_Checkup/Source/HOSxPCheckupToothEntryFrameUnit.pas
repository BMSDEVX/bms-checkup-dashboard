unit HOSxPCheckupToothEntryFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxMemo, cxDBEdit, cxGroupBox,
  cxRadioGroup, cxTextEdit, cxCheckBox, dxLayoutControl, DB, DBClient, siComp,
  siLangRT, ApplicationLanguageModuleUnit, cxCheckListBox, cxDBCheckListBox,
  cxCurrencyEdit, Menus, cxClasses, cxCustomListBox;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupToothEntryFrame = class(TFrame)
    dxLayoutControl3: TdxLayoutControl;
    cxDBCheckBox22: TcxDBCheckBox;
    cxDBCheckBox23: TcxDBCheckBox;
    cxDBCheckBox24: TcxDBCheckBox;
    cxDBCheckBox25: TcxDBCheckBox;
    cxDBTextEdit17: TcxDBTextEdit;
    cxDBTextEdit18: TcxDBTextEdit;
    cxDBTextEdit19: TcxDBTextEdit;
    cxDBMemo3: TcxDBMemo;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl3Item11: TdxLayoutItem;
    dxLayoutControl3Item12: TdxLayoutItem;
    dxLayoutControl3Group3: TdxLayoutGroup;
    dxLayoutControl3Item13: TdxLayoutItem;
    dxLayoutControl3Item14: TdxLayoutItem;
    dxLayoutControl3Item15: TdxLayoutItem;
    dxLayoutControl3Item16: TdxLayoutItem;
    dxLayoutControl3Item17: TdxLayoutItem;
    dxLayoutControl3Group7: TdxLayoutGroup;
    dxLayoutControl3Item19: TdxLayoutItem;
    dxLayoutControl3Group15: TdxLayoutGroup;
    dxLayoutControl3Group16: TdxLayoutGroup;
    ThootCDS: TClientDataSet;
    ThootDS: TDataSource;
    dxLayoutControl3Group1: TdxLayoutGroup;
    siLangRT1: TsiLangRT;
    ToothOtherDS: TDataSource;
    ToothOtherCDS: TClientDataSet;
    cxCheckListBox1: TcxCheckListBox;
    dxLayoutControl3Item2: TdxLayoutItem;
    cxDBCheckBox1: TcxDBCheckBox;
    dxLayoutControl3Item1: TdxLayoutItem;
    cxDBCheckBox2: TcxDBCheckBox;
    dxLayoutControl3Item4: TdxLayoutItem;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    dxLayoutControl3Item5: TdxLayoutItem;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    dxLayoutControl3Item3: TdxLayoutItem;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    dxLayoutControl3Group4: TdxLayoutGroup;
    procedure ThootCDSBeforePost(DataSet: TDataSet);
    procedure cxDBCheckBox22Click(Sender: TObject);
    procedure cxDBCheckBox23Click(Sender: TObject);
    procedure cxDBCheckBox25Click(Sender: TObject);
    procedure cxDBCheckBox24Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    FProgramID: integer;
    FMedicalVisitID: integer;
    FVN: string;
    FThootID : integer;

    procedure SetMedicalVisitID(const Value: integer);
    procedure setProgramID(const Value: Integer);
    procedure setVN(const Value: string);

    { Private declarations }
  public
    { Public declarations }
    property VN :string read FVN write setVN;
    property ProgramID : Integer read FProgramID write setProgramID;
    property MedicalVisitID : integer  read FMedicalVisitID write SetMedicalVisitID;
    procedure SaveData;
    procedure DeleteData;
    procedure ReadOnly;

  end;


  var HOSxPCheckupToothEntryFrame : THOSxPCheckupToothEntryFrame;

implementation
uses HOSxPDMU , BMSCheckupDMU;
{$R *.dfm}

{ THOSxPCheckupThootEntryFrame }

procedure THOSxPCheckupToothEntryFrame.cxDBCheckBox22Click(Sender: TObject);
begin
// if TcxCheckBox(sender).Checked then
    dxLayoutControl3Group4.Enabled := TcxCheckBox(sender).Checked
 //     NextEditText(Sender,#9)
// else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupToothEntryFrame.cxDBCheckBox23Click(Sender: TObject);
begin
 if TcxCheckBox(sender).Checked then
     NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupToothEntryFrame.cxDBCheckBox24Click(Sender: TObject);
begin
 if TcxCheckBox(sender).Checked then
     NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupToothEntryFrame.cxDBCheckBox25Click(Sender: TObject);
begin
 if TcxCheckBox(sender).Checked then
     NextEditText(Sender,#9)
 else NextEditText(Sender,#9);
end;

procedure THOSxPCheckupToothEntryFrame.DeleteData;
begin
  if ThootCDS.State in [dsinsert, dsedit] then
       ThootCDS.Cancel;
  if ThootCDS.RecordCount > 0 then
      ThootCDS.Delete;
  if ThootCDS.ChangeCount > 0 then
      hosxp_updatedelta(ThootCDS.Delta,'select * from ckup_tooth '+
                ' where ckup_tooth_id = "'+IntToStr(FThootID)+'" ');

end;

procedure THOSxPCheckupToothEntryFrame.N1Click(Sender: TObject);
var tc : TClientDataSet;
   str : string;
begin
  tc := TClientDataSet.Create(nil);
  tc.Data := hosxp_getdataset('select * from ckup_tooth_other_type '+
  ' where ckup_tooth_other_type_name = ''-9-'' ');
  str := InputBox('รายการ','ชื่อรายการ','');
  if str <> '' then
  begin
     if tc.RecordCount = 0 then
     begin
        tc.Append;
        repeat
         tc.FieldByName('ckup_tooth_other_type_id').AsInteger :=
            GetSerialNumber('ckup_tooth_other_type_id');
        until getsqldata('select count(*) from ckup_tooth_other_type '+
        ' where ckup_tooth_other_type_id = '''+
        tc.FieldByName('ckup_tooth_other_type_id').AsString+''' ') = 0;
       tc.FieldByName('ckup_tooth_other_type_name').AsString := str;
       tc.Post;
     end;

     if tc.ChangeCount > 0 then
     begin
        HOSxP_UpdateDelta_log(tc,'select * from ckup_tooth_other_type '+
        ' where ckup_tooth_other_type_name ='''+str+''' ','','','');
        tc.MergeChangeLog;

       cxCheckListBox1.Items.Add.Text := tc.FieldByName('ckup_tooth_other_type_name').AsString;
       cxCheckListBox1.items.Items[cxCheckListBox1.Items.Count-1].Tag := tc.FieldByName('ckup_tooth_other_type_id').AsInteger;
     end;



  end;
end;

procedure THOSxPCheckupToothEntryFrame.ReadOnly;
var i:integer;
begin
 for i := 0 to dxLayoutControl3.ControlCount-1 do
 begin
    try
        TcxCustomTextEdit(dxLayoutControl3.Controls[i]).Properties.ReadOnly := true;
    except
    end;
 end;
end;

procedure THOSxPCheckupToothEntryFrame.SaveData;
var firstVN : string;
    i : integer;
begin
   siLangRT1.LangDispatcher :=
     ApplicationLanguageModule.ApplicationLangDispatcher;

  for i := 0 to cxCheckListBox1.Items.Count-1 do
  begin
   if ThootCDS.RecordCount = 0 then
   begin
      ToothOtherCDS.Append;
     repeat
        ToothOtherCDS.FieldByName('ckup_tooth_other_id').AsInteger := GetSerialNumber('ckup_tooth_other_id');
     until getsqldata('select count(*) from ckup_tooth_other '+
     ' where ckup_tooth_other_id = '''+
       ToothOtherCDS.FieldByName('ckup_tooth_other_id').AsString+''' ') = 0;
   end
   else begin
    ToothOtherCDS.First;
    if ToothOtherCDS.Locate('ckup_tooth_other_type_id',cxCheckListBox1.items.Items[i].Tag,[]) then
        ToothOtherCDS.Edit
    else begin
     ToothOtherCDS.Append;
     repeat
        ToothOtherCDS.FieldByName('ckup_tooth_other_id').AsInteger := GetSerialNumber('ckup_tooth_other_id');
     until getsqldata('select count(*) from ckup_tooth_other '+
     ' where ckup_tooth_other_id = '''+
       ToothOtherCDS.FieldByName('ckup_tooth_other_id').AsString+''' ') = 0;
    end;
   end;
     ToothOtherCDS.FieldByName('ckup_tooth_other_type_id').AsInteger :=  cxCheckListBox1.items.Items[i].Tag;
     ToothOtherCDS.FieldByName('ckup_tooth_id').AsInteger := FThootID;

    if cxCheckListBox1.items.Items[i].Checked then
       ToothOtherCDS.FieldByName('ckup_tooth_other_check').Asstring := 'Y'
    else ToothOtherCDS.FieldByName('ckup_tooth_other_check').Asstring := 'N';

    ToothOtherCDS.FieldByName('staff').AsString := username;
    ToothOtherCDS.FieldByName('last_update').AsDateTime := GetServerDate;

  end;

   if ToothOtherCDS.ChangeCount > 0 then
   begin
      HOSxP_UpdateDelta_log(ToothOtherCDS,'select * from ckup_tooth_other '+
     ' where ckup_tooth_id = '''+IntToStr(FThootID)+''' ','','',FThootID);
      ToothOtherCDS.MergeChangeLog;
   end;

   if ThootCDS.State in [dsinsert, dsedit] then
       ThootCDS.Post;

   if ThootCDS.ChangeCount > 0 then
   begin
       firstVN := VarToStr(getsqldata('select vn from ckup_medical_visit '+
      ' where ckup_medical_visit_id = '''+inttostr(FMedicalVisitID)+''' '));

       if CheckInputData(ThootCDS) then
           MedicalStamp(FVN,FirstVN,FProgramID,'checkup_service_tooth');

       HOSxP_UpdateDelta_log(ThootCDS,'select * from ckup_tooth '+
                ' where ckup_tooth_id = "'+IntToStr(FThootID)+'" ','','',FMedicalVisitID);
       ThootCDS.MergeChangeLog;
   end;

end;


procedure THOSxPCheckupToothEntryFrame.SetMedicalVisitID(const Value: integer);
var tc : TClientDataSet;
begin
  FMedicalVisitID := Value;

  ThootCDS.Data := hosxp_getdataset('select * from ckup_tooth '+
                ' where ckup_medical_visit_id = "'+IntToStr(FMedicalVisitID)+'" ');
  FThootID := ThootCDS.FieldByName('ckup_tooth_id').AsInteger;

  if FThootID = 0 then
  begin
    repeat
         FThootID := GetSerialNumber('ckup_tooth_id');
    until getsqldata('select count(*) from ckup_tooth '+
    ' where ckup_tooth_id = "'+IntToStr(FthootID)+'" ') = 0;

  end;
  ThootCDS.Data := hosxp_getdataset('select * from ckup_tooth '+
                ' where ckup_tooth_id = '''+IntToStr(FThootID)+''' ');

  ToothOtherCDS.Data := HOSxP_GetDataSet('select * from ckup_tooth_other '+
  ' where ckup_tooth_id = '''+IntToStr(FThootID)+''' ');

  if FThootID > 0 then
  begin
      ThootCDS.Edit;
  end
  else begin

    ThootCDS.Append;

  end;

  tc := TClientDataSet.Create(nil);
  tc.Data := hosxp_getdataset('select * from ckup_tooth_other_type');

  if ToothOtherCDS.RecordCount > 0 then
  begin
    tc.First;
    while not tc.Eof do
    begin
      ToothOtherCDS.First;
      cxCheckListBox1.Items.Add.Text := tc.FieldByName('ckup_tooth_other_type_name').AsString;
      cxCheckListBox1.items.Items[tc.RecNo-1].Tag := tc.FieldByName('ckup_tooth_other_type_id').AsInteger;
      if  ToothOtherCDS.Locate('ckup_tooth_other_type_id',
          tc.FieldByName('ckup_tooth_other_type_id').AsString,[]) then
         cxCheckListBox1.Items.Items[tc.RecNo-1].Checked :=
           ToothOtherCDS.FieldByName('ckup_tooth_other_check').AsString = 'Y';
      tc.Next;
    end;
  end else
  begin
    tc.First;
    while not tc.Eof do
    begin
      ToothOtherCDS.First;
      cxCheckListBox1.Items.Add.Text := tc.FieldByName('ckup_tooth_other_type_name').AsString;
      cxCheckListBox1.Items.Items[tc.RecNo-1].Checked := false;
       cxCheckListBox1.items.Items[tc.RecNo-1].Tag := tc.FieldByName('ckup_tooth_other_type_id').AsInteger;
      tc.Next;
    end;

  end;
  tc.Free;

  dxLayoutControl3Group4.Enabled := ThootCDS.FieldByName(
     cxDBCheckBox22.DataBinding.DataField).AsString = 'Y';

  cxDBTextEdit19.Enabled := ThootCDS.FieldByName(
     cxDBCheckBox23.DataBinding.DataField).AsString = 'Y';

  cxDBTextEdit17.Enabled := ThootCDS.FieldByName(
     cxDBCheckBox25.DataBinding.DataField).AsString = 'Y';

  cxDBTextEdit18.Enabled := ThootCDS.FieldByName(
     cxDBCheckBox24.DataBinding.DataField).AsString = 'Y';

end;

procedure THOSxPCheckupToothEntryFrame.setProgramID(const Value: Integer);
begin
  FProgramID := Value;
end;

procedure THOSxPCheckupToothEntryFrame.setVN(const Value: string);
begin
  FVN := Value;
end;

procedure THOSxPCheckupToothEntryFrame.ThootCDSBeforePost(DataSet: TDataSet);
begin

  dataset.FieldByName('ckup_tooth_id').AsInteger := FThootID;
  DataSet.FieldByName('staff').AsString := UserName;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
  if FProgramID > 0 then
    DataSet.FieldByName('ckup_prog_id').AsInteger := FProgramID;

  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;
  DataSet.FieldByName('vn').AsString := FVN;
end;

initialization
THOSxPCheckupToothEntryFrame.classname;
end.

