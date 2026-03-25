unit HOSxPCheckupEyeEntryFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, dxLayoutContainer, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  dxSkinscxPCPainter, cxContainer, cxEdit, dxLayoutcxEditAdapters, cxMemo,
  cxDBEdit, cxGroupBox, cxRadioGroup, cxTextEdit, cxCheckBox, dxLayoutControl,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  DB, DBClient, cxCurrencyEdit, siComp, siLangRT, ApplicationLanguageModuleUnit,
  cxClasses;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupEyeEntryFrame = class(TFrame)
    dxLayoutControl3: TdxLayoutControl;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBCheckBox18: TcxDBCheckBox;
    cxDBTextEdit12: TcxDBTextEdit;
    cxDBTextEdit13: TcxDBTextEdit;
    cxDBMemo2: TcxDBMemo;
    cxDBCheckBox19: TcxDBCheckBox;
    cxDBRadioGroup2: TcxDBRadioGroup;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl3Item4: TdxLayoutItem;
    dxLayoutControl3Group2: TdxLayoutGroup;
    dxLayoutControl3Item5: TdxLayoutItem;
    dxLayoutControl3Item6: TdxLayoutItem;
    dxLayoutGroup2: TdxLayoutGroup;
    dxLayoutControl3Item7: TdxLayoutItem;
    dxLayoutControl3Item8: TdxLayoutItem;
    dxLayoutControl3Group6: TdxLayoutGroup;
    dxLayoutControl3Item9: TdxLayoutItem;
    dxLayoutControl3Group4: TdxLayoutGroup;
    dxLayoutControl3Group5: TdxLayoutGroup;
    dxLayoutControl3Item20: TdxLayoutItem;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    dxLayoutControl3Item1: TdxLayoutItem;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    dxLayoutControl3Item11: TdxLayoutItem;
    dxLayoutControl3Group1: TdxLayoutGroup;
    dxLayoutControl3Group3: TdxLayoutGroup;
    dxLayoutControl3Group7: TdxLayoutGroup;
    dxLayoutControl3Item25: TdxLayoutItem;
    cxDBLookupComboBox15: TcxDBLookupComboBox;
    dxLayoutControl3Group9: TdxLayoutGroup;
    dxLayoutControl3Group10: TdxLayoutGroup;
    dxLayoutControl3Item30: TdxLayoutItem;
    cxDBLookupComboBox20: TcxDBLookupComboBox;
    dxLayoutControl3Group11: TdxLayoutGroup;
    dxLayoutControl3Group13: TdxLayoutGroup;
    dxLayoutControl3Group14: TdxLayoutGroup;
    dxLayoutControl3Group16: TdxLayoutGroup;
    EyeCDS: TClientDataSet;
    EyeDS: TDataSource;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    dxLayoutControl3Item2: TdxLayoutItem;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    dxLayoutControl3Item3: TdxLayoutItem;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    dxLayoutControl3Item12: TdxLayoutItem;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    dxLayoutControl3Item13: TdxLayoutItem;
    dxLayoutControl3Group17: TdxLayoutGroup;
    dxLayoutControl3Group18: TdxLayoutGroup;
    dxLayoutControl3Group8: TdxLayoutGroup;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl3Item14: TdxLayoutItem;
    cxDBTextEdit2: TcxDBTextEdit;
    dxLayoutControl3Item15: TdxLayoutItem;
    dxLayoutControl3SeparatorItem1: TdxLayoutSeparatorItem;
    cxDBTextEdit3: TcxDBTextEdit;
    dxLayoutControl3Item16: TdxLayoutItem;
    cxDBTextEdit4: TcxDBTextEdit;
    dxLayoutControl3Item17: TdxLayoutItem;
    dxLayoutControl3SeparatorItem2: TdxLayoutSeparatorItem;
    dxLayoutControl3Group19: TdxLayoutGroup;
    dxLayoutControl3Group20: TdxLayoutGroup;
    cxDBTextEdit5: TcxDBTextEdit;
    dxLayoutControl3Item18: TdxLayoutItem;
    cxDBTextEdit6: TcxDBTextEdit;
    dxLayoutControl3Item19: TdxLayoutItem;
    cxDBTextEdit7: TcxDBTextEdit;
    dxLayoutControl3Item21: TdxLayoutItem;
    cxDBTextEdit8: TcxDBTextEdit;
    dxLayoutControl3Item22: TdxLayoutItem;
    dxLayoutControl3Group22: TdxLayoutGroup;
    dxLayoutControl3Group24: TdxLayoutGroup;
    dxLayoutControl3Group23: TdxLayoutGroup;
    dxLayoutControl3Group25: TdxLayoutGroup;
    dxLayoutControl3Group15: TdxLayoutGroup;
    dxLayoutControl3Group21: TdxLayoutGroup;
    dxLayoutControl3Group26: TdxLayoutGroup;
    dxLayoutControl3Group27: TdxLayoutGroup;
    dxLayoutControl3SeparatorItem3: TdxLayoutSeparatorItem;
    dxLayoutControl3SeparatorItem4: TdxLayoutSeparatorItem;
    dxLayoutControl3Item23: TdxLayoutItem;
    cxDBRadioGroup3: TcxDBRadioGroup;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    dxLayoutControl3Item10: TdxLayoutItem;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    dxLayoutControl3Item24: TdxLayoutItem;
    dxLayoutControl3Group12: TdxLayoutGroup;
    dxLayoutControl3Group28: TdxLayoutGroup;
    siLangRT1: TsiLangRT;
    cxDBRadioGroup4: TcxDBRadioGroup;
    dxLayoutItem1: TdxLayoutItem;
    cxDBRadioGroup5: TcxDBRadioGroup;
    dxLayoutItem2: TdxLayoutItem;
    cxDBRadioGroup6: TcxDBRadioGroup;
    dxLayoutItem3: TdxLayoutItem;
    cxDBLookupComboBox8: TcxDBLookupComboBox;
    dxLayoutItem5: TdxLayoutItem;
    cxDBTextEdit9: TcxDBTextEdit;
    dxLayoutItem6: TdxLayoutItem;
    cxDBTextEdit10: TcxDBTextEdit;
    dxLayoutItem7: TdxLayoutItem;
    cxDBTextEdit11: TcxDBTextEdit;
    dxLayoutItem8: TdxLayoutItem;
    cxDBTextEdit14: TcxDBTextEdit;
    dxLayoutItem9: TdxLayoutItem;
    cxDBLookupComboBox9: TcxDBLookupComboBox;
    dxLayoutItem10: TdxLayoutItem;
    cxDBLookupComboBox11: TcxDBLookupComboBox;
    dxLayoutItem12: TdxLayoutItem;
    dxLayoutGroup3: TdxLayoutGroup;
    dxLayoutGroup4: TdxLayoutGroup;
    dxLayoutGroup5: TdxLayoutGroup;
    dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    dxLayoutAutoCreatedGroup2: TdxLayoutAutoCreatedGroup;
    dxLayoutAutoCreatedGroup4: TdxLayoutAutoCreatedGroup;
    dxLayoutAutoCreatedGroup5: TdxLayoutAutoCreatedGroup;
    cxDBLookupComboBox7: TcxDBLookupComboBox;
    dxLayoutItem4: TdxLayoutItem;
    dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup;
    procedure EyeCDSBeforePost(DataSet: TDataSet);
    procedure cxDBLookupComboBox15KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCheckBox19Click(Sender: TObject);
    procedure cxDBCheckBox18Click(Sender: TObject);
    procedure cxDBCheckBox17Click(Sender: TObject);

  private
    FMedicalVisitID: integer;
    FProgramID: integer;
    FEyeID : integer;
    Fvn: string;

    procedure SetMedicalVisitID(const Value: integer);
    procedure SetProgramID(const Value: integer);
    procedure SetVN(const Value: string);

    { Private declarations }
  public
    { Public declarations }
    property VN : string  read Fvn write SetVN;
    property MedicalVisitID : integer read FMedicalVisitID write SetMedicalVisitID;
    property ProgramID : integer read FProgramID write SetProgramID;
    procedure SaveData;
    procedure DeleteData;
    procedure ReadOnly;
  end;
