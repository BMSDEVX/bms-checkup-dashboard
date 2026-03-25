unit CheckupPatientCompanyEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, JvExControls, JvNavigationPane, StdCtrls,
  cxButtons, ExtCtrls, cxControls, dxSkinscxPCPainter, dxLayoutControlAdapters,
  dxLayoutcxEditAdapters, cxContainer, cxEdit, cxTextEdit, dxLayoutContainer,
  dxLayoutControl, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, DB, DBClient, cxCheckBox, cxDBEdit, cxCalendar, siComp,
  siLangRT, cxClasses;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckupPatientCompanyEntryForm = class(TForm)
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton4: TcxButton;
    cxButton3: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    InformationPanel: TPanel;
    dxLayoutControl1Item3: TdxLayoutItem;
    PatientCompCDS: TClientDataSet;
    PatientCompDS: TDataSource;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    dxLayoutControl1Item4: TdxLayoutItem;
    cxDBDateEdit1: TcxDBDateEdit;
    dxLayoutControl1Item5: TdxLayoutItem;
    cxDBCheckBox1: TcxDBCheckBox;
    dxLayoutControl1Item6: TdxLayoutItem;
    dxLayoutControl1Group4: TdxLayoutGroup;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl1Item1: TdxLayoutItem;
    positionCDS: TClientDataSet;
    positionDS: TDataSource;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    dxLayoutControl1Item2: TdxLayoutItem;
    chekcupPatientTypeCDS: TClientDataSet;
    chekcupPatientTypeDS: TDataSource;
    siLangRT1: TsiLangRT;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton1Click(Sender: TObject);
    procedure PatientCompCDSBeforePost(DataSet: TDataSet);
    procedure cxButton4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    FPatientCompanyID: integer;
    FCompanyID: integer;
    FHN: string;
    FEmpId: integer;
    FCid : string;
    procedure setCompanyID(const Value: integer);
    procedure setPatientCompanyID(const Value: integer);
    procedure setFHN(const Value: string);
    procedure SetEmpId(const Value: integer);

    { Private declarations }
  public
    { Public declarations }
    saveP : boolean;
    property PatientCompanyID : integer read FPatientCompanyID write setPatientCompanyID;
    property CompanyID : integer read FCompanyID write setCompanyID;
    property HN : string read FHN write setFHN;
    property EmpId : integer read FEmpId write SetEmpId;

  end;

var
  CheckupPatientCompanyEntryForm: TCheckupPatientCompanyEntryForm;

implementation

uses  HOSxPDMU,BMSCheckupDMU, PatientInformationFormUnit, BMSApplicationUtil
,ApplicationLanguageModuleUnit;

{$R *.dfm}

{ TCheckupPatientCompanyEntryForm }

procedure TCheckupPatientCompanyEntryForm.cxButton1Click(Sender: TObject);
begin
 Close;
end;

procedure TCheckupPatientCompanyEntryForm.cxButton3Click(Sender: TObject);
begin
  if PatientCompCDS.RecordCount = 0 then
     Exit;

  if PatientCompCDS.State in [dsinsert, dsedit] then
     PatientCompCDS.cancel;
  if PatientCompCDS.RecordCount > 0 then
     PatientCompCDS.Delete;
  if PatientCompCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta_log(PatientCompCDS,'select * from ckup_patient_comp '+
                         ' where patient_hn = "'+FHN+'" ','','',FHN);
  Close;
end;

procedure TCheckupPatientCompanyEntryForm.cxButton4Click(Sender: TObject);
begin
  saveP := true;
  if PatientCompCDS.State in [dsinsert, dsedit] then
     PatientCompCDS.Post;
  if PatientCompCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta_log(PatientCompCDS,'select * from ckup_patient_comp '+
                         ' where patient_hn = "'+FHN+'" ','','',FHN);

  Close;

end;

procedure TCheckupPatientCompanyEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := cafree;
end;

procedure TCheckupPatientCompanyEntryForm.FormCreate(Sender: TObject);
begin
  positionCDS.Data := HOSxP_GetDataSet('select * from ckup_comp_position');
  chekcupPatientTypeCDS.data := HOSxP_GetDataSet('select * from ckup_patient_comp_type');
  
end;

procedure TCheckupPatientCompanyEntryForm.PatientCompCDSBeforePost(
  DataSet: TDataSet);
  var tc : TClientDataSet;
