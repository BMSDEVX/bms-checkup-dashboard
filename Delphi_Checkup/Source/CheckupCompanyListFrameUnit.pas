unit CheckupCompanyListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvExControls, JvNavigationPane, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsDefaultPainters, cxControls,
  cxStyles,  cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxContainer, cxGroupBox, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, StdCtrls, cxButtons, ExtCtrls,  DBClient, cxPC, cxSplitter,
  cxButtonEdit, cxTextEdit, cxNavigator, cxMaskEdit, cxLabel, cxCheckBox,
  HOSxPCheckupStandardHOSxPXE4FrameUnit, siComp, siLangRT, cxGridExportLink, shellAPI,
  dxSkinsCore, dxSkinscxPCPainter, Siauto, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckupCompanyListFrame = class(THOSxPCheckupStandardHOSxPXE4Frame)
    Panel1: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    CompanyListCDS: TClientDataSet;
    CompanyListDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox7: TcxGroupBox;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Splitter1: TSplitter;
    cxGroupBox5: TcxGroupBox;
    patientCompanyCDS: TClientDataSet;
    patientCompanyDS: TDataSource;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    Panel2: TPanel;
    cxTextEdit1: TcxTextEdit;
    cxButton4: TcxButton;
    cxButton1: TcxButton;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3Column2: TcxGridDBColumn;
    cxButton5: TcxButton;
    cxLabel1: TcxLabel;
    cxCheckBox1: TcxCheckBox;
    cxLabel2: TcxLabel;
    cxButton6: TcxButton;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxButton7: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGridDBColumn6GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxCheckBox1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxButton6Click(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshPatient;
    procedure RefreshData;
  end;

var
  CheckupCompanyListFrame: TCheckupCompanyListFrame;

implementation

uses   HOSxPDMU,BMSCheckupDMU, CheckupCompanyEntryFormUnit,
  HOSxPCheckupImportDataHRFormUnit, BMSApplicationUtil;

{$R *.dfm}
var fCompanyEntryForm : TCheckupCompanyEntryForm;
    fHOSxPCheckupImportDataHRForm : THOSxPCheckupImportDataHRForm;

procedure TCheckupCompanyListFrame.cxButton1Click(Sender: TObject);
begin
 if not (CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
     or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')) then
  begin
     ShowAccessDenied;
     Exit;
  end;


   fHOSxPCheckupImportDataHRForm := THOSxPCheckupImportDataHRForm.create(nil);
 try
    fHOSxPCheckupImportDataHRForm.ShowModal;
 finally
    fHOSxPCheckupImportDataHRForm.Free;
 end;
 RefreshData;
end;

procedure TCheckupCompanyListFrame.cxButton2Click(Sender: TObject);
begin
  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
     ShowAccessDenied;
     Exit;
  end;

    fCompanyEntryForm := TCheckupCompanyEntryForm.Create(application);
  try
    fCompanyEntryForm.CompID := 0;
    fCompanyEntryForm.Showmodal;
    RefreshData;
  finally

  end;
end;

procedure TCheckupCompanyListFrame.cxButton3Click(Sender: TObject);
begin

    if CompanyListCDS.RecordCount = 0 then
        Exit;

    fCompanyEntryForm := TCheckupCompanyEntryForm.Create(application);
  try
    fCompanyEntryForm.CompID := CompanyListCDS.FieldByName(
      'ckup_comp_id').asinteger;
    fCompanyEntryForm.Showmodal;
    RefreshData;
  finally

  end;
end;

procedure TCheckupCompanyListFrame.cxButton4Click(Sender: TObject);
begin

  cxTextEdit1.Text := SearchPatientShowActive(Mouse.CursorPos.x,
  Mouse.CursorPos.y);
   patientCompanyCDS.Data := HOSxP_GetDataSet('select concat(c.ckup_patient_pname,c.ckup_patient_fname, '+
      ' ''  '',c.ckup_patient_lname)as ptname '+
      ' ,c.cid,'+AgeSQL('c.ckup_patient_birthdate')+' as age '+
      ' ,cp.ckup_comp_position_name, c.patient_hn,c.ckup_patient_comp_id '+
      ' ,c.patient_hn as hn, c.emp_id, e.emp_official_number '+
      ' from ckup_patient_comp c '+
      ' left join emp e on c.emp_id = e.emp_id'+
      ' left outer join ckup_comp_position cp on ' +
        ' cp.ckup_comp_position_id = c.ckup_comp_position_id  '+
      ' where c.patient_hn ='''+cxTextEdit1.Text+'''');
end;

procedure TCheckupCompanyListFrame.cxButton5Click(Sender: TObject);
var compcds, tc : TClientDataSet;
  fhn : string;
begin
  if not (CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
     or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')) then
  begin
     ShowAccessDenied;
     Exit;
  end;

  DoShowProgressDialog('กรุณารอสักครู... . .','กำลัง update HN ... . .');
  compcds := TClientDataSet.Create(nil);
  tc := TClientDataSet.Create(nil);
  CompanyListCDS.DisableControls;
  CompanyListCDS.First;
  while not CompanyListCDS.Eof do
  begin
     if (CompanyListCDS.RecNo mod 5) = 0 then
        Application.ProcessMessages;

     compcds.Data := hosxp_getdataset('select * from ckup_patient_comp '+
     ' where ckup_comp_id = '''+CompanyListCDS.FieldByName('ckup_comp_id').AsString+''' ');
     compcds.First;
     while not compcds.Eof do
     begin

       fhn :='';
       if length(compcds.FieldByName('patient_hn').AsString) = 0 then
        begin
           fhn := VarToStr(GetSQLData('select hn from patient where trim(cid) = '''+
              trim(compcds.FieldByName('cid').AsString)+''' '));
           if length(Trim(fhn))>0   then
           begin
             tc.Data := hosxp_getdataset('select * from ckup_patient_comp '+
             ' where cid = '''+trim(compcds.FieldByName('cid').AsString)+''' ');
              if tc.RecordCount > 0 then
              begin
                tc.Edit;
                tc.FieldByName('patient_hn').AsString :=  fhn;
                tc.FieldByName('staff').AsString := username;
                tc.FieldByName('last_update').AsDateTime := DB_datetime;
                if tc.FieldByName('emp_id').AsString <> '' then
                 tc.FieldByName('ckup_comp_id').AsInteger :=
                  getsqldata('select c.ckup_comp_id from emp e '+
                   ' inner join ckup_comp c on c.emp_dep_id = e.emp_dep_id '+
                   ' where e.emp_id = '''+tc.FieldByName('emp_id').AsString+''' ');
                if getsqldata('select count(e.emp_id) from emp e '+
                   ' where e.emp_id = '''+tc.FieldByName('emp_id').AsString+''' '+
                   ' and e.emp_status_id = 1') > 0 then
                   tc.FieldByName('ckup_patient_comp_active').AsString := 'N';
                tc.Post;
              end;

              if tc.ChangeCount > 0 then
              begin
                   hosxp_updatedelta(tc.Delta,' select * from ckup_patient_comp '+
                 ' where cid = '''+trim(compcds.FieldByName('cid').AsString)+''' ');
              end;
           end;
        end;

       compcds.Next;
     end;
     CompanyListCDS.Next;
  end;
  compcds.Free;
  tc.Free;
  CompanyListCDS.EnableControls;
  CompanyListCDS.First;

  DoHideProgressDialog;
end;

procedure TCheckupCompanyListFrame.cxButton6Click(Sender: TObject);
begin
  ExecuteRTTIFunction('HOSxPCheckupPreDataForMobileUnitListFormUnit.THOSxPCheckupPreDataForMobileUnitListForm','DoShowForm',[]);
end;

procedure TCheckupCompanyListFrame.cxButton7Click(Sender: TObject);
begin
  ExportGridToExcel('Checkup_Company.xls',cxGrid1,true,true,false,'xls');
  ShellExecute(Handle,'open','Checkup_Company.xls',nil,nil,1);
end;

procedure TCheckupCompanyListFrame.cxCheckBox1PropertiesChange(
  Sender: TObject);
begin
  RefreshPatient;
end;

procedure TCheckupCompanyListFrame.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  Atext := inttostr(ARecord.Index+1);
end;

procedure TCheckupCompanyListFrame.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  RefreshPatient;
end;

procedure TCheckupCompanyListFrame.cxGridDBColumn6GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupCompanyListFrame.cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_SPACE then
       cxButton4Click(sender);
end;

procedure TCheckupCompanyListFrame.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action :=cafree;
end;

procedure TCheckupCompanyListFrame.RefreshData;
begin
   AddButtonLogview(JvNavPanelHeader1,'"ckup_comp"','');
   CompanyListCDS.Data :=
      HOSxP_GetDataSet('select c.ckup_comp_name, c.ckup_comp_phone, c.ckup_comp_website, '+
      ' concat(c.ckup_comp_address,'' '',t.full_name)as company_address, c.ckup_comp_id, c.emp_dep_id '+
      ' from ckup_comp c '+
      ' left outer join thaiaddress t on concat(c.chwpart,c.amppart,c.tmbpart) =' +
      ' t.addressid ');
  cxButton6.Visible :=  GetHOSVariable('checkup_use_mobile_link') = 'Y';
end;

procedure TCheckupCompanyListFrame.RefreshPatient;
var cemp : integer;
  str : string;
begin
 if not CompanyListCDS.Active then
      Exit;
 if CompanyListCDS.RecordCount = 0 then
     Exit;

 if cxCheckBox1.Checked then
    str := ' '
 else
   str := ' and c.ckup_comp_id ='''+CompanyListCDS.FieldByName(
        'ckup_comp_id').AsString+''' ';

   patientCompanyCDS.Data := HOSxP_GetDataSet('select concat(c.ckup_patient_pname,c.ckup_patient_fname, '+
      ' ''  '',c.ckup_patient_lname)as ptname '+
      ' ,c.cid, '+AgeSQL('c.ckup_patient_birthdate')+' as age '+
      ' ,cp.ckup_comp_position_name, c.patient_hn,c.ckup_patient_comp_id '+
      ' ,c.patient_hn as hn, c.emp_id, e.emp_official_number '+
      ' from ckup_patient_comp c '+
      ' left outer join emp e on c.emp_id = e.emp_id '+
      ' left outer join ckup_comp_position cp on ' +
        ' cp.ckup_comp_position_id = c.ckup_comp_position_id  '+
      ' where  c.ckup_patient_comp_active = ''Y'' '+str);

 if cxCheckBox1.Checked then
    str := ' '
 else
 begin
   str := ' and emp_dep_id = '''+VarToStrDef(trim(CompanyListCDS.FieldByName('emp_dep_id').AsString),'0')+''' '+
   '  ';

   SiMain.LogDebug('*'+VarToStrDef(trim(CompanyListCDS.FieldByName('emp_dep_id').AsString),'0')+'*'); //
   if CompanyListCDS.FieldByName('emp_dep_id').IsNull then             //10.1.2018
   str := ' and emp_dep_id = 0 ';

 end;

   SiMain.LogDebug(str);    //

   cemp := StrToIntDef(VarToStr(getsqldata('select count(*) from emp '+
   ' where emp_status_id = 2 '+str)),0);

   SiMain.LogDebug(inttostr(cemp));   //

   cxLabel1.Caption := 'จำนวน '+FormatFloat('#,##0',patientCompanyCDS.RecordCount)+
        '/'+FormatFloat('#,##0',cemp);

end;
    initialization
TCheckupCompanyListFrame.classname;
end.
