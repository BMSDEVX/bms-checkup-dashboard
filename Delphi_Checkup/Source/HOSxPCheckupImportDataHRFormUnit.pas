unit HOSxPCheckupImportDataHRFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, JvExControls, JvNavigationPane, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinsDefaultPainters, StdCtrls,
  cxButtons, cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, DB, cxDBData, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxGroupBox, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxLabel, cxSpinEdit, cxCheckBox, DBClient, JvBaseDlg, JvProgressDialog,
  siComp, siLangRT, ShellAPI, cxGridExportLink, HOSxPBaseThreadUnit, ApplicationDMUnit,
  cxProgressBar, siauto, dxDateRanges, dxScrollbarAnnotations;

var fDateTimeServer : Tdatetime;
{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupImportThread = class(THOSxPBaseThread)
  private
    FSourceCDS: TClientDataSet;
    FEventEndThread: TNotifyEvent;
    fstopthread: boolean;
    FEmpDepID: integer;
    xCaption : TcxLabel;
    procedure SetSourceCDS(const Value: TClientDataSet);
    procedure ImportHR;
    procedure UpdateCheckupComp;
    function DB_datetime : Tdatetime;
    procedure SetEventEndThread(const Value: TNotifyEvent);

  protected
    procedure Execute; override;
  published
  public
    property SourceCDS : TClientDataSet read FSourceCDS write SetSourceCDS;
    property EventEndThread : TNotifyEvent read FEventEndThread write SetEventEndThread;
    property stopthread : boolean read fstopthread write fstopthread;
    property EmpDepID : integer read FEmpDepID write FEmpDepID;
  end;

  THOSxPCheckupImportDataHRForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGroupBox1: TcxGroupBox;
    cxComboBox1: TcxComboBox;
    cxComboBox3: TcxComboBox;
    cxCheckBox1: TcxCheckBox;
    cxCheckBox2: TcxCheckBox;
    cxCheckBox3: TcxCheckBox;
    cxSpinEdit1: TcxSpinEdit;
    cxLabel1: TcxLabel;
    cxSpinEdit2: TcxSpinEdit;
    cxCheckBox4: TcxCheckBox;
    cxSpinEdit3: TcxSpinEdit;
    cxButton2: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxButton3: TcxButton;
    CDS: TClientDataSet;
    DS: TDataSource;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxLabel2: TcxLabel;
    cxButton4: TcxButton;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    JvProgressDialog1: TJvProgressDialog;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    siLangRT1: TsiLangRT;
    cxProgressBar1: TcxProgressBar;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);

    procedure cxButton4Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    procedure ImportHRToCheckup;
    procedure ImportSuccess(Sender : Tobject);
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshData;
  end;

var
  HOSxPCheckupImportDataHRForm: THOSxPCheckupImportDataHRForm;

implementation

uses BMSCheckupDMU, HOSxPDMU,bmsapplicationutil , ApplicationLanguageModuleUnit;

var ImportHRthread : THOSxPCheckupImportThread;

{$R *.dfm}

procedure THOSxPCheckupImportDataHRForm.cxButton1Click(Sender: TObject);
begin

 Close;
end;


procedure THOSxPCheckupImportDataHRForm.cxButton2Click(Sender: TObject);
begin
 RefreshData;
end;

procedure THOSxPCheckupImportDataHRForm.cxButton3Click(Sender: TObject);

begin
 if not CDS.Active then
 begin

   MessageDlg('กรุณากดค้นหาก่อน ',mtError,[mbok],0);
    Exit;
 end;

 if CDS.RecordCount = 0 then
    Exit;
 cxGrid1.Visible := false;
 cxProgressBar1.Properties.Max := CDS.RecordCount;  //+20
 cxProgressBar1.Visible := true;
 cxLabel4.Visible := true;
 cxLabel5.Visible := true;
 cxLabel6.Visible := true;
 CDS.DisableControls;
 cxButton3.Enabled := false;