var HOSxPCheckupEyeEntryFrame : THOSxPCheckupEyeEntryFrame;
implementation

uses BMSCheckupDMU, HOSxPDMU;

{$R *.dfm}

{ THOSxPCheckupEyeEntryFrame }

procedure THOSxPCheckupEyeEntryFrame.cxDBCheckBox17Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupEyeEntryFrame.cxDBCheckBox18Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupEyeEntryFrame.cxDBCheckBox19Click(Sender: TObject);
begin
 if TcxDBCheckBox(sender).Checked then
    NextEditText(Sender,#9)
 else NextEditText(Sender,#9)
end;

procedure THOSxPCheckupEyeEntryFrame.cxDBLookupComboBox15KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupEyeEntryFrame.cxDBLookupComboBox2KeyPress(
  Sender: TObject; var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupEyeEntryFrame.DeleteData;
begin
   if EyeCDS.State in [dsInsert,dsedit] then
       EyeCDS.Cancel;
   if EyeCDS.RecordCount > 0 then
      EyeCDS.Delete;
   if EyeCDS.ChangeCount > 0 then
      hosxp_updatedelta(EyeCDS.Delta,'select * from ckup_eye where ' +
        'ckup_eye_id ="'+IntToStr(FEyeID)+'" ');
end;

procedure THOSxPCheckupEyeEntryFrame.EyeCDSBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('vn').AsString := Fvn;
  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;
  if FProgramID > 0 then
    DataSet.FieldByName('ckup_prog_id').AsInteger := FProgramID;
  DataSet.FieldByName('staff').AsString := UserName;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupEyeEntryFrame.SaveData;
var firstVN : string;
begin
   if EyeCDS.State in [dsinsert, dsedit] then
      EyeCDS.Post;

   if EyeCDS.ChangeCount > 0 then
   begin
      firstVN := VarToStr(getsqldata('select vn from ckup_medical_visit '+
      ' where ckup_medical_visit_id = '''+inttostr(FMedicalVisitID)+''' '));

      if CheckInputData(EyeCDS) then
      MedicalStamp(FVN,firstVN,FProgramID,'checkup_service_eye');

      HOSxP_UpdateDelta_log(EyeCDS,
      'select * from ckup_eye where ckup_eye_id ="'+IntToStr(FEyeID)+'" ','','',FMedicalVisitID);

      EyeCDS.MergeChangeLog;
   end;
end;

procedure THOSxPCheckupEyeEntryFrame.ReadOnly;
var i :integer;
begin
  EyeCDS.ReadOnly := true;

end;

procedure THOSxPCheckupEyeEntryFrame.SetMedicalVisitID(const Value: integer);
begin
  FMedicalVisitID := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  EyeCDS.Data := hosxp_getdataset('select * from ckup_eye '+
  ' where ckup_medical_visit_id ="'+IntToStr(FMedicalVisitID)+'" ');

  FEyeID := EyeCDS.FieldByName('ckup_eye_id').AsInteger;
  if FEyeID = 0 then
  begin
     repeat
     FEyeID := GetSerialNumber('ckup_eye_id');
    until getsqldata('select count(*) from ckup_eye where ckup_eye_id ='''+
       IntToStr(FEyeID)+''' ') = 0;
  end;
   EyeCDS.Data := hosxp_getdataset('select * from ckup_eye '+
  ' where ckup_eye_id ="'+IntToStr(FEyeID)+'" ');

  if EyeCDS.RecordCount > 0 then
  begin
     EyeCDS.Edit;
  end else
  begin

     EyeCDS.Append;
     EyeCDS.FieldByName('ckup_eye_id').AsInteger := FEyeID;
  end;

  cxDBTextEdit12.Enabled := EyeCDS.FieldByName(cxDBCheckBox19.DataBinding.DataField).AsString = 'Y';
  cxDBTextEdit13.Enabled := EyeCDS.FieldByName(cxDBCheckBox18.DataBinding.DataField).AsString = 'Y';
//  cxDBTextEdit14.Enabled := EyeCDS.FieldByName(cxDBCheckBox17.DataBinding.DataField).AsString = 'Y';
end;

procedure THOSxPCheckupEyeEntryFrame.SetProgramID(const Value: integer);
begin
  FProgramID := Value;
end;

procedure THOSxPCheckupEyeEntryFrame.SetVN(const Value: string);
begin
  Fvn := Value;
end;
 initialization
THOSxPCheckupEyeEntryFrame.classname;
end.
