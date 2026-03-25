unit CheckupCompanyEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxTextEdit, cxDBEdit, DB, DBClient, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxGroupBox, cxButtonEdit, cxCheckBox, cxNavigator,
  JvValidators, JvComponentBase, siComp, siLangRT, dxSkinscxPCPainter,
  dxDateRanges, dxScrollbarAnnotations,cxGridExportLink,ShellAPI;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckupCompanyEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    CloseButton: TcxButton;
    Savebutton: TcxButton;
    CompCDS: TClientDataSet;
    CompDS: TDataSource;
    DeleteButton: TcxButton;
    cxGroupBox5: TcxGroupBox;
    cxGroupBox6: TcxGroupBox;
    AddOfficerButton: TcxButton;
    EditOfficerButton: TcxButton;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGroupBox1: TcxGroupBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    cxLabel9: TcxLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    patientCompanyCDS: TClientDataSet;
    patientCompanyDS: TDataSource;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3Column2: TcxGridDBColumn;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    cxGridDBTableView3Column3: TcxGridDBColumn;
    cxGridDBTableView3Column4: TcxGridDBColumn;
    siLangRT1: TsiLangRT;
    cxButton1: TcxButton;
    cxButton7: TcxButton;
    cxButton2: TcxButton;
    procedure CloseButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGridDBColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure AddOfficerButtonClick(Sender: TObject);
    procedure EditOfficerButtonClick(Sender: TObject);
    procedure CompCDSBeforePost(DataSet: TDataSet);
    procedure SavebuttonClick(Sender: TObject);
    procedure cxDBLookupComboBox2PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBLookupComboBox3PropertiesEditValueChanged(Sender: TObject);
    procedure cxGridDBColumn6GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure DeleteButtonClick(Sender: TObject);
    procedure cxDBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBLookupComboBox3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit4KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit5KeyPress(Sender: TObject; var Key: Char);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    FCompID: integer;
    procedure setCompID(const Value: integer);
    procedure refreshPatient;
    { Private declarations }
  public
    { Public declarations }

    property CompID : integer read FCompID write setCompID;
  end;

var
  CheckupCompanyEntryForm: TCheckupCompanyEntryForm;

implementation

uses  HOSxPDMU,BMSCheckupDMU, ApplicationLanguageModuleUnit,
  CheckupPatientCompanyEntryFormUnit, BMSApplicationUtil,HOSxPCheckupImportExcelFormUnit;

{$R *.dfm}
var chwCode, ampCode : string;


procedure TCheckupCompanyEntryForm.CompCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.Active then
  begin
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
    DataSet.FieldByName('staff').AsString := FUserLogin;
  end;
end;

procedure TCheckupCompanyEntryForm.CloseButtonClick(Sender: TObject);
begin
  close;
end;

