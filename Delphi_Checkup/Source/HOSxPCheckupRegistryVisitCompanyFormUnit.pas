unit HOSxPCheckupRegistryVisitCompanyFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit, cxLabel,
  JvExControls, JvNavigationPane, StdCtrls, cxButtons, ExtCtrls, cxGroupBox,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxCalendar, DBClient, cxCheckBox, inifiles, cxPC, cxSpinEdit, cxTimeEdit,
  cxCheckComboBox, BMSApplicationUtil, ComCtrls, dxCore, cxDateUtils,
  cxNavigator, Printers, rtti, JvValidators, JvComponentBase, cxSplitter,
  siComp, siLangRT, JvFormPlacement ,SiAuto, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupRegistryVisitCompanyForm = class(TForm)
    Panel1: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxLabel2: TcxLabel;
    ProgramCDS: TClientDataSet;
    ProgramDS: TDataSource;
    CompanyCDS: TClientDataSet;
    CompanyDS: TDataSource;
    PreVisitCDS: TClientDataSet;
    PreVisitDS: TDataSource;
    VisitListCDS: TClientDataSet;
    VisitListDS: TDataSource;
    PatientCompCDS: TClientDataSet;
    PatientCompDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    cxLookupComboBox2: TcxLookupComboBox;
    cxLabel3: TcxLabel;
    cxDateEdit1: TcxDateEdit;
    cxLabel6: TcxLabel;
    cxLabel8: TcxLabel;
    cxLookupComboBox5: TcxLookupComboBox;
    cxTimeEdit1: TcxTimeEdit;
    cxLabel5: TcxLabel;
    cxGroupBox2: TcxGroupBox;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid3: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1Column1: TcxGridDBColumn;
    cxGrid3DBTableView1Column6: TcxGridDBColumn;
    cxGrid3DBTableView1Column2: TcxGridDBColumn;
    cxGrid3DBTableView1Column5: TcxGridDBColumn;
    cxGrid3DBTableView1Column3: TcxGridDBColumn;
    cxGrid3DBTableView1Column4: TcxGridDBColumn;
    cxGrid3DBTableView1Column7: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    cxGroupBox3: TcxGroupBox;
    cxGrid4: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Splitter1: TSplitter;
    cxLookupComboBox7: TcxLookupComboBox;
    cxLabel10: TcxLabel;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxLookupComboBox8: TcxLookupComboBox;
    cxLabel11: TcxLabel;
    cxGrid2DBTableView1Column4: TcxGridDBColumn;
    ProgramDetailCDS: TClientDataSet;
    ProgramDetailDS: TDataSource;
    Panel2: TPanel;
    cxButton2: TcxButton;
    DoctorCDS: TClientDataSet;
    doctorDS: TDataSource;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxLabel4: TcxLabel;
    cxLookupComboBox3: TcxLookupComboBox;
    cxButton1: TcxButton;
    cxGroupBox4: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    cxLookupComboBox4: TcxLookupComboBox;
    cxLabel7: TcxLabel;
    cxLookupComboBox6: TcxLookupComboBox;
    cxLabel9: TcxLabel;
    cxGrid3DBTableView1Column8: TcxGridDBColumn;
    cxLookupComboBox10: TcxLookupComboBox;
    cxLabel13: TcxLabel;
    cxSpinEdit1: TcxSpinEdit;
    cxLabel14: TcxLabel;
    ageCheckbox: TcxCheckBox;
    cxSpinEdit2: TcxSpinEdit;
    cxLabel12: TcxLabel;
    sexCDS: TClientDataSet;
    sexDS: TDataSource;
    cxGroupBox5: TcxGroupBox;
    cxComboBox1: TcxComboBox;
    cxLabel15: TcxLabel;
    LabPrintCheck: TcxCheckBox;
    XrayPrintCheck: TcxCheckBox;
    cxGrid3DBTableView1Column9: TcxGridDBColumn;
    cxGrid3DBTableView1Column10: TcxGridDBColumn;
    cxButton3: TcxButton;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator2: TJvRequiredFieldValidator;
    JvRequiredFieldValidator3: TJvRequiredFieldValidator;
    JvRequiredFieldValidator4: TJvRequiredFieldValidator;
    cxButton4: TcxButton;
    ovstCDS: TClientDataSet;
    ovstDS: TDataSource;
    cxCheckBox1: TcxCheckBox;
    cxSplitter1: TcxSplitter;
    siLangRT1: TsiLangRT;
    cxButton5: TcxButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    Timer1: TTimer;
    cxLabel16: TcxLabel;
    empPositionComBo: TcxLookupComboBox;
    cxGrid3DBTableView1Column11: TcxGridDBColumn;
    cxButton6: TcxButton;
    cxGrid3DBTableView1Column12: TcxGridDBColumn;
    JvFormStorage1: TJvFormStorage;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    checkOutComp: TcxCheckBox;
    cxLookupComboBox9: TcxLookupComboBox;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    checkPttypePT: TcxCheckBox;
    cxCheckBox2: TcxCheckBox;
    cxLookupComboBox11: TcxLookupComboBox;
    cxLabel17: TcxLabel;
    cxLookupComboBox12: TcxLookupComboBox;
    cxLabel18: TcxLabel;
    CompanyContactCDS: TClientDataSet;
    CompanyContactDS: TDataSource;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure PreVisitCDSBeforePost(DataSet: TDataSet);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid3DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxLookupComboBox7PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox8PropertiesChange(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxSpinEdit2PropertiesChange(Sender: TObject);
    procedure cxSpinEdit1PropertiesChange(Sender: TObject);
    procedure cxGrid3DBTableView1Column7PropertiesChange(Sender: TObject);
    procedure cxGrid3DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxSplitter1AfterOpen(Sender: TObject);
    procedure cxSplitter1AfterClose(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure checkOutCompClick(Sender: TObject);
    procedure cxLookupComboBox1PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox4PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox6PropertiesChange(Sender: TObject);
    procedure empPositionComBoPropertiesChange(Sender: TObject);
    procedure cxLookupComboBox10PropertiesChange(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure cxLookupComboBox5PropertiesInitPopup(Sender: TObject);
    procedure cxLookupComboBox5PropertiesCloseUp(Sender: TObject);
    procedure cxLookupComboBox5PropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure RefreshPatient;
  public
    { Public declarations }

    procedure RefreshData;
  end;

var
  HOSxPCheckupRegistryVisitCompanyForm: THOSxPCheckupRegistryVisitCompanyForm;

implementation

uses HOSxPDMU,BMSCheckupDMU, HOSxPCheckupDocumentPrintFormUnit, ApplicationLanguageModuleUnit,
  HOSxPCheckupCheckLabXrayOrderListFormUnit, HOSxPCheckupThreadUnit,
  HOSxPCheckupPreDataForMobileUnitListFormUnit ,BMSApplicationConstUnit;

{$R *.dfm}
var FcompID, FPositionID, FPtCompTypeID : string;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxButton2Click(Sender: TObject);
var
    FHN, FVN, ProgIcode, pttypeCode,doctor, vstdate, err ,cklab ,ckxray : String;
    serviceT, i, projectID, progID ,ckupOvstID ,CkServiceT: integer;
    oappCDS, CheckupOvstCDS : TClientDataSet;
    ar:TValueArray;

function checkPackageDupp(xProgId : integer) : boolean;
begin
 result := false;
 if getsqldata('select count(*) from ckup_ovst '+
           ' where patient_hn = '''+PatientCompCDS.FieldByName('patient_hn').AsString+''' '+
           ' and ckup_prog_id = '''+IntToStr(xProgID)+''' '+
           ' and ckup_report_result_date is null '+
           ' or cast(ckup_report_result_date as char) = '''' ') = 0 then    //*11.1.2018  //18.5.2018
  begin
       result := true;
  end else
  begin
     if MessageDlg(PatientCompCDS.FieldByName('ptname').AsString+
     ' มี Package อยู่แล้ว ต้องการสั่งใหม่หรือไม่ ? '
     ,mtWarning,mbOKCancel,0) = mrok then
       result := true
     else result := false;
  end;

end;
begin
  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
      ShowAccessDenied;
      abort;

  end;

   Application.ProcessMessages;

   err := '';
   PatientCompCDS.DisableControls;
  // oappCDS := TClientDataSet.Create(nil);
    if cxDateEdit1.Text = '' then
    begin
       MessageDlg('กรุณาเลือกวันที่ตรวจ !! ',mtError,[mbOK],MB_OK);
      Exit;

    end;

    if cxLookupComboBox8.Text = '' then
    begin
       err := 'กรุณาเลือกแพ็คเกจ !! ';

    end;

    if cxLookupComboBox1.Text = '' then
    begin
       err := err+#13+ 'กรุณาเลือกหน่วยงาน !! ';
    end;

    if (cxLookupComboBox5.text = '') and (not checkPttypePT.Checked)  then  ////2018.12.24
    begin
      err := err+#13+'กรุณาเลือกสิทธิกการรักษา !!';
    end;


    if not (err = '') then
    begin
        MessageDlg(err,mtError,[
          mbOK],0);
        Exit;
    end;

    screen.Cursor := crHourGlass;
    DoShowProgressDialog('กรุณารอสักครู่','กำลังบันทึกข้อมูล.. . .');
      try
       progID := getsqlData('select ckup_prog_id from ckup_prog '+
        ' where ckup_prog_name = '''+cxLookupComboBox8.Text+''' ');

       ProgIcode := vartostr(getsqlData('select ckup_prog_icode from ckup_prog '+
        ' where ckup_prog_name = '''+cxLookupComboBox8.Text+''' '));

      except progID :=0 ;
      end;


//      try
//       serviceT := GetSQLData('select ckup_service_type_id from ckup_service_type '+
//               ' where ckup_service_type_name ='''+cxLookupComboBox2.Text+''' ');
//
//      except serviceT :=0;
//      end;
      serviceT := StrToInt(cxLookupComboBox2.EditValue);
      CkServiceT := StrToInt(cxLookupComboBox11.EditValue); //*11.1.2018

     if not checkPttypePT.Checked then
     begin
         pttypeCode := vartostr(
                 GetSQLData('select pttype from pttype '+
                 ' where name = '''+cxLookupComboBox5.Text+''' '));
     end;

      doctor := VarToStr(getsqldata('select code from doctor '+
      ' where name = '''+cxLookupComboBox3.Text+''' '));

      if cxLookupComboBox7.Text ='' then
         projectID := 0
      else
       projectID := getsqldata('select ckup_proj_id from ckup_proj '+
                ' where ckup_proj_name = '''+cxLookupComboBox7.Text+''' ');

    vstdate := FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date);
 SiMain.LogWarning('PatientCompCDS.First');        //
    PatientCompCDS.First;
    while not PatientCompCDS.eof do
    begin
       if PatientCompCDS.FieldByName('pcheck').AsString = 'Y' then
       begin
           FHN := PatientCompCDS.FieldByName('patient_hn').AsString;

             if pttypeCode = '' then //2018.12.24
           begin
             pttypeCode := VarToStr(
                getsqldata('select pttype from patient_pttype '+
                ' where hn = '''+
                PatientCompCDS.FieldByName('patient_hn').AsString+''' '));
           end;

          if not checkPackageDupp(progID) then
          begin

              PatientCompCDS.Next;
              Continue;
          end;

           SiMain.LogWarning('START getNewVn');        //
             FVN :=  getNewVn(cxDateEdit1.Date+cxTimeEdit1.Time,fhn);
             vnLock(FVN);
             VisitToHOSxP(FVN,FHN,pttypeCode,cxDateEdit1.Date+cxTimeEdit1.Time,serviceT,0);
             vnUnLock(FVN);
             MedicalStamp(FVN,FVN,progID,'Active');
           SiMain.LogWarning('END getNewVn');        //
           
               CheckupOvstCDS := TClientDataSet.Create(nil);

               CheckupOvstCDS.Data := hosxp_getdataset('select * from ckup_ovst '+
               ' where vn = '''+FVN+'''  '+
               ' and ckup_prog_id = '''+IntToStr(ProgID)+''' ');

              if CheckupOvstCDS.RecordCount = 0 then
              begin
                  CheckupOvstCDS.Append;
                repeat
                  CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger := GetSerialNumber('ckup_ovst_id');
                until GetSQLData('select count(*) from ckup_ovst '+
                ' where ckup_ovst_id = '''+CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString+''' ') = 0;
              end else
              begin
                  CheckupOvstCDS.Edit;
              end;
            SiMain.LogWarning('CheckupOvstCDS');        //
              CheckupOvstCDS.FieldByName('vn').AsString := FVN;
              CheckupOvstCDS.FieldByName('patient_hn').AsString := FHN;
              CheckupOvstCDS.FieldByName('vstdate').AsDateTime := GetSQLData('select vstdate from ovst where vn = '''+FVN+''' ');
              CheckupOvstCDS.FieldByName('ckup_prog_id').Asinteger := progid;
              CheckupOvstCDS.FieldByName('ckup_service_type_id').AsInteger := CkServiceT; //*11.1.2018
              CheckupOvstCDS.FieldByName('staff').AsString := UserName;
              CheckupOvstCDS.FieldByName('last_update').AsDateTime := DB_datetime;
              CheckupOvstCDS.FieldByName('pttype').AsString := pttypeCode;
//              CheckupOvstCDS.FieldByName('ckup_pre_visit_doctor').AsString := doctor;  //*add doctor
              CheckupOvstCDS.FieldByName('ckup_patient_comp_id').AsInteger := PatientCompCDS.FieldByName('ckup_patient_comp_id').AsInteger;  //*add id pt_comp 2018.1.12

              if projectID > 0 then
                 CheckupOvstCDS.FieldByName('ckup_proj_id').AsInteger := projectID;

              CheckupOvstCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;

              if CheckupOvstCDS.State in [dsedit,dsinsert] then
                 CheckupOvstCDS.Post;

              if CheckupOvstCDS.ChangeCount > 0 then
              begin
                 SiMain.LogWarning('HOSxP_UpdateDelta_log');        //
                 HOSxP_UpdateDelta_log(CheckupOvstCDS,'select * from ckup_ovst '+
               ' where vn = '''+FVN+''' ','','',FVN);

                 CheckupOvstCDS.MergeChangeLog;
              end;

           SiMain.LogWarning('ckup_ovst_id ==> '+IntToStr(CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger));   //
           ckupOvstID := CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger;

            try
              CheckupOvstCDS.Free;
              if FCheckLab or FCheckXRay then
                begin
                //  ERROR     24.05.2017
                  THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(FVN,FHN,ProgIcode,'Ckup',ckupOvstID)
//                THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(FVN,FHN,ProgIcode,
//                  CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger)
                end
                 else begin

                    cklab := '';
                    ckxray := '';

                     if GetSQLData('select count(*) from ckup_prog p '+
                        ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id  '+
                        ' where '+
                        ' d.ckup_prog_detail_type_id in(2,3) '+
                        ' and p.ckup_prog_active = ''Y'' '+
                        ' and p.ckup_prog_id = ''' + IntToStr(progID) + ''' ') > 0 then
                      begin
                          SiMain.LogDebug('cklab := Y');
                          cklab := 'Y'
                      end;

                     if GetSQLData('select count(*) from ckup_prog p '+
                        ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id  '+
                        ' where '+
                        ' d.ckup_prog_detail_type_id in(4) '+
                        ' and p.ckup_prog_active = ''Y'' '+
                        ' and p.ckup_prog_id = ''' + IntToStr(progID) + ''' ') > 0 then
                      begin
                          SiMain.LogDebug('ckxray := Y');
                          ckxray := 'Y'
                      end;

                      if (cklab = 'Y') and (ckxray = 'Y') then
                          begin
                              SiMain.LogDebug('Thread ==> cklab := Y // ckxray := Y');
                               OrderLabXRayThread(FVN,FHN,ProgIcode,PatientCompCDS.FieldByName('lab').AsString = 'Y',
                               PatientCompCDS.FieldByName('xray').AsString = 'Y','',false,false,ckupOvstID);  // 2018.9.11 fix order ล่วงหน้า
                          end else if cklab = 'Y' then
                          begin
                            SiMain.LogDebug('Thread ==> cklab := Y');
                               OrderLabXRayThread(FVN,FHN,ProgIcode,PatientCompCDS.FieldByName('lab').AsString = 'Y',
                               PatientCompCDS.FieldByName('xray').AsString = 'N','',false,false,ckupOvstID);  // 2018.9.11 fix order ล่วงหน้า
                          end else if ckxray = 'Y' then
                          begin
                            SiMain.LogDebug('Thread ==> ckxray := Y');
                                OrderLabXRayThread(FVN,FHN,ProgIcode,PatientCompCDS.FieldByName('lab').AsString = 'N',
                                PatientCompCDS.FieldByName('xray').AsString = 'Y');
                          end else
                          begin
                              SiMain.LogDebug('Thread ==> cklab := N // ckxray := N');
                                OrderLabXRayThread(FVN,FHN,ProgIcode,PatientCompCDS.FieldByName('lab').AsString = 'N',
                               PatientCompCDS.FieldByName('xray').AsString = 'N');
                          end;


                  CheckServiceOPDGuid(GetNewGuid,FVN,ProgIcode,1,getsqldata('select price ' +
                  'from nondrugitems where icode = '''+ProgIcode+''' '),'');
                 end;

            except on E: Exception do    SiMain.LogError('ERROR ORDER LAB XRAY : '+e.Message);        //

            end;



         SiMain.LogWarning('XrayPrintCheck');        //
            if XrayPrintCheck.Checked or LabPrintCheck.Checked then
            begin
                safeloadpackage('ReportBuilderPackage.bpl');
                if LabPrintCheck.Checked then
                begin
                  setlength(ar,1);
                  ar[0]:= tvalue.From(FVN);
                  ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
                    ['XE-FORM-CHECKUP-LabOrder',tvalue.From(ar),cxComboBox1.text]);
                end;

                if xrayPrintCheck.Checked then
                begin
                  setlength(ar,1);
                  ar[0]:= tvalue.From(FVN);
                  ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
                    ['XE-FORM-CHECKUP-XRayOrder',tvalue.From(ar),cxComboBox1.text]);
                end;
            end;

       end;

       PatientCompCDS.Next;
    end;

  ovstcds.Data := HOSxP_GetDataSet('select concat(pname,p.fname,''  '',p.lname)as ptname '+
  ' , st.ckup_visit_status_type_name as vn_status, ov.vstdate '+
  ' ,ov.patient_hn, cc.ckup_comp_name, pj.ckup_proj_id, pj.ckup_proj_name, ov.* '+
  ' from ckup_ovst ov '+
  ' left outer join patient p on ov.patient_hn = p.hn  '+
  ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id '+ //2018.1.12  and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id
  ' left outer join ckup_comp cc on pc.ckup_comp_id = ' +
      ' cc.ckup_comp_id '+
  ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id '+
  ' left outer join ckup_visit_status_type st on ' +
      'ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
  ' where '+DateFieldSQL('ov.vstdate')+' = '''+FormatDateTime('yyyy-mm-' +
    'dd',DB_datetime)+''' ') ;

  PatientCompCDS.EnableControls;
  Application.ProcessMessages;
  DoHideProgressDialog;
  screen.Cursor := crDefault;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxButton4Click(Sender: TObject);
var xHOSxPCheckupDocumentPrintForm : THOSxPCheckupDocumentPrintForm;
  progid : integer;

  serviceT, err ,CkServiceT : string;
  ProgIcode, pttypeCode,doctor, vstdate, preListID : String;
   i, projectID, x, n, orderNumber ,compID : integer;

  OrderNumList : TStringList;
  tc : TClientDataSet;
  ar:TValueArray;
  MobLinkCDS,preLabNumCDS : TClientDataSet;
  ptCompListID ,xsql : string;
  xpreLabNum : Boolean;

function checkPackageDupp(xProgId : integer) : boolean;
begin
 result := false;
 if getsqldata('select count(*) from ckup_pre_visit '+
           ' where patient_hn = '''+PatientCompCDS.FieldByName('patient_hn').AsString+''' '+
           ' and ckup_pre_visit_prog_id = '''+IntToStr(xprogid)+''' ' +
           ' and '+DateFieldSQL('ckup_pre_visit_vstdate')+' = '''+vstdate+''' ') = 0 then
  begin
       result := true;
  end else
  begin
     if MessageDlg(PatientCompCDS.FieldByName('ptname').AsString+
     ' มี Package อยู่แล้ว ต้องการสั่งใหม่หรือไม่ ? '
     ,mtWarning,mbOKCancel,0) = mrok then
       result := true
     else result := false;
  end;

end;
begin

  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
      ShowAccessDenied;
      abort;

  end;

  OrderNumList := TStringList.Create;

  err := '';

  if not PatientCompCDS.active then
    Exit;

  if cxDateEdit1.Text = '' then
  begin
    err := 'กรุณาเลือกวันที่ตรวจ !! ';

  end;

  if cxLookupComboBox8.Text = '' then
  begin
     err := err+#13+'กรุณาเลือกแพ็คเกจ !! ';
  end;


  if (cxLookupComboBox5.text = '') and (not checkPttypePT.Checked) then
  begin
    err := err+#13+'กรุณาเลือกสิทธิกการรักษา !!';
  end;


   if cxLookupComboBox1.Text = '' then
   begin
       err := err+#13+ 'กรุณาเลือกหน่วยงาน !! ';

   end;

   if checkOutComp.Checked and (cxLookupComboBox9.Text = '') then
      err := err+#13+ 'กรุณาเลือกหน่วยงาน ของสิทธิ์ !! ';

  if not (err = '') then
  begin
      MessageDlg(err,mtError,[
        mbOK],0);
      Exit;
  end;

  
  try

   ProgIcode := vartostr(getsqlData('select ckup_prog_icode from ckup_prog '+
    ' where ckup_prog_name = '''+cxLookupComboBox8.Text+''' '));
   progID := getsqlData('select ckup_prog_id from ckup_prog '+
    ' where ckup_prog_name = '''+cxLookupComboBox8.Text+''' ');

  except progID :=0 ;
  end;


//  try
//   serviceT := GetSQLData('select ckup_service_type_id from ckup_service_type '+
//           ' where ckup_service_type_name ='''+cxLookupComboBox2.Text+''' ');
//
//  except serviceT :=0;
//  end;

  serviceT := VarToStr(cxLookupComboBox2.EditValue); //*
  CkServiceT :=  VarToStr(cxLookupComboBox11.EditValue); //*

  pttypeCode := '';
  if not checkPttypePT.Checked then
    pttypeCode := vartostr(
               GetSQLData('select pttype from pttype '+
               ' where name = '''+cxLookupComboBox5.Text+''' '));

  doctor := VarToStr(getsqldata('select code from doctor '+
  ' where name = '''+cxLookupComboBox3.Text+''' '));

  if cxLookupComboBox7.Text ='' then
     projectID := 0
  else
   projectID := getsqldata('select ckup_proj_id from ckup_proj '+
              ' where ckup_proj_name = '''+cxLookupComboBox7.Text+''' ');

  vstdate := FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date);

  DoShowProgressDialog('กรุณารอสักครู่','กำลังเตรียมข้อมูล');
   x := 0;
   ptCompListID := '';
   PatientCompCDS.First;
   while not PatientCompCDS.Eof do
   begin
    SiMain.LogDebug('PatientCompCDS RecordCount ==>'+IntToStr(PatientCompCDS.RecordCount));
     OrderNumList.Clear;
     if PatientCompCDS.FieldByName('pcheck').AsString = 'Y' then
     begin
        if ptCompListID = '' then
            ptCompListID := PatientCompCDS.FieldByName('ckup_patient_comp_id').AsString
        else ptCompListID := ptCompListID+','+
          PatientCompCDS.FieldByName('ckup_patient_comp_id').AsString;

        orderNumber := 0;
        inc(x);
        PreVisitCDS.Data := hosxp_getdataset('select * from ckup_pre_visit ' +
        ' where patient_hn = '''+PatientCompCDS.FieldByName('patient_hn').AsString+''' '+
        ' and ckup_pre_visit_prog_id = '''+IntToStr(progid)+''' '+
        ' and '+DateFieldSQL('ckup_pre_visit_vstdate')+' = '''+vstdate+''' ');
         tc := TClientDataSet.Create(nil);
        if PreVisitCDS.RecordCount > 0 then
        begin
            PreVisitCDS.Edit ;

             preLabNumCDS := TClientDataSet.Create(nil);
             xpreLabNum := true;

             preLabNumCDS.Data := HOSxP_GetDataSet('select ckup_pre_visit_id , ckup_pre_lab_order_num_list from ckup_pre_visit '+
               ' where ckup_pre_visit_id = '''+PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString+''' ');

               if preLabNumCDS.FieldByName('ckup_pre_lab_order_num_list').IsNull then
                  xpreLabNum := false;

               if preLabNumCDS.FieldByName('ckup_pre_lab_order_num_list').AsString = '' then
                  xpreLabNum := false;


          if (GetSQLData('select ckup_split_lab_form from ckup_prog ' +
              ' where ckup_prog_id = ''' + IntToStr(progid) + ''' ') = 'Y') and  (xpreLabNum) then
          begin

          SiMain.LogWarning('ckup_split_lab_form = Y');
             tc.Data := hosxp_getdataset('select ckup_pre_lab_order_number, form_name depname '+
             ' from ckup_pre_lab_head '+
             ' where ckup_pre_lab_order_number in ( '+
               getsqldata('select ckup_pre_lab_order_num_list '+
                ' from ckup_pre_visit '+
                ' where  ckup_pre_visit_id = '''+
                PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString+''' ')+
             ' )');

             tc.First;
             while not tc.Eof do
             begin
               OrderNumList.Add(tc.FieldByName('ckup_pre_lab_order_number').AsString);
               tc.Next;
             end;
             orderNumber := PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsInteger;
          end else
          begin
            SiMain.LogWarning('ckup_split_lab_form <> Y');
            orderNumber := PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsInteger;
            OrderNumList.Add(PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsString);
            SiMain.LogWarning(VarToStr(PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsString));
          end;
        end
        else begin
          if GetSQLData('select ckup_split_lab_form from ckup_prog ' +
              ' where ckup_prog_id = ''' + IntToStr(progid) + ''' ') = 'Y' then
          begin

             if getsqldata('select ckup_split_lab_option from ckup_prog '+
              ' where ckup_prog_id = '+IntToStr(ProgID)) = 'SEV'  then
              begin
                tc.Data := hosxp_getdataset('select s.ckup_service_name department, s.ckup_service_id depcode '+
                '  from ckup_service s  '+
                '  left join ckup_prog_service p on s.ckup_service_id = p.ckup_service_id  '+
                '  where p.ckup_prog_id = '+IntToStr(ProgID)+
                '  and s.ckup_service_id in ( '+
                '   select ckup_service_id from ckup_prog_detail '+
                '   where ckup_prog_id = '+IntToStr(ProgID)+' '+
                '   and ckup_prog_detail_type_id in (2,3) )  ');
              end else
              begin
                tc.Data := hosxp_getdataset('select  k.department, k.depcode  '+
                '  from ckup_prog_detail d  '+
                '  left join ckup_room_service r on d.ckup_service_id = r.ckup_service_id  '+
                '  left join kskdepartment k on r.depcode = k.depcode  '+
                '  where d.ckup_prog_id = '+IntToStr(ProgID)+
                '  and d.ckup_prog_detail_type_id in (2,3)  '+
                '  group by k.department, k.depcode  ');
              end;

               tc.First;
               while not tc.Eof do
               begin
                 repeat
                   orderNumber := GetSerialNumber('lab_order_number');
                 until (getsqldata('select count(*) from lab_head '+
                             ' where lab_order_number = '+IntToStr(orderNumber)) = 0)
                 and (getsqldata('select count(*) from ckup_pre_visit '+
                  ' where ckup_pre_lab_order_number = '+IntToStr(orderNumber)) = 0);

                 OrderNumList.Add(inttostr(orderNumber));
                 tc.Next;
               end;

          end else
          begin
             repeat
                 orderNumber := GetSerialNumber('lab_order_number');
             until (getsqldata('select count(*) from lab_head '+
                             ' where lab_order_number = '+IntToStr(orderNumber)) = 0)
                 and (getsqldata('select count(*) from ckup_pre_visit '+
                  ' where ckup_pre_lab_order_number = '+IntToStr(orderNumber)) = 0);

             OrderNumList.Add(IntToStr(orderNumber));
          end;

         PreVisitCDS.Append;
         repeat
          PreVisitCDS.FieldByName('ckup_pre_visit_id').AsInteger :=
           GetSerialNumber('ckup_pre_visit_id');
         until getsqldata('select count(*) from ckup_pre_visit '+
         ' where ckup_pre_visit_id = '''+
         PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString+''' ') = 0;

        end;

        if x = 1 then
           preListID :=  trim(PreVisitCDS.FieldByName(
             'ckup_pre_visit_id').AsString)
        else preListID := preListID+','+trim(PreVisitCDS.FieldByName(
          'ckup_pre_visit_id').AsString);

        PreVisitCDS.FieldByName('patient_hn').AsString := PatientCompCDS.FieldByName('patient_hn').AsString;
        PreVisitCDS.FieldByName('ckup_pre_visit_depcode').AsString := fcomputerdepcode;
        PreVisitCDS.FieldByName('ckup_pre_visit_vstdate').AsDateTime :=  cxDateEdit1.Date;
        PreVisitCDS.FieldByName('ckup_pre_visit_vsttime').AsDateTime :=  cxTimeEdit1.Time;

        if cxLookupComboBox12.ItemIndex>-1 then
        PreVisitCDS.FieldByName('pttype_company_contact_id').AsInteger :=  cxLookupComboBox12.EditValue;


       if pttypeCode = '' then
       begin
         PreVisitCDS.FieldByName('pttype').AsString := VarToStr(
            getsqldata('select pttype from patient_pttype '+
            ' where hn = '''+
            PatientCompCDS.FieldByName('patient_hn').AsString+''' '));
       end else
       begin
         PreVisitCDS.FieldByName('pttype').AsString := pttypeCode;
       end;
//        PreVisitCDS.FieldByName('ckup_service_type_id').AsInteger := 1;

        if not (serviceT = '') then
          PreVisitCDS.FieldByName('ckup_pre_visit_ovstist').AsInteger := StrToInt(serviceT); //

        if not (CkServiceT = '') then
          PreVisitCDS.FieldByName('ckup_service_type_id').AsInteger := StrToInt(CkServiceT); //

        if not (progID = 0) then
          PreVisitCDS.FieldByName('ckup_pre_visit_prog_list').AsString :=
          inttostr(progID);

        if not (progID = 0) then
          PreVisitCDS.FieldByName('ckup_pre_visit_prog_id').AsString :=
          inttostr(progID);

        if not (projectID = 0) then
          PreVisitCDS.FieldByName('ckup_proj_id').AsInteger := projectID;

        if checkOutComp.Checked then
        begin
            compID := cxLookupComboBox9.EditValue;
            PreVisitCDS.FieldByName('ckup_other_comp_pttype').Asstring := 'Y';
            PreVisitCDS.FieldByName('ckup_comp_id').AsInteger := compID;
        end ;

        PreVisitCDS.FieldByName('ckup_patient_comp_id').AsInteger := PatientCompCDS.FieldByName('ckup_patient_comp_id').AsInteger; //12.1.2018
        PreVisitCDS.FieldByName('staff').AsString := username;
        PreVisitCDS.FieldByName('last_update').AsDateTime := DB_datetime;
        PreVisitCDS.FieldByName('ckup_pre_visit_doctor').AsString := doctor;
        PreVisitCDS.FieldByName('ckup_pre_visit_add_date').AsDateTime :=
         Trunc(DB_datetime);
        PreVisitCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;

        PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsInteger := orderNumber;
        PreVisitCDS.FieldByName('ckup_pre_lab_order_num_list').AsString := OrderNumList.CommaText;

        SiMain.LogDebug('ckup_pre_lab_order_num_list ==> '+PreVisitCDS.FieldByName('ckup_pre_lab_order_num_list').AsString);
        PreVisitCDS.Post;

       if PreVisitCDS.ChangeCount > 0 then
       begin
        HOSxP_UpdateDelta_log(PreVisitCDS,'select * from ckup_pre_visit ' +
        ' where patient_hn = '''+PatientCompCDS.FieldByName('patient_hn').AsString+''' '+
        ' and '+DateFieldSQL('ckup_pre_visit_vstdate')+' = '''+
        vstdate+''' and ckup_pre_visit_prog_id = '''+IntToStr(progid)+''' ','','','');
        PreVisitCDS.MergeChangeLog;
       end;

//         ProgramPreLabOrder(orderNumber,PatientCompCDS.FieldByName(
//           'patient_hn').AsString,ProgIcode,true);
       if GetSQLData('select ckup_split_lab_form from ckup_prog ' +
                ' where ckup_prog_id = ''' + IntToStr(progid) + ''' ') = 'Y' then
       begin
        if GetSQLData('select ckup_split_lab_option from ckup_prog ' +
                ' where ckup_prog_id = ''' + IntToStr(progid) + ''' ') = 'DEP' then
        begin
            tc.Data := hosxp_getdataset('select distinct kd.department depname '+
             ' from  ckup_room_service rs ' +
             ' inner join ckup_prog_detail d on rs.ckup_service_id = d.ckup_service_id '+
             ' inner join ckup_prog_service ps on rs.ckup_service_id = ps.ckup_service_id '+
             ' inner join kskdepartment kd on trim(rs.depcode) = trim(kd.depcode) ' +
             ' where  ps.ckup_prog_id = '''+IntToStr(progid)+''' '+
             ' and d.ckup_prog_detail_type_id in (2,3) ');
        end else
        begin
           tc.Data := hosxp_getdataset('select distinct s.ckup_service_name depname '+
            '  from ckup_service s  '+
            '  left join ckup_prog_service p on s.ckup_service_id = p.ckup_service_id  '+
            '  where p.ckup_prog_id = '+IntToStr(ProgID)+
            '  and s.ckup_service_id in ( '+
            '   select ckup_service_id from ckup_prog_detail '+
            '   where ckup_prog_id = '+IntToStr(ProgID)+' '+
            '   and ckup_prog_detail_type_id in (2,3) )  ');
        end;

         tc.First;
         while not tc.Eof do
         begin
          ProgramPreLabOrderThread(StrToInt(OrderNumList[tc.RecNo-1]),
              PatientCompCDS.FieldByName('patient_hn').AsString,ProgIcode,
                 'CHECKUP-'+ReplaceSTR(tc.FieldByName('depname').AsString,'CHECKUP-',''));
          tc.Next;
         end;

       end else
       begin
         ProgramPreLabOrderThread(orderNumber,PatientCompCDS.FieldByName(
                 'patient_hn').AsString,ProgIcode,'CHECKUP');
       end;
       tc.Free;
     end;

     if (PatientCompCDS.RecNo mod 10) = 0 then
        Application.ProcessMessages;

       SiMain.LogDebug('CKUP : Next ==> PatientCompCDS');
       PatientCompCDS.Next;
   end;

  if GetHOSVariable('checkup_use_mobile_link') = 'Y' then
  begin
    MobLinkCDS := TClientDataSet.Create(nil);
    repeat
       MobLinkCDS.Data := HOSxP_GetDataSet('select '+IntToStr(progid)+' as package_id, '''+pttypeCode+''' as pttype, '+
    ' '''+VarToStr(cxLookupComboBox1.EditValue)+''' as company_id, '+
    ' c.ckup_patient_pname pname, c.ckup_patient_fname fname, c.ckup_patient_lname lname,  '+
    ' c.ckup_patient_birthdate birthday, c.cid, p.patient_hn,' +
    ' c.ckup_patient_comp_id, p.ckup_pre_visit_id  '+
    ' , 1 as flg_register, p.ckup_pre_visit_vstdate as register_date '+
    ' from ckup_pre_visit p '+
    ' left join ckup_patient_comp c on c.patient_hn = p.patient_hn  '+
        '  and p.ckup_pre_visit_prog_id = '+IntToStr(progid)+' and p.pttype = '''+pttypeCode+''' '+
    ' where c.ckup_patient_comp_id in ('+ptCompListID+') '+
    ' and p.ckup_pre_visit_vstdate = '''+vstdate+''' ');
     Application.ProcessMessages;
    until MobLinkCDS.RecordCount > 0;

   if MobLinkCDS.RecordCount > 0 then
       MobileLinkHL7(MobLinkCDS,false,cxLookupComboBox1.Text+'_'+vstdate);
  end;
  OrderNumList.Free;
  DoHideProgressDialog;

   if cxCheckBox1.Checked then
   begin
//      if copy(preListID,1,1) = ',' then
//        preListID := copy(preListID,2,length(preListID));
    safeloadpackage('ReportBuilderPackage.bpl');

    ExecuteRTTIFunction(
      'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
      'DoShowForm',[preListID,'CHECKUP']);

   end else
     MessageDlg('Save Done',mtInformation,[mbok],0);

  RefreshData;
end;


procedure THOSxPCheckupRegistryVisitCompanyForm.cxButton5Click(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_pre_visit","staff"','']);
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxButton6Click(Sender: TObject);
begin
 RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxCheckBox1Click(Sender: TObject);
begin
  if TcxCheckBox(sender).Checked = true then
  begin
     FLabXrayOrder := true;
  end
  else
  begin
   FLabXrayOrder := false;
  end;

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.checkOutCompClick(
  Sender: TObject);
begin
    cxLookupComboBox9.Enabled := TcxCheckBox(sender).checked
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid2DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid3DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid3DBTableView1Column7PropertiesChange(
  Sender: TObject);
begin
  if PatientCompCDS.FieldByName('pcheck').AsString = 'N' then
  begin
    // PatientCompCDS.FieldByName('pcheck').AsString := 'N';
     PatientCompCDS.FieldByName('lab').AsString := 'N';
     PatientCompCDS.FieldByName('xray').AsString := 'N';
  end else
  begin
     PatientCompCDS.FieldByName('lab').AsString := 'Y';
     PatientCompCDS.FieldByName('xray').AsString := 'Y';
  end;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxGrid3DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
 if AViewInfo.Focused then
    ACanvas.Brush.Color := clHotLight;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox10PropertiesChange(
  Sender: TObject);
begin
   RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox1PropertiesChange(
  Sender: TObject);
begin
  RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox4PropertiesChange(
  Sender: TObject);
begin
   RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox5PropertiesChange(
  Sender: TObject);
  var pttypeCode:String;
begin
  if not checkPttypePT.Checked then
    pttypeCode := vartostr(
               GetSQLData('select pttype from pttype '+
               ' where use_contract_id=''Y'' and name = '''+cxLookupComboBox5.Text+''' '));


  if pttypeCode<>'' then
  begin
  CompanyContactCDS.data := HOSxP_GetDataset
    (' 	SELECT  '
    + ' 		p1.*,  '
    + ' 		c1.company_name   '
    + ' 	FROM  '
    + ' 		pttype_company_contact p1,  '
    + ' 		company_contact c1   '
    + ' 	WHERE  '
    + ' 		c1.company_id = p1.company_id  and p1.pttype='+QuotedStr(pttypeCode)
    + ' 	ORDER BY  '
    + ' 	c1.company_name   ' );
   if CompanyContactCDS.RecordCount>0 then
    cxLookupComboBox12.Enabled := true;
  end else
  begin
          CompanyContactCDS.data := HOSxP_GetDataset
      (' 	SELECT  '
      + ' 		p1.*,  '
      + ' 		c1.company_name   '
      + ' 	FROM  '
      + ' 		pttype_company_contact p1,  '
      + ' 		company_contact c1   '
      + ' 	WHERE  '
      + ' 		c1.company_id = p1.company_id '
      + ' 	ORDER BY  '
      + ' 	c1.company_name limit 0   ' );
     cxLookupComboBox12.Enabled := false;

  end;




end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox5PropertiesCloseUp(
  Sender: TObject);
begin
   BMSCheckupDM.PttypeCDS.Filtered := false;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox5PropertiesInitPopup(
  Sender: TObject);
begin
  BMSCheckupDM.PttypeCDS.Filtered := false;
  BMSCheckupDM.PttypeCDS.Filter := ' isuse = ''Y'' or isuse is null ';
  BMSCheckupDM.PttypeCDS.Filtered := true;

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox6PropertiesChange(
  Sender: TObject);
begin
   RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox7PropertiesChange(
  Sender: TObject);
begin
{ if cxLookupComboBox7.Text <> '' then
    ProgramCDS.Data := HOSxP_GetDataSet('select ckup_prog_id,ckup_prog_name,ckup_prog_price, ''N'' as pcheck  '+
                         ' from ckup_prog '+
                         ' where ckup_prog_id in ('+
                           GetSQLSubQueryData('select px.ckup_prog_id from ckup_proj_prog px '+
                           ' left outer join ckup_proj pj on px.ckup_proj_id = pj.ckup_proj_id '+
                           ' where pj.ckup_proj_name = '''+
                           cxLookupComboBox7.Text+''' ')+') ')
 else ProgramCDS.Data := HOSxP_GetDataSet('select ckup_prog_id,ckup_prog_name,ckup_prog_price, ''N'' as pcheck  '+
                         ' from ckup_prog '); }
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxLookupComboBox8PropertiesChange(
  Sender: TObject);
begin
  ProgramDetailCDS.data := hosxp_getdataset('select sv.ckup_service_name, sv.ckup_service_id '+
  ' from ckup_prog_service ps '+
  ' left outer join ckup_service sv on ps.ckup_service_id  = sv.ckup_service_id '+
  ' where ps.ckup_prog_id = '''+vartostrdef(getsqldata('select ckup_prog_id from ckup_prog '+
          ' where ckup_prog_name = '''+cxLookupComboBox8.Text+''' '),'0' )+''' ');

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxSpinEdit1PropertiesChange(
  Sender: TObject);
begin
  RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxSpinEdit2PropertiesChange(
  Sender: TObject);
begin
  RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxSplitter1AfterClose(
  Sender: TObject);
begin
  cxGrid3DBTableView1Column9.Visible := false;
  cxGrid3DBTableView1Column10.Visible := false;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.cxSplitter1AfterOpen(
  Sender: TObject);
begin
  cxGrid3DBTableView1Column9.Visible := true;
  cxGrid3DBTableView1Column10.Visible := true;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.empPositionComBoPropertiesChange(
  Sender: TObject);
begin
   RefreshPatient;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.FormCreate(Sender: TObject);
begin
   try
   siLangRT1.LangDispatcher :=
     ApplicationLanguageModule.ApplicationLangDispatcher;
    cxLookupComboBox2.ItemIndex := 0;
    cxLookupComboBox3.ItemIndex := 0;
    //cxDateEdit1.Date := DB_datetime;
    cxTimeEdit1.Time := DB_datetime;

  CompanyCDS.Data := HOSxP_GetDataSet('select * from ckup_comp');
  doctorCDS.Data := hosxp_getdataset('select * from doctor where active = ''Y''');
  ProgramCDS.Data := HOSxP_GetDataSet('select ckup_prog_id,ckup_prog_name,ckup_prog_price, ''N'' as pcheck  '+
                         ' from ckup_prog where ckup_prog_active = ''Y'' or ckup_prog_active is null ');

  sexCDS.Data := HOSxP_GetDataSet_Cache('select * from sex',sexCDS);
  cxComboBox1.properties.items.assign(printer.Printers);

  CompanyCDS.Insert;
  CompanyCDS.FieldByName('ckup_comp_name').AsString := 'All';
  CompanyCDS.FieldByName('ckup_comp_id').AsInteger := 0;
  CompanyCDS.Post;
  except

  end;
  RefreshData;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.FormShow(Sender: TObject);
begin
 cxSplitter1.CloseSplitter;
   cxLookupComboBox5.EditValue :=
    GetHOSVariable('default-ckup-previst-pttype');

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.N1Click(Sender: TObject);
begin

    SetHOSVariable('default-ckup-previst-pttype',cxLookupComboBox5.Text);

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.N2Click(Sender: TObject);
var ch : string;
begin
   if not PatientCompCDS.Active then
     Exit;

  PatientCompCDS.DisableControls;
  PatientCompCDS.First;
  if PatientCompCDS.FieldByName('pcheck').AsString = 'Y' then
     ch := 'N'
  else ch := 'Y';
  while not PatientCompCDS.Eof do
  begin
    PatientCompCDS.Edit;
    PatientCompCDS.FieldByName('pcheck').AsString := ch;
    PatientCompCDS.Post;
    PatientCompCDS.Next;
  end;
  PatientCompCDS.EnableControls;
end;

procedure THOSxPCheckupRegistryVisitCompanyForm.N3Click(Sender: TObject);
var xhn : string;
  tc : TClientDataSet;
begin
  xhn := ExecuteRTTIFunctionAsVariant('HOSxPCheckupFindEMPFormUnit.THOSxPCheckupFindEMPForm','CheckupFindEMP',[]);

  if not PatientCompCDS.Active then
      PatientCompCDS.Data := hosxp_getdataset('select c.patient_hn,c.ckup_comp_id, c.ckup_comp_position_id '+
      ' ,c.ckup_patient_comp_type_id, concat(pt.pname,pt.fname,''  '',pt.lname)as ptname '+
      ' , 0 age, ''Y'' as pcheck '+
      ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
      ' , ''Y'' as lab, ''Y'' as xray, ep.emp_position_name '+
      ' , t.ckup_patient_comp_type_name, e.emp_official_number '+
      ' from ckup_patient_comp c '+
      ' inner join patient pt          on pt.hn = c.patient_hn  '+
      ' left join emp e                on c.emp_id = e.emp_id '+
      ' left join emp_position ep      on e.emp_position_id = ep.emp_position_id  '+
      ' left join ckup_patient_comp_type t  '+
      '                                on t.ckup_patient_comp_type_id = c.ckup_patient_comp_type_id '+
      ' where c.ckup_patient_comp_active = ''Y'' limit 0 ');

  tc := TClientDataSet.Create(nil);
  tc.Data := HOSxP_GetDataSet('select c.patient_hn, c.ckup_comp_id, c.ckup_comp_position_id '+
      ' ,c.ckup_patient_comp_type_id, concat(pt.pname,pt.fname,''  '',pt.lname)as ptname '+
      ' ,'+ageSQL('pt.birthday')+' as age, ''Y'' as pcheck '+
      ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
      ' , ''Y'' as lab, ''Y'' as xray, ep.emp_position_name '+
      ' , t.ckup_patient_comp_type_name, e.emp_official_number '+
      ' from ckup_patient_comp c '+
      ' inner join patient pt          on pt.hn = c.patient_hn  '+
      ' left join emp e                on c.emp_id = e.emp_id '+
      ' left join emp_position ep      on e.emp_position_id = ep.emp_position_id  '+
      ' left join ckup_patient_comp_type t  '+
      '                                on t.ckup_patient_comp_type_id = c.ckup_patient_comp_type_id '+
      ' where pt.hn = '''+xhn+''' ');

  if tc.RecordCount > 0 then
  begin
    PatientCompCDS.First;
    if not PatientCompCDS.Locate('patient_hn',xhn,[]) then
    begin
        PatientCompCDS.Append;
        AssignRecordx(tc,PatientCompCDS,true);
        PatientCompCDS.Post;
    end;
  end;

  tc.Free;

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.RefreshData;
begin

  ovstcds.Data := HOSxP_GetDataSet('select concat(pname,p.fname,''  '',p.lname)as ptname '+
  ' , st.ckup_visit_status_type_name as vn_status, ov.ckup_pre_visit_vstdate vstdate '+
  ' ,ov.patient_hn, cc.ckup_comp_name, pj.ckup_proj_id, pj.ckup_proj_name '+
  ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id,c1.company_name, ov.*        '+
  ' from ckup_pre_visit ov '+
  ' left outer join patient p on ov.patient_hn = p.hn  '+
  ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id '+
  ' left outer join ckup_comp cc on pc.ckup_comp_id = ' +
      ' cc.ckup_comp_id '+
  ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id '+
  ' left outer join ckup_visit_status_type st on ' +
      'ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
  '  left outer join		pttype_company_contact p1 on ov.pttype_company_contact_id=p1.pttype_company_contact_id '+
  '  left outer join  	company_contact c1 on  c1.company_id = p1.company_id      '+
  ' where '+DateFieldSQL('ov.ckup_pre_visit_vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''' ') ;

end;

procedure THOSxPCheckupRegistryVisitCompanyForm.RefreshPatient;
var fsex , compid, composid, comtypeid: integer;
   ysql, mSql : string;
begin
  PatientCompCDS.Close;

  ysql := ' ';

  if cxLookupComboBox1.Text = ''  then
     Exit;

//  trim(cxLookupComboBox1.Text);
//if cxComboBox1.text = '' then

  if (cxLookupComboBox1.ItemIndex  > 0) and (cxLookupComboBox1.EditValue <> Null)  then
  begin
//     SiMain.LogWarning('cxLookupComboBox1.EditValue ==> '+vartostr(cxLookupComboBox1.EditValue));
     ysql := ysql+' and c.ckup_comp_id = '+QuotedStr(VarToStr(cxLookupComboBox1.EditValue));
  end

  else if cxLookupComboBox1.text = '' then
      ysql := ysql+' and c.ckup_comp_id > 0 ';

  if cxLookupComboBox4.EditValue > 0 then
     ysql := ysql+ ' and c.ckup_comp_position_id ='''+
       vartostr(cxLookupComboBox4.EditValue)+'''  '
  else  ysql := ysql+' ';

  if cxLookupComboBox6.ItemIndex > 0 then
     ysql := ysql+' and c.ckup_patient_comp_type_id ='''+
     vartostr(cxLookupComboBox6.EditValue)+''' '
  else  ysql := ysql+' ';

  if ageCheckbox.Checked then
      ysql := ysql+' and '+ageSQL('pt.birthday')+
      ' between '''+IntToStr(cxSpinEdit1.Value)+''' and '''+IntToStr(cxSpinEdit2.Value)+''' '
  else ysql := ysql+' ';

  fsex := 0;
  if cxLookupComboBox10.EditValue > 0 then
     fsex := cxLookupComboBox10.EditValue;

  if fsex > 0 then
      ysql := ysql+' and pt.sex = '''+IntToStr(fsex)+''' '
  else ysql := ysql+' ';

  if empPositionComBo.EditValue > 0 then
      ysql := ysql+' and e.emp_position_id = '+inttostr(empPositionComBo.EditValue)+' '
  else  ysql := ysql+' ';

  mSql := '';

  mSql := 'select c.patient_hn,c.ckup_comp_id, c.ckup_comp_position_id '+
      ' ,c.ckup_patient_comp_type_id, concat(pt.pname,pt.fname,''  '',pt.lname)as ptname '+
      ' ,'+ageSQL('pt.birthday')+' as age, ''Y'' as pcheck '+
      ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
      ' , ''Y'' as lab, ''Y'' as xray, ep.emp_position_name '+
      ' , t.ckup_patient_comp_type_name, e.emp_official_number, c.ckup_patient_comp_id '+
      ' from ckup_patient_comp c '+
      ' inner join patient pt          on pt.hn = c.patient_hn '+
      ' left join emp e                on c.emp_id = e.emp_id  '+
      ' left join emp_position ep      on e.emp_position_id = ep.emp_position_id  '+
      ' left join ckup_patient_comp_type t  '+
      '                          on t.ckup_patient_comp_type_id = c.ckup_patient_comp_type_id '+
      ' where c.ckup_patient_comp_active = ''Y'' and c.patient_hn is not null '+ysql;

   SiMain.LogWarning('mSql ==> '+mSql);
   PatientCompCDS.Data := hosxp_getdataset(msql);


end;

procedure THOSxPCheckupRegistryVisitCompanyForm.PreVisitCDSBeforePost(DataSet: TDataSet);
begin
 if DataSet.Active then
  begin
   DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
   DataSet.FieldByName('staff').AsString := FUserLogin;

  end;
end;

end.