begin
 if DataSet.active then
 begin
    tc := TClientDataSet.Create(nil);
    tc.Data := hosxp_getdataset('select '+
     AgeSQL('birthday')+' as age_n,pt.* '+         //
    ' from patient pt where pt.hn = '''+FHN+''' ');

    DataSet.FieldByName('ckup_patient_pname').AsString := tc.FieldByName('pname').AsString;
    DataSet.FieldByName('ckup_patient_fname').AsString := tc.FieldByName('fname').AsString;
    DataSet.FieldByName('ckup_patient_lname').AsString := tc.FieldByName('lname').AsString;
    DataSet.FieldByName('ckup_patient_birthdate').AsDateTime := tc.FieldByName('birthday').AsDateTime;
    DataSet.FieldByName('ckup_patient_age').AsFloat := tc.FieldByName('age_n').AsFloat;

    dataset.FieldByName('ckup_comp_id').AsInteger := FCompanyID;
    DataSet.FieldByName('cid').AsString := fCID;
    if FEmpId > 0 then
      DataSet.FieldByName('emp_id').AsInteger := FEmpId;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
    DataSet.FieldByName('staff').Asstring := username;
    tc.Free;

 end;
end;

procedure TCheckupPatientCompanyEntryForm.setCompanyID(const Value: integer);
begin
  FCompanyID := Value;
end;


procedure TCheckupPatientCompanyEntryForm.SetEmpId(const Value: integer);
var xFrame : TFrame;

begin
  FEmpId := Value;
  if FEmpId = 0 then
     Exit;

  SafeLoadPackage('HOSxPHRModulePackage.bpl');
  xFrame := TFrame(ExecuteRTTIFunction('HOSxPHRDetailSubFrameUnit.THOSxPHDetailSubFrame'
   ,'Create',[InformationPanel]).AsObject);
  SetRTTIObjectProperty(xFrame,'EmpID',FEmpId);

//  xFrame.Show;
  xFrame.Parent := InformationPanel;

  FCid := VarToStr(getsqldata('select emp_cid from emp where emp_id = '''+IntToStr(FempID)+''' '));

end;

procedure TCheckupPatientCompanyEntryForm.setFHN(const Value: string);
begin
  FHN := Value;
  if FHN = '' then
      Exit;

 ExecuteRTTIFunction('PatientInformationFormUnit.TPatientInformationFrame'
   ,'DoAddFrame',[InformationPanel,FHN]);

 FCid := VarToStr(getsqldata('select cid from patient where hn = '''+FHN+''' '));
 FEmpId  := StrToIntDef(vartostr(getsqldata('select emp_id from emp where emp_cid = '''+FCid+''' ')),0);
end;

procedure TCheckupPatientCompanyEntryForm.setPatientCompanyID(
  const Value: integer);
begin

  FPatientCompanyID := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

   if FPatientCompanyID = 0 then
   repeat
     FPatientCompanyID := GetSerialNumber('ckup_patient_comp_id');
   until getsqldata('select count(*) from ckup_patient_comp '+
   ' where ckup_patient_comp_id = '''+IntToStr(FPatientCompanyID)+''' ') = 0 ;

     PatientCompCDS.Data := HOSxP_GetDataSet('select * from ckup_patient_comp '+
                         ' where ckup_patient_comp_id = "'+IntToStr(FPatientCompanyID)+'" ');

  if PatientCompCDS.RecordCount >0 then
      PatientCompCDS.Edit
  else
  begin
    PatientCompCDS.Append;
    PatientCompCDS.FieldByName('ckup_patient_comp_regdate').AsDateTime := DB_datetime;
    if FHN ='' then
      PatientCompCDS.FieldByName('patient_hn').AsString := VarToStr(getsqldata(
       ' selectt hn from patient where cid = '''+
       VarToStr(getsqldata('select emp_cid from emp where emp_id = '''+IntToStr(
         FEmpId)+''' ')+''' ')))
    else
    PatientCompCDS.FieldByName('patient_hn').AsString := FHN;
    PatientCompCDS.FieldByName('ckup_patient_comp_active').AsString := 'Y';
    PatientCompCDS.FieldByName('ckup_patient_comp_id').AsInteger := FPatientCompanyID;

  end;

end;
  initialization
TCheckupPatientCompanyEntryForm.classname;
end.
