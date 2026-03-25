unit HOSxPCheckupProjectEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxGroupBox,
  ExtCtrls, JvExControls, JvNavigationPane, Menus, StdCtrls, cxButtons,
  dxSkinscxPCPainter, dxLayoutContainer, dxLayoutControl,
  dxLayoutcxEditAdapters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxLabel, cxCurrencyEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxTextEdit, cxDBLookupComboBox, cxSpinEdit, DBClient,
  JvValidators, JvComponentBase, siComp, siLangRT, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupProjectEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    SaveButton: TcxButton;
    DeleteButton: TcxButton;
    CloseButton: TcxButton;
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl1Item1: TdxLayoutItem;
    cxDBDateEdit1: TcxDBDateEdit;
    dxLayoutControl1Item2: TdxLayoutItem;
    cxDBDateEdit2: TcxDBDateEdit;
    dxLayoutControl1Item3: TdxLayoutItem;
    dxLayoutControl1Group1: TdxLayoutGroup;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    dxLayoutControl1Item4: TdxLayoutItem;
    cxLabel1: TcxLabel;
    dxLayoutControl1Item5: TdxLayoutItem;
    dxLayoutControl1Group2: TdxLayoutGroup;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dxLayoutControl1Item6: TdxLayoutItem;
    dxLayoutControl1Group3: TdxLayoutGroup;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxDBSpinEdit1: TcxDBSpinEdit;
    dxLayoutControl1Item7: TdxLayoutItem;
    dxLayoutControl1Group5: TdxLayoutGroup;
    ProjectCDS: TClientDataSet;
    ProjectDS: TDataSource;
    ProjProgDS: TDataSource;
    ProjProgCDS: TClientDataSet;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    siLangRT1: TsiLangRT;
    cxButton1: TcxButton;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure CloseButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure cxDBTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure ProjProgCDSBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
  private
    FProjectID: integer;
    FProjectProgramID : integer ;
    procedure SetProjectID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID : integer read FProjectID write SetProjectID;

  end;

var
  HOSxPCheckupProjectEntryForm: THOSxPCheckupProjectEntryForm;

implementation

uses BMSCheckupDMU, HOSxPDMU, ApplicationLanguageModuleUnit, BMSApplicationUtil;

{$R *.dfm}

procedure THOSxPCheckupProjectEntryForm.SaveButtonClick(Sender: TObject);
begin
//  CheckSave(JvValidators1);
  if ProjectCDS.FieldByName('ckup_proj_name').IsNull then
  begin
     MessageDlg('ยังไม่มีชื่อโครงการ',mtError,[mbOK],0);
     Exit;
  end;

 if ProjectCDS.State in [dsinsert, dsedit] then
    ProjectCDS.Post;

 if ProjectCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(ProjectCDS,'select * from ckup_proj '+
                  ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ','','',FProjectID);
    ProjectCDS.MergeChangeLog;
 end;

 if ProjProgCDS.State in [dsinsert, dsedit] then
    ProjProgCDS.Post;

 if ProjProgCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(ProjProgCDS,'select * from ckup_proj_prog '+
                   ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ','','',FProjectID);
    ProjectCDS.MergeChangeLog;

 end;



 Close;
end;

procedure THOSxPCheckupProjectEntryForm.DeleteButtonClick(Sender: TObject);
begin
 if ProjectCDS.RecordCount = 0 then
    Exit;

 if MessageDlg('ท่านต้องการลบใช่หรือไม่ ?',mtWarning,mbOKCancel,0) = mrOk then
 begin
   if ProjectCDS.State in [dsedit] then
      ProjectCDS.Cancel;
   if ProjectCDS.RecordCount > 0 then
      ProjectCDS.Delete;
   if ProjectCDS.ChangeCount > 0 then
      hosxp_updatedelta(ProjectCDS.Delta,'select * from ckup_proj '+
                  ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ');

   ProjProgCDS.First;
   while not ProjProgCDS.Eof do
   begin
      ProjProgCDS.Delete;
   end;
   if ProjProgCDS.ChangeCount >0 then
     HOSxP_UpdateDelta_log(ProjProgCDS,'select * from ckup_proj_prog '+
                   ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ','','',FProjectID);

   Close;
 end;

end;

procedure THOSxPCheckupProjectEntryForm.CloseButtonClick(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupProjectEntryForm.cxButton1Click(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_proj","ckup_proj","ckup_proj_id","ckup_proj_name"',
     IntToStr(FProjectID)]);

end;

procedure THOSxPCheckupProjectEntryForm.cxDBTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupProjectEntryForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupProjectEntryForm.cxGrid1Enter(Sender: TObject);
begin
  if ProjProgCDS.State in [dsBrowse] then
     ProjProgCDS.Append;
end;

procedure THOSxPCheckupProjectEntryForm.FormCreate(Sender: TObject);
begin
  BMSCheckupDM.ProgramCDS.Data := hosxp_getdataset('select * from ckup_prog');
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;
end;

procedure THOSxPCheckupProjectEntryForm.ProjProgCDSBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  begin
    repeat
      FProjectProgramID := GetSerialNumber('ckup_proj_prog_id');
    until getsqldata('select count(*) from ckup_proj_prog '+
          ' where ckup_proj_prog_id = '''
          +IntToStr(FProjectProgramID)+'''  ') = 0 ;
    DataSet.FieldByName('ckup_proj_prog_id').AsInteger := FProjectProgramID;
  end;
  DataSet.FieldByName('ckup_proj_id').AsInteger := FProjectID;

  try
   DataSet.FieldByName('ckup_proj_prog_surplus').AsFloat :=
    getsqldata('select ckup_prog_price from ckup_prog '+
    ' where ckup_prog_id = '''+DataSet.FieldByName('ckup_prog_id').AsString+''' ') -
      ProjectCDS.FieldByName('ckup_proj_individually_price').AsFloat ;
  except
  end;
  DataSet.FieldByName('staff').AsString := FUserLogin;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;

end;

procedure THOSxPCheckupProjectEntryForm.SetProjectID(const Value: integer);
begin
  FProjectID := Value;
  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
                    or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT');
  DeleteButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','DELETE');


  if FProjectID = 0 then
  begin
    repeat
          FProjectID := GetSerialNumber('ckup_proj_id');
    until getsqldata('select count(*) from ckup_proj '+
          ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ') = 0 ;
  end;

  ProjectCDS.Data := hosxp_getdataset('select * from ckup_proj '+
                  ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ');

  if ProjectCDS.RecordCount > 0 then
     ProjectCDS.Edit
  else begin
    ProjectCDS.Append;
    ProjectCDS.FieldByName('ckup_proj_id').AsInteger := FProjectID;
    ProjectCDS.FieldByName('ckup_proj_start_date').AsDateTime := Trunc(DB_datetime);
    ProjectCDS.FieldByName('ckup_proj_end_date').AsDateTime := Trunc(DB_datetime);
    ProjectCDS.FieldByName('ckup_proj_year').AsInteger := strtoint(FormatDateTime('yyyy',
      DB_datetime))+543;

  end;

  ProjProgCDS.Data := hosxp_getdataset('select * from ckup_proj_prog '+
                   ' where ckup_proj_id = '''+IntToStr(FProjectID)+''' ');
 
end;
 initialization
THOSxPCheckupProjectEntryForm.classname;
end.
