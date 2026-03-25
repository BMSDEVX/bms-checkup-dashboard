unit HOSxPCheckupCapacityLungFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  Menus, dxLayoutcxEditAdapters, dxLayoutControlAdapters, dxLayoutContainer,
  StdCtrls, cxRadioGroup, ExtCtrls, cxButtons, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, cxMemo, cxLabel, cxTextEdit, cxCurrencyEdit, dxLayoutControl,
  cxGroupBox, DB, DBClient, siComp, siLangRT, cxSplitter, cxScrollBox;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupCapacityLungFrame = class(TFrame)
    LungDS: TDataSource;
    siLangRT1: TsiLangRT;
    cxScrollBox1: TcxScrollBox;
    LungCDS: TClientDataSet;
    cxGroupBox1: TcxGroupBox;
    Panel3: TPanel;
    NormalRadio: TcxRadioButton;
    AbNormalRadio: TcxRadioButton;
    cxLabel6: TcxLabel;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxDBCurrencyEdit12: TcxDBCurrencyEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    cxLabel4: TcxLabel;
    Panel1: TPanel;
    cxGroupBox2: TcxGroupBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBMemo2: TcxDBMemo;
    cxGroupBox3: TcxGroupBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBRadioGroup2: TcxDBRadioGroup;
    cxDBCheckBox4: TcxDBCheckBox;
    cxSplitter1: TcxSplitter;
    procedure LungCDSBeforePost(DataSet: TDataSet);
    procedure NormalRadioClick(Sender: TObject);
    procedure AbNormalRadioClick(Sender: TObject);
  private
    FMedVisitID: integer;
    FProgID: integer;
    Fvn: string;
    FLungID : integer;
    procedure SetMedVisitID(const Value: integer);
    procedure SetProgID(const Value: integer);
    procedure Setvn(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property vn : string read Fvn write Setvn;
    property ProgID : integer read FProgID write SetProgID;
    property MedVisitID : integer read FMedVisitID write SetMedVisitID;
    procedure SaveData;
    procedure ReadOnly;
  end;

implementation
uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit ;
{$R *.dfm}

{ THOSxPCheckupCapacityLungFrame }

procedure THOSxPCheckupCapacityLungFrame.AbNormalRadioClick(Sender: TObject);
begin
  NormalRadio.Checked := false;
end;

procedure THOSxPCheckupCapacityLungFrame.LungCDSBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
  DataSet.FieldByName('vn').AsString := Fvn;
  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedVisitID;

  if NormalRadio.Checked then
      DataSet.FieldByName('ckup_capacity_lung_result').AsString := 'Y'
  else begin

    DataSet.FieldByName('ckup_capacity_lung_result').AsString := 'N';
  end;
end;

procedure THOSxPCheckupCapacityLungFrame.NormalRadioClick(Sender: TObject);
begin
  AbNormalRadio.Checked := false;
end;

procedure THOSxPCheckupCapacityLungFrame.ReadOnly;

begin

   LungCDS.ReadOnly := true;
end;

procedure THOSxPCheckupCapacityLungFrame.SaveData;
var firstVN : string;
begin
    if LungCDS.State in [dsinsert, dsedit] then
    begin
       LungCDS.Post;
    end;

    if LungCDS.ChangeCount > 0 then
    begin
      firstVN := VarToStr(getsqldata('select vn from ckup_medical_visit '+
      ' where ckup_medical_visit_id = '''+inttostr(FMedVisitID)+''' '));

      if CheckInputData(LungCDS) then
         MedicalStamp(FVN,firstVN,FProgID,'checkup_service_lung');

       HOSxP_UpdateDelta_log(LungCDS,'select * from ckup_capacity_lung '+
        ' where ckup_capacity_lung_id = '''+IntToStr(FLungID)+'''','','',FMedVisitID);

       LungCDS.MergeChangeLog;
    end;
end;

procedure THOSxPCheckupCapacityLungFrame.SetMedVisitID(const Value: integer);
begin
  FMedVisitID := Value;
end;

procedure THOSxPCheckupCapacityLungFrame.SetProgID(const Value: integer);
begin
  FProgID := Value;
end;

procedure THOSxPCheckupCapacityLungFrame.Setvn(const Value: string);
begin
  Fvn := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  LungCDS.Data := hosxp_getdataset('select * from ckup_capacity_lung '+
  ' where vn = '''+FVN+'''');
  if LungCDS.FieldByName('ckup_capacity_lung_id').AsInteger = 0 then
  begin
     repeat
         FLungID := GetSerialNumber('ckup_capacity_lung_id');
     until (getsqldata('select count(*) from ckup_capacity_lung '+
     ' where ckup_capacity_lung_id = '''+IntToStr(FLungID)+''' ')=0);
  end else
     FLungID := lungCDS.FieldByName('ckup_capacity_lung_id').AsInteger ;

  LungCDS.Data := hosxp_getdataset('select * from ckup_capacity_lung '+
  ' where ckup_capacity_lung_id = '''+IntToStr(FLungID)+'''' );

  if LungCDS.RecordCount > 0 then
     LungCDS.Edit
  else begin
     LungCDS.Append;
     LungCDS.FieldByName('ckup_capacity_lung_id').AsInteger := FLungID;
  end;

  NormalRadio.Checked := LungCDS.FieldByName('ckup_capacity_lung_result').AsString = 'Y';
  AbNormalRadio.Checked := LungCDS.FieldByName('ckup_capacity_lung_result').AsString = 'N';
end;
initialization
THOSxPCheckupCapacityLungFrame.classname;
end.