// DoShowWaitingDialog;

   ImportHRthread := THOSxPCheckupImportThread.Create(ApplicationDM.ZConnection);
   ImportHRthread.FreeOnTerminate := true;
   ImportHRthread.SourceCDS := CDS;
   ImportHRthread.stopthread := false;
   if cxComboBox1.Text <> '' then
    ImportHRthread.EmpDepID := getsqldata('select emp_dep_id from emp_dep '+
      ' where emp_dep_name = '''+cxComboBox1.Text+''' ');
   ImportHRthread.EventEndThread := ImportSuccess;
   ImportHRthread.Resume;

end;

procedure THOSxPCheckupImportDataHRForm.ImportHRToCheckup;
var tcDep,tcPT, tcPos, tcType : TClientDataSet;
   depID, empID, compID, posID : integer;

begin

    tcDep := TClientDataSet.Create(nil);
    tcPT := TClientDataSet.Create(nil);
    tcPos := TClientDataSet.Create(nil);
    tcType := TClientDataSet.Create(nil);

   try
    Screen.Cursor := crHourGlass;
    JvProgressDialog1.Show;

      depID := 0;
      empID := 0;
      compID := 0;

      CDS.First;
      while not CDS.Eof do
      begin
        JvProgressDialog1.Position := Trunc((CDS.RecNo*100)/CDS.RecordCount);
        Application.ProcessMessages;

        if depID <> CDS.FieldByName('emp_dep_id').AsInteger then
        begin

            depID := CDS.FieldByName('emp_dep_id').AsInteger;
            if trim(cds.FieldByName('emp_dep_name').AsString) = '' then
               depID := 999;

            tcDep.Data := hosxp_getdataset('select * from ckup_comp '+
            ' where emp_dep_id = '''+IntToStr(depID)+''' ');

            if tcDep.RecordCount = 0 then
            begin
               tcDep.Append ;
               repeat
                  tcDep.FieldByName('ckup_comp_id').AsInteger
                   := GetSerialNumber('ckup_comp_id');
               until (getsqldata('select count(*) from ckup_comp '+
               ' where ckup_comp_id ='''+tcDep.FieldByName('ckup_comp_id').AsString+''' '))=0;

              tcDep.FieldByName('emp_dep_id').AsInteger := depID;

            end
            else tcDep.edit;

            compID := tcDep.FieldByName('ckup_comp_id').AsInteger;
            if depID = 999 then
               tcDep.FieldByName('ckup_comp_name').AsString := 'ไม่ระบุเขต/ฝ่าย'
            else
            tcDep.FieldByName('ckup_comp_name').AsString := cds.FieldByName(
              'emp_dep_name').AsString;

            tcDep.FieldByName('ckup_comp_address').AsString := cds.FieldByName(
              'emp_dep_name').AsString;
            tcDep.FieldByName('last_update').AsDateTime := db_datetime;
            tcDep.FieldByName('staff').AsString := username;

            tcDep.Post;

            if tcDep.ChangeCount > 0 then
              hosxp_updatedelta(tcDep.Delta,'select * from ckup_comp '+
               ' where ckup_comp_id ='''+tcDep.FieldByName('ckup_comp_id').AsString+''' ');
            tcDep.Close;
        end;

        posid := 0;
        if trim(CDS.FieldByName('emp_position_name').AsString) <> '' then
        begin
         tcPos.Data := hosxp_getdataset('select * from ckup_comp_position '+
        ' where ckup_comp_position_name = '''+CDS.FieldByName('emp_position_name').AsString+''' ');

         if tcPos.RecordCount > 0 then
             tcPos.Edit
          else begin
             tcPos.Append;
             tcPos.FieldByName('ckup_comp_position_id').AsInteger
              := GetSerialNumber('ckup_comp_position_id');
          end;
             tcPos.FieldByName('ckup_comp_position_name').AsString :=
              CDS.FieldByName('emp_position_name').AsString;
             posID := tcPos.FieldByName('ckup_comp_position_id').AsInteger;
             tcPos.Post;

           if tcPos.ChangeCount > 0 then
             hosxp_updatedelta(tcPos.Delta,'select * from ckup_comp_position '+
              ' where ckup_comp_position_id = '''+tcPos.FieldByName('ckup_comp_position_id').AsString+'''' );
           tcPos.Close;
        end;

        if empID <> CDS.FieldByName('emp_id').AsInteger then
        begin
           empID := CDS.FieldByName('emp_id').AsInteger;
        end;
           tcPT.Data := hosxp_getdataset('select * from ckup_patient_comp '+
           ' where emp_id = '''+IntToStr(empID)+''' ');
          if tcPT.RecordCount > 0 then
            tcPT.Edit
          else begin
              tcPT.Append;
              repeat
               tcPT.FieldByName('ckup_patient_comp_id').AsInteger :=
                GetSerialNumber('ckup_patient_comp_id');
              until getsqldata('select count(*) from ckup_patient_comp '+
              ' where emp_id = '''+IntToStr(empid)+''' ') = 0;

              tcPT.FieldByName('ckup_patient_comp_regdate').AsDateTime :=
                DB_datetime;
          end;

          if not (tcPT.FieldByName('ckup_patient_comp_active').AsString = 'N') then
             tcPT.FieldByName('ckup_patient_comp_active').AsString := 'Y' ;

          if CDS.FieldByName('emp_status_id').AsInteger = 1 then
             tcPT.FieldByName('ckup_patient_comp_active').AsString := 'N';

          tcPT.FieldByName('cid').AsString := CDS.FieldByName('emp_cid').AsString;
          tcPT.FieldByName('ckup_comp_id').AsInteger := compID;
          tcPT.FieldByName('patient_hn').AsString := CDS.FieldByName('hn').AsString;
          tcPT.FieldByName('ckup_patient_pname').AsString := CDS.FieldByName('emp_prename_name').AsString;
          tcPT.FieldByName('ckup_patient_fname').AsString := CDS.FieldByName('emp_first_name').AsString;
          tcPT.FieldByName('ckup_patient_lname').AsString := CDS.FieldByName(
            'emp_last_name').AsString;
          tcPT.FieldByName('ckup_patient_age').AsFloat := CDS.FieldByName('age').AsFloat;
          tcPT.FieldByName('ckup_patient_birthdate').AsDateTime := CDS.FieldByName('emp_birthdate').AsDateTime;
          tcPT.FieldByName('last_update').AsDateTime := DB_datetime;
          tcPT.FieldByName('staff').AsString := username;
          if posID > 0 then
             tcPT.FieldByName('ckup_comp_position_id').AsInteger :=   posID;
          tcPT.FieldByName('emp_id').AsInteger := empID;
          tcPT.Post;



          if tcPT.ChangeCount > 0 then
             HOSxP_UpdateDelta_log(tcPT,'select * from ckup_patient_comp '+
           ' where emp_id = '''+IntToStr(empID)+''' ','','',Empid);
          tcPT.Close;


        CDS.Next;
      end;

   finally
     tcPT.Free;
     tcDep.free;
     tcPos.Free;
     tcType.Free;
     JvProgressDialog1.Hide;
     Screen.Cursor := crDefault;
   end;
   ShowMessage('Import Success !!');
end;

procedure THOSxPCheckupImportDataHRForm.ImportSuccess(Sender: Tobject);
begin
 try   simain.LogDebug('- ImportSuccess -');
  if not (Sender = nil) then
  begin

    if Sender.ClassNameIs('TcxLabel') then
    begin
     if TcxLabel(Sender).Tag = 0 then
        cxLabel4.Caption := TcxLabel(Sender).Caption
     else if TcxLabel(Sender).Tag = 2 then
     begin
        simain.LogDebug('ImportSuccess [Sender.Tag = 2]');
        cxLabel6.Caption := IntToStr(StrToInt(cxLabel6.Caption)+1);
     end else
     begin
       simain.LogDebug('ImportSuccess [RePosition]');
        cxProgressBar1.Properties.Max := TcxLabel(Sender).Tag ;
        cxProgressBar1.Position := 0;
     end;
    end;
  end else
  begin
    simain.LogDebug('ImportSuccess [PlusPosition]');
    cxProgressBar1.Position := cxProgressBar1.Position+1;
    cxLabel5.Caption := FormatFloat('#,##0',cxProgressBar1.Position);
  end;

  if cxProgressBar1.Position = cxProgressBar1.Properties.Max then
  begin
    cxGrid1.Visible := true;
    cxProgressBar1.Visible := false;
    CDS.EnableControls;
    cxLabel4.Visible := false;
    cxButton3.Enabled := true;
    cxLabel5.Visible := false;
    cxLabel6.Visible := false;
//    DoHideWaitingDialog;
  end;
 except
 end;
end;

procedure THOSxPCheckupImportDataHRForm.cxButton4Click(Sender: TObject);
var str : string;
begin
  str := GetTempDir+'/gridexport.xls';
  ExportGridToExcel(str,cxGrid1);
  ShellExecute(Handle,'open',pwidechar(str),nil,nil,0);
end;

procedure THOSxPCheckupImportDataHRForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupImportDataHRForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   if Assigned(ImportHRthread) then
     ImportHRthread.stopthread := true;

  Action := cafree;
end;

procedure THOSxPCheckupImportDataHRForm.FormCreate(Sender: TObject);
begin
 siLangRT1.LangDispatcher :=
   ApplicationLanguageModule.ApplicationLangDispatcher;

   cxSpinEdit3.Value := FormatDateTime('yyyy',db_datetime);
  GetListFromTableEx4(cxComboBox1.Properties.Items,
      'select emp_dep_name from emp_dep group by emp_dep_name order by emp_dep_name ');
  GetListFromTableEx4(cxComboBox3.Properties.Items,
      'select emp_segment_name from emp_segment group by emp_segment_name order by emp_segment_name ');
  cxSpinEdit1.Value := 1;
  cxSpinEdit2.Value := 100;

  fDateTimeServer := GetServerDateTime;
end;

procedure THOSxPCheckupImportDataHRForm.RefreshData;
 var sqly : string;
begin
  sqly := '';
  if cxCheckBox2.Checked then
     sqly := ' and ed.emp_dep_name = '''+cxComboBox1.Text+'''  ';

  if cxCheckBox3.Checked then
     sqly := sqly+' and ('+formatdatetime('yyyy',DB_datetime)+') - '+AgeSQL('e.emp_birthdate')+' '+
       ' between '''+vartostr(cxSpinEdit1.Value)+''' and '''+vartostr(cxSpinEdit2.Value)+''' ' ;

  if cxCheckBox1.Checked then
     sqly := sqly+' and es.emp_segment_name = '''+cxComboBox3.Text+''' ';

  CDS.Data := hosxp_getdataset('select pn.emp_prename_name,e.emp_first_name,e.emp_last_name, '+
  ' e.emp_agency_id,e.emp_hire_id, ' +
  ' e.emp_official_number,e.emp_work_begindate,e.emp_status_id,e.emp_first_name,e.emp_last_name, ' +
  ' e.emp_cid,'+AgeSQL('e.emp_birthdate')+' as age,' +   //('+formatdatetime('yyyy',DB_datetime)+') -
  ' e.emp_id,s.emp_sex_name, e.emp_official_number, ' +
  ' e.emp_tel_number,e.emp_dep_id, ' +
  ' epm.emp_position_main_name as emp_position_name , ' +
  ' ed.emp_dep_name, e.emp_birthdate, ' +
  ' pt.hn, es.emp_segment_name, et.emp_status_name '+
  ' from emp e ' +
  ' left join emp_position_work epw on  ' +
  '       epw.emp_position_work_id = e.emp_position_work_id ' +
  ' left join emp_position_main epm on  ' +
  '       epm.emp_position_main_id = e.emp_position_main_id ' +
  ' left join emp_dep ed on ed.emp_dep_id = e.emp_dep_id ' +
  ' left join emp_sex s on s.emp_sex_id = e.emp_sex_id ' +
  ' left join emp_prename pn on pn.emp_prename_id = e.emp_prename_id '+
  ' left join patient pt on trim(e.emp_cid) = trim(pt.cid) '+
  ' left join emp_segment es on e.emp_segment_id = es.emp_segment_id '+
  ' left join emp_status et on e.emp_status_id = et.emp_status_id '+
  ' where 1=1 and e.emp_status_id = 2 '+
  ' '+sqly+
  ' order by e.emp_dep_id, e.emp_id ');
  cxProgressBar1.Position := 0;
  cxLabel3.Caption := 'จำนวน '+FormatFloat('#,##0',cds.RecordCount);
end;

{ THOSxPCheckupImportThread }

function THOSxPCheckupImportThread.DB_datetime : Tdatetime;
begin
  result := fDateTimeServer;
end;

procedure THOSxPCheckupImportThread.Execute;
begin
 InitConnection;
  try
   try
    ImportHR;
    UpdateCheckupComp;
   except on e:Exception do
     SiMain.LogError('Import HR error :'+e.Message);
   end;
  finally
   simain.LogDebug('Execute 009 [nul] ');
    Synchronize(procedure begin
       feventEndthread(nil);
    end);
  end;
 DestroyConnection;
end;

procedure THOSxPCheckupImportThread.ImportHR;
var tcDep,tcPT, tcPos, tcType : TClientDataSet;
   depID, empID, compID, posID : integer;
   xSCDS : TClientDataSet;

begin
      simain.LogDebug('--  ImportHR  --');
 if not FSourceCDS.Active then
 begin
    Exit;
 end;

   xSCDS := TClientDataSet.Create(nil);
   tcDep := TClientDataSet.Create(nil);
   tcPT   := TClientDataSet.Create(nil);
   tcPos  := TClientDataSet.Create(nil);
   tcType   := TClientDataSet.Create(nil);
   xCaption := TcxLabel.Create(nil);

   xSCDS.Data := FSourceCDS.Data;
   try

      depID := 0;
      empID := 0;
      compID := 0;

      xSCDS.First;
      while not xSCDS.Eof do
      begin
        if fstopthread then
           Break;

        if depID <> xSCDS.FieldByName('emp_dep_id').AsInteger then
        begin    simain.LogDebug('ImportHR 001 [emp_dep_id]');
           xCaption.Caption := 'หน่วยงาน '+trim(xSCDS.FieldByName('emp_dep_name').AsString);
          Synchronize(procedure begin
            feventendthread(xCaption);
          end );
            depID := xSCDS.FieldByName('emp_dep_id').AsInteger;
            if trim(xSCDS.FieldByName('emp_dep_name').AsString) = '' then
               depID := 999;

            tcDep.Data := self.hosxp_getdataset('select * from ckup_comp '+
            ' where emp_dep_id = '''+IntToStr(depID)+''' ');

            if tcDep.RecordCount = 0 then
            begin
               tcDep.Append ;
               repeat
                  tcDep.FieldByName('ckup_comp_id').AsInteger
                   := self.GetSerialNumber('ckup_comp_id');
               until (getsqldata('select count(*) from ckup_comp '+
               ' where ckup_comp_id ='''+tcDep.FieldByName('ckup_comp_id').AsString+''' '))=0;

              tcDep.FieldByName('emp_dep_id').AsInteger := depID;

            end
            else tcDep.edit;


            compID := tcDep.FieldByName('ckup_comp_id').AsInteger;
            if depID = 999 then
               tcDep.FieldByName('ckup_comp_name').AsString := 'ไม่ระบุเขต/ฝ่าย'
            else
            tcDep.FieldByName('ckup_comp_name').AsString :=
                         xSCDS.FieldByName('emp_dep_name').AsString;

            tcDep.FieldByName('ckup_comp_address').AsString :=
                         xSCDS.FieldByName('emp_dep_name').AsString;
            tcDep.FieldByName('last_update').AsDateTime := self.db_datetime;
            tcDep.FieldByName('staff').AsString := username;

            tcDep.Post;

            if tcDep.ChangeCount > 0 then
              self.hosxp_updatedelta(tcDep.Delta,'select * from ckup_comp '+
               ' where ckup_comp_id ='''+tcDep.FieldByName('ckup_comp_id').AsString+''' ');
            tcDep.Close;
        end;

        posid := 0;
        if trim(xSCDS.FieldByName('emp_position_name').AsString) <> '' then
        begin
         tcPos.Data := self.hosxp_getdataset('select * from ckup_comp_position '+
        ' where ckup_comp_position_name = '''+xSCDS.FieldByName('emp_position_name').AsString+''' ');

          xCaption.Caption := 'ตำแหน่ง '+xSCDS.FieldByName('emp_position_name').AsString;
           simain.LogDebug('ImportHR 002 [emp_position_name]');
          Synchronize(procedure begin
            feventendthread(xCaption);
          end );

         if tcPos.RecordCount > 0 then
             tcPos.Edit
          else begin
             tcPos.Append;
             repeat
              tcPos.FieldByName('ckup_comp_position_id').AsInteger
              := self.GetSerialNumber('ckup_comp_position_id');
             until getsqldata('select count(ckup_comp_position_id) from ckup_comp_position '+
            ' where ckup_comp_position_id = '''+ tcPos.FieldByName('ckup_comp_position_id').Asstring+''' ') = 0;


          end;
             tcPos.FieldByName('ckup_comp_position_name').AsString :=
              xSCDS.FieldByName('emp_position_name').AsString;
             posID := tcPos.FieldByName('ckup_comp_position_id').AsInteger;
             tcPos.Post;

           if tcPos.ChangeCount > 0 then
             self.hosxp_updatedelta(tcPos.Delta,'select * from ckup_comp_position '+
              ' where ckup_comp_position_id = '''+tcPos.FieldByName('ckup_comp_position_id').AsString+'''' );
           tcPos.Close;
        end;

//        if (empID <> xSCDS.FieldByName('emp_id').AsInteger) then
//        begin
           empID := xSCDS.FieldByName('emp_id').AsInteger;
//        end;

         tcPT.Close;
         tcPT.Data := self.hosxp_getdataset('select * from ckup_patient_comp '+
           ' where emp_id = '+IntToStr(empID)+' ');

          if tcPT.RecordCount > 0 then
            tcPT.Edit
          else begin
            tcPT.Append;
            repeat
             tcPT.FieldByName('ckup_patient_comp_id').AsInteger :=
              self.GetSerialNumber('ckup_patient_comp_id');
            until getsqldata('select count(*) from ckup_patient_comp '+
            ' where ckup_patient_comp_id = '''+tcPT.FieldByName('ckup_patient_comp_id').AsString+''' ') = 0;

            tcPT.FieldByName('ckup_patient_comp_regdate').AsDateTime :=
              GetServerDate;
            simain.LogFatal('Import HR: New emp');
            xCaption.tag := 2;    simain.LogDebug('ImportHR 003 [New Emp]');
            Synchronize(procedure begin
              feventendthread(xCaption);
            end );
            xCaption.tag := 0;

          end;

          if not (tcPT.FieldByName('ckup_patient_comp_active').AsString = 'N') then
             tcPT.FieldByName('ckup_patient_comp_active').AsString := 'Y' ;

          if xSCDS.FieldByName('emp_status_id').AsInteger = 1 then
             tcPT.FieldByName('ckup_patient_comp_active').AsString := 'N';

          if xSCDS.FieldByName('emp_status_id').AsInteger = 2 then
             tcPT.FieldByName('ckup_patient_comp_active').AsString := 'Y';
     simain.LogDebug('ImportHR 004 ');  //
         xCaption.Caption := 'พนักงาน '+xSCDS.FieldByName('emp_first_name').AsString+
               ' '+xSCDS.FieldByName('emp_last_name').AsString+' : '+xSCDS.FieldByName('hn').asstring;
         Synchronize(procedure begin
            feventendthread(xCaption);
         end );


         try
          tcPT.FieldByName('ckup_comp_id').AsInteger := self.getsqldata(
                  'select ckup_comp_id from ckup_comp where emp_dep_id = '''+IntToStr(depID)+''' ');
         except
          tcPT.FieldByName('ckup_comp_id').AsInteger := compID;
         end;

         tcPT.FieldByName('cid').AsString := xSCDS.FieldByName('emp_cid').AsString;

          if xSCDS.FieldByName('hn').asstring <> '' then
              tcPT.FieldByName('patient_hn').AsString := xSCDS.FieldByName('hn').AsString;
          tcPT.FieldByName('ckup_patient_pname').AsString := xSCDS.FieldByName('emp_prename_name').AsString;
          tcPT.FieldByName('ckup_patient_fname').AsString := xSCDS.FieldByName('emp_first_name').AsString;
          tcPT.FieldByName('ckup_patient_lname').AsString := xSCDS.FieldByName(
            'emp_last_name').AsString;
          tcPT.FieldByName('ckup_patient_age').AsFloat := xSCDS.FieldByName('age').AsFloat;
          tcPT.FieldByName('ckup_patient_birthdate').AsDateTime := xSCDS.FieldByName('emp_birthdate').AsDateTime;
          tcPT.FieldByName('last_update').AsDateTime := self.DB_datetime;
          tcPT.FieldByName('staff').AsString := username;
          tcPT.FieldByName('ckup_patient_comp_type_id').AsInteger := 1;

          if posID > 0 then
             tcPT.FieldByName('ckup_comp_position_id').AsInteger :=   posID;

          tcPT.FieldByName('emp_id').AsInteger := empID;

          tcPT.Post;

          if xSCDS.FieldByName('hn').AsString = '' then
             SiMain.LogFatal('Checkup Post pt_comp new emp :'+
            tcPT.FieldByName('emp_id').AsString);

          if tcPT.ChangeCount > 0 then
          begin
             self.HOSxP_UpdateDelta(tcPT.Delta,'select * from ckup_patient_comp '+
           ' where ckup_patient_comp_id = '''+
              tcPT.FieldByName('ckup_patient_comp_id').AsString+''' ');
            simain.LogDebug('ImportHR 005 [nul]');
             Synchronize(procedure begin
              feventEndthread(nil);
             end);   SiMain.LogSeparator;
          end;


          xSCDS.Next;

         
      end;


   finally
    tcPT.Free;
    tcDep.free;
    tcPos.Free;
    tcType.Free;
    xSCDS.Free;
    xCaption.Free;
   end;

end;


procedure THOSxPCheckupImportThread.SetEventEndThread(
  const Value: TNotifyEvent);
begin
  FEventEndThread := Value;
end;

procedure THOSxPCheckupImportThread.SetSourceCDS(const Value: TClientDataSet);
begin
  FSourceCDS := Value;
end;

procedure THOSxPCheckupImportThread.UpdateCheckupComp;
var xCDS : TClientDataSet;
  xlabel : TcxLabel;
  str : string;
begin     simain.LogDebug('-- UpdateCheckupComp --');
 if FEmpDepID > 0 then
    str := ' and emp_dep_id = '''+IntToStr(FEmpDepID)+''' '
 else  str := ' ';

 xCDS := TClientDataSet.Create(nil);
 xCDS.Data := self.HOSxP_GetDataset('select pc.* from ckup_patient_comp pc '+
 ' inner join ckup_comp cc on pc.ckup_comp_id = cc.ckup_comp_id '+
 ' where pc.emp_id is not null '+
  str +
 ' and pc.emp_id not in ('+          // not
 '  select emp_id from emp '+
 '  where emp_status_id = 2 '+
 str+
 ' ) ');
  xlabel := TcxLabel.Create(nil);
  xlabel.Tag := xCDS.RecordCount;
      simain.LogDebug('UpdateCheckupComp [ xCDS.Recordcount = ]'+IntToStr(xCDS.RecordCount));  simain.LogDebug('UpdateCheckupComp 006');
 Synchronize(procedure begin
      feventEndthread(xlabel);
 end);
 xlabel.Tag := 0;
 xlabel.Caption := ' Transfer Company ';   simain.LogDebug('UpdateCheckupComp 007 ');
 Synchronize(procedure begin
      feventEndthread(xlabel);
 end);

  xCDS.First;
 while not xCDS.Eof do
 begin
  xCDS.Edit;

  if getsqldata('select count(*) from emp '+
  ' where emp_id = '''+xCDS.FieldByName('emp_id').AsString+''' '+
  ' and emp_status_id = 1 ') > 0 then
     xCDS.FieldByName('ckup_patient_comp_active').AsString := 'N';

  if FEmpDepID > 0 then
   xCDS.FieldByName('ckup_comp_id').AsInteger := getsqldata('select ckup_comp_id from ckup_comp '+
    ' where emp_dep_id = '''+IntToStr(FEmpDepID)+''' ') ;

  xCDS.Post;
  xCDS.Next;

                simain.LogDebug('UpdateCheckupComp 008 [nul] ');
   Synchronize(procedure begin
      feventEndthread(nil);
   end);
 end;

 if xCDS.ChangeCount > 0 then
 begin
    self.HOSxP_UpdateDelta(xCDS.Delta,'select * from ckup_patient_comp limit 0');
 end;

 xlabel.Free;

 xCDS.Free;
end;
initialization
THOSxPCheckupImportThread.classname;
end.
