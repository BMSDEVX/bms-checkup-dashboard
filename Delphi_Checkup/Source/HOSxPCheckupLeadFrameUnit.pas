unit HOSxPCheckupLeadFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  dxLayoutcxEditAdapters, dxLayoutControlAdapters, dxLayoutContainer, cxMemo,
  cxDBEdit, StdCtrls, cxRadioGroup, ExtCtrls, cxLabel, cxCurrencyEdit,
  cxTextEdit, cxCheckBox, dxLayoutControl, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, DB, DBClient, siComp,
  siLangRT, cxClasses;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupLeadFrame = class(TFrame)
    dxLayoutControl1: TdxLayoutControl;
    cxDBCheckBox13: TcxDBCheckBox;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBCheckBox14: TcxDBCheckBox;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBCheckBox15: TcxDBCheckBox;
    cxDBCheckBox16: TcxDBCheckBox;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    Panel3: TPanel;
    NormalRadio: TcxRadioButton;
    AbNormalRadio: TcxRadioButton;
    cxLabel6: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutItem2: TdxLayoutItem;
    dxLayoutControl1Item12: TdxLayoutItem;
    dxLayoutControl1Item13: TdxLayoutItem;
    dxLayoutControl1Item14: TdxLayoutItem;
    dxLayoutControl1Item15: TdxLayoutItem;
    dxLayoutControl1Item16: TdxLayoutItem;
    dxLayoutControl1Item17: TdxLayoutItem;
    dxLayoutControl1Item18: TdxLayoutItem;
    dxLayoutControl1Group3: TdxLayoutGroup;
    dxLayoutControl1Group4: TdxLayoutGroup;
    dxLayoutControl1Group5: TdxLayoutGroup;
    dxLayoutControl1Group6: TdxLayoutGroup;
    dxLayoutControl1Group7: TdxLayoutGroup;
    dxLayoutControl1Group8: TdxLayoutGroup;
    dxLayoutControl1Group9: TdxLayoutGroup;
    dxLayoutControl1Group12: TdxLayoutGroup;
    dxLayoutControl1Item20: TdxLayoutItem;
    dxLayoutControl1Group13: TdxLayoutGroup;
    dxLayoutControl1Item34: TdxLayoutItem;
    dxLayoutItem1: TdxLayoutItem;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    dxLayoutControl1Item1: TdxLayoutItem;
    LeadDS: TDataSource;
    LeadCDS: TClientDataSet;
    siLangRT1: TsiLangRT;
    procedure NormalRadioClick(Sender: TObject);
    procedure AbNormalRadioClick(Sender: TObject);
    procedure LeadCDSBeforePost(DataSet: TDataSet);
  private
    FMedVisitID: integer;
    FProgID: integer;
    FVN: string;
    FLeadID : integer;
    procedure SetMedVisitID(const Value: integer);
    procedure SetProgID(const Value: integer);
    procedure SetVN(const Value: string);
    { Private declarations }
  public
    { Public declarations }
     property  VN :string read FVN write SetVN;
    property ProgID : integer read FProgID write SetProgID;
    property MedVisitID : integer read FMedVisitID write SetMedVisitID;
    procedure SaveData;
    procedure ReadOnly;
  end;

implementation
uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit;
{$R *.dfm}

{ THOSxPCheckupLeadFrame }

procedure THOSxPCheckupLeadFrame.AbNormalRadioClick(Sender: TObject);
begin
 NormalRadio.Checked := false;
end;

procedure THOSxPCheckupLeadFrame.LeadCDSBeforePost(DataSet: TDataSet);
var firstVN : string;
begin
 firstVN := VarToStr(getsqldata('select vn from ckup_medical_visit '+
      ' where ckup_medical_visit_id = '''+inttostr(FMedVisitID)+''' '));

  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
  DataSet.FieldByName('vn').AsString := Fvn;
  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedVisitID;

  if NormalRadio.Checked then
  begin
      DataSet.FieldByName('ckup_lead_result').AsString := 'Y';
      MedicalStamp(FVN,firstVN,FProgID,'checkup_service_lung')

  end
  else if AbNormalRadio.Checked then
  begin
    DataSet.FieldByName('ckup_lead_result').AsString := 'N';
    MedicalStamp(FVN,firstVN,FProgID,'checkup_service_lung')
  end;

  if (DataSet.FieldByName('ckup_lead_result').AsString = 'Y')
   or (DataSet.FieldByName('ckup_lead_note').AsString <> '') then
      MedicalStamp(FVN,firstVN,FProgID,'checkup_service_lung');

end;

procedure THOSxPCheckupLeadFrame.NormalRadioClick(Sender: TObject);
begin
 AbNormalRadio.Checked := false;
end;

procedure THOSxPCheckupLeadFrame.ReadOnly;
var i:integer;
begin
  LeadCDS.ReadOnly := true;
end;
procedure THOSxPCheckupLeadFrame.SaveData;
begin
    if LeadCDS.State in [dsinsert, dsedit] then
       LeadCDS.Post;

    if LeadCDS.ChangeCount >0 then
    begin
     HOSxP_UpdateDelta_log(LeadCDS,'select * from ckup_lead '+
     ' where ckup_lead_id = '''+IntToStr(FLeadID)+'''','','',FMedVisitID);
     LeadCDS.MergeChangeLog;
    end;

end;

procedure THOSxPCheckupLeadFrame.SetMedVisitID(const Value: integer);
begin
  FMedVisitID := Value;
end;

procedure THOSxPCheckupLeadFrame.SetProgID(const Value: integer);
begin
  FProgID := Value;
end;

procedure THOSxPCheckupLeadFrame.SetVN(const Value: string);
begin
  FVN := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  LeadCDS.Data := hosxp_getdataset('select * from ckup_lead '+
  ' where vn = '''+FVN+''' ');

  if leadcds.FieldByName('ckup_lead_id').AsInteger = 0 then
  begin
    repeat
        FLeadID := GetSerialNumber('ckup_lead_id');
    until getsqldata('select count(*) from ckup_lead '+
    ' where ckup_lead_id = '''+IntToStr(FLeadID)+''' ')=0;
  end else
    FLeadID := LeadCDS.FieldByName('ckup_lead_id').AsInteger;

  LeadCDS.Data := hosxp_getdataset('select * from ckup_lead '+
  ' where ckup_lead_id = '''+IntToStr(FLeadID)+'''');

  if LeadCDS.RecordCount > 0 then
     LeadCDS.Edit
  else begin
     LeadCDS.Append;
     LeadCDS.FieldByName('ckup_lead_id').AsInteger := FLeadID;
  end;

   if leadcds.FieldByName('ckup_lead_result').AsString = 'Y' then
      NormalRadio.Checked  := true
   else if leadcds.FieldByName('ckup_lead_result').AsString = 'N' then
      AbNormalRadio.Checked := false;

end;
 initialization
THOSxPCheckupLeadFrame.classname;
end.