procedure TCheckupCompanyEntryForm.DeleteButtonClick(Sender: TObject);
var detailCDS : TClientDataSet;
begin
   if CompCDS.RecordCount = 0 then
     Exit;
  if MessageDlg('ท่านต้องการลบใช่หรือไม่ ? ',mtWarning,mbOKCancel,2) = mrCancel then
    Exit;

  detailCDS := TClientDataSet.Create(nil);
  detailCDS.Data := hosxp_getdataset('select * from ckup_patient_comp  '+
                 ' where ckup_comp_id = '''+inttostr(FCompID)+'''     ');

  if detailCDS.RecordCount > 0 then
    while not detailCDS.eof do
    begin
     detailCDS.Delete;
     detailCDS.Next;
    end;

  if detailCDS.ChangeCount > 0 then
   HOSxP_UpdateDelta(detailCDS.Delta,'select * from  ckup_patient_comp  '+
                 ' where ckup_comp_id = '''+inttostr(FCompID)+'''     ');

  detailCDS.Free;

  if CompCDS.State in [dsinsert, dsedit] then
       CompCDS.Cancel;

  if CompCDS.RecordCount > 0 then
     CompCDS.Delete;

  if CompCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta(CompCDS.Delta,'select * from ckup_comp  '+
     ' where ckup_comp_id = '''+inttostr(FCompID)+''' ');

  Close;

end;

procedure TCheckupCompanyEntryForm.SavebuttonClick(Sender: TObject);
begin
  CheckSave(JvValidators1);
  if not JvValidators1.Validate then
  begin
     //MessageDlg(BMSCheckupDM.JvValidationSummary1.Summaries.Text,mtError,[mbok],0);
     Exit;
  end;

  if CompCDS.State in [dsinsert, dsedit] then
     CompCDS.Post;

  if CompCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta_log(CompCDS,'select * from ckup_comp '+
     ' where ckup_comp_id = '''+inttostr(FCompID)+''' ','','',FCompID);

     Close;

end;

procedure TCheckupCompanyEntryForm.AddOfficerButtonClick(Sender: TObject);
var CheckupPatientCompanyEntryForm : TCheckupPatientCompanyEntryForm;
  AddHN : string;
begin
  try

    AddHN := SearchPatientShowActive(Mouse.CursorPos.X,Mouse.CursorPos.y);
    if AddHN = '' then
        Exit;
    if GetSQLData('select count(patient_hn) from ckup_patient_comp  '+
    ' where ckup_comp_id = '''+inttostr(FCompID)+'''  '+
    ' and patient_hn = '''+AddHN+'''') > 0 then
    begin
        MessageDlg('มีชื่ออยู่แล้ว !! ',mtWarning,[mbOK],MB_OK);
        Exit;
    end;

    CheckupPatientCompanyEntryForm := TCheckupPatientCompanyEntryForm.Create(
      Application);
    CheckupPatientCompanyEntryForm.hn := AddHN;

    CheckupPatientCompanyEntryForm.CompanyID := FCompID;
    CheckupPatientCompanyEntryForm.PatientCompanyID := 0;
    CheckupPatientCompanyEntryForm.ShowModal;
    refreshPatient;
  finally

  end;
end;

procedure TCheckupCompanyEntryForm.EditOfficerButtonClick(Sender: TObject);
begin
   if patientCompanyCDS.RecordCount > 0 then
   begin
    CheckupPatientCompanyEntryForm :=
        TCheckupPatientCompanyEntryForm.Create(Application);
    CheckupPatientCompanyEntryForm.CompanyID := FCompID;
    if patientCompanyCDS.FieldByName('hn').AsString = '' then
       CheckupPatientCompanyEntryForm.empid := patientCompanyCDS.FieldByName(
         'emp_id').AsInteger
    else
    CheckupPatientCompanyEntryForm.hn := patientCompanyCDS.FieldByName('hn').AsString;
    CheckupPatientCompanyEntryForm.PatientCompanyID :=
      patientCompanyCDS.FieldByName('ckup_patient_comp_id').AsInteger;
    CheckupPatientCompanyEntryForm.ShowModal;
    refreshPatient;
   end;
end;

procedure TCheckupCompanyEntryForm.cxButton1Click(Sender: TObject);
begin
   SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_comp","ckup_comp","ckup_comp_id","ckup_comp_name"',
     IntToStr(FCompID)]);
end;

procedure TCheckupCompanyEntryForm.cxButton2Click(Sender: TObject);
begin
  ExportGridToExcel('Checkup_Company_staff.xls',cxGrid4,true,true,false,'xls');
  ShellExecute(Handle,'open','Checkup_Company_staff.xls',nil,nil,1);
end;

procedure TCheckupCompanyEntryForm.cxButton7Click(Sender: TObject);
var
  FHOSxPDurableGoodImportExcelForm: THOSxPDurableGoodImportExcelForm;
begin
  FHOSxPDurableGoodImportExcelForm := THOSxPDurableGoodImportExcelForm.Create
    (Application);
  try
    FHOSxPDurableGoodImportExcelForm.ImportType := '1';
    FHOSxPDurableGoodImportExcelForm.CompID := FCompID;
    FHOSxPDurableGoodImportExcelForm.ShowModal;
  finally
    FHOSxPDurableGoodImportExcelForm.Free;
  end;

  refreshPatient;
end;

procedure TCheckupCompanyEntryForm.cxDBLookupComboBox1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxDBLookupComboBox2KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxDBLookupComboBox2PropertiesEditValueChanged(
  Sender: TObject);
begin
    chwCode := compCDS.FieldByName('chwpart').AsString;
    BMSCheckupDM.ampCDS.Close;
    BMSCheckupDM.ampCDS.Data := HOSxP_GetDataSet('select * from thaiaddress '+
                              ' where codetype = ''2'' and chwpart = '''+chwCode+
                              ''' ');
   TcxDBLookupComboBox(sender).Properties.ListSource := BMSCheckupDM.ampDS;
end;

procedure TCheckupCompanyEntryForm.cxDBLookupComboBox3KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxDBLookupComboBox3PropertiesEditValueChanged(
  Sender: TObject);
begin
  chwCode := compCDS.FieldByName('chwpart').AsString;
  ampCode := compCDS.FieldByName('amppart').AsString;
  BMSCheckupDM.tmbCDS.Close;
     BMSCheckupDM.tmbCDS.Data := HOSxP_GetDataSet('select * from thaiaddress '+
     ' where codetype  = ''3'' and chwpart = '''+chwCode+''' and amppart ='''+
     ampCode+''' ');

   TcxDBLookupComboBox(sender).Properties.ListSource := BMSCheckupDM.tmbDS;
end;

procedure TCheckupCompanyEntryForm.cxDBTextEdit3KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxDBTextEdit4KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxDBTextEdit5KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupCompanyEntryForm.cxGridDBColumn6GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := inttostr(ARecord.Index+1);
end;

procedure TCheckupCompanyEntryForm.cxGridDBColumn7PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  SearchPatientShowActive(Mouse.CursorPos.X,Mouse.CursorPos.y);
end;

procedure TCheckupCompanyEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure TCheckupCompanyEntryForm.setCompID(const Value: integer);
begin
  FCompID := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
                    or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT');
  DeleteButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','DELETE');

  AddOfficerButton.Enabled := Savebutton.Enabled;
  EditOfficerButton.Enabled := Savebutton.Enabled;

  if FCompID = 0 then
  repeat
    FCompID := GetSerialNumber('ckup_comp_id');
  until getsqldata('select count(*) from ckup_comp '+
  ' where ckup_comp_id = '''+inttostr(FCompID)+''' ') = 0;

  CompCDS.Data := HOSxP_GetDataSet('select * from ckup_comp '+
  ' where ckup_comp_id = '''+inttostr(FCompID)+''' ');

  if CompCDS.RecordCount > 0 then
     CompCDS.Edit
  else
  begin
     CompCDS.Append;
     CompCDS.FieldByName('ckup_comp_id').AsInteger := FCompID;

  end;

     refreshPatient;

end;

procedure TCheckupCompanyEntryForm.refreshPatient;
var compname: string;
begin

//   compname := CompCDS.FieldByName('ckup_comp_name').AsString;
   patientCompanyCDS.Data := HOSxP_GetDataSet(' select concat(c.ckup_patient_pname, '+
  ' c.ckup_patient_fname,''  '',c.ckup_patient_lname)as ptname '+
  ' ,c.cid, '+AgeSQL('c.ckup_patient_birthdate')+' as age '+
  ' ,c.ckup_patient_comp_active, c.emp_id, c.patient_hn as hn ' +
  ' ,cp.ckup_comp_position_name ,c.patient_hn,t.ckup_patient_comp_type_name '+
  ' ,c.ckup_patient_comp_id, e.emp_official_number '+
  ' from ckup_patient_comp c '+
  ' left outer join ckup_comp_position cp ' +
         ' on cp.ckup_comp_position_id = c.ckup_comp_position_id  '+
  ' left outer join ckup_patient_comp_type t  '+
         ' on t.ckup_patient_comp_type_id = c.ckup_patient_comp_type_id '+
  ' left outer join emp e on c.emp_id = e.emp_id '+
  ' where c.ckup_comp_id ='''+IntToStr(FcompID)+''' ');

end;
     initialization
TCheckupCompanyEntryForm.classname;
end.
