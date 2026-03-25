unit HOSxPCheckupRegisterFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxNavigator, DB, cxDBData, ComCtrls, dxCore, cxDateUtils, cxLabel, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxGroupBox, StdCtrls, cxButtons, ExtCtrls, JvExControls,
  JvNavigationPane, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCheckBox,
  cxSpinEdit, DateUtils, DBClient, ShellAPI, cxGridExportLink, Printers, rtti,
  BMSUSBBarCodeReaderUnit, ApplicationLanguageModuleUnit, siComp, siauto,
  siLangRT, JvComponentBase, JvFormPlacement, HOSxPCheckupStandardHOSxPXE4FormUnit,
  cxMemo , HOSxPBaseThreadUnit, cxProgressBar, cxSplitter, cxListView,
  cxImageComboBox, ImgList, ExportDS, SME2Cell, SME2OLE, StrUtils,
  Comobj, cxDataStorage, cxImageList, dxDateRanges, SME2XLS,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TOpenVistiEvent = procedure(ReaderCode : string) of object;
  TBarCodeQThread = class(THOSxPBaseThread)
  private
    fOnOpenVisit: TOpenVistiEvent;
    fReaderCode: string;
  protected
    procedure Execute; override;
  published
  public
    property OnOpentVisit : TOpenVistiEvent read fOnOpenVisit write fOnOpenVisit;
    property ReaderCode : string read fReaderCode write fReaderCode;
    class procedure ThreadOpenVisit(xReaderCode: string; xOpenvistiEvent : TOpenVistiEvent);
  end;

  THOSxPCheckupRegisterForm = class(THOSxPCheckupStandardHOSxPXE4Form)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxGroupBox1: TcxGroupBox;
    FirstDate: TcxDateEdit;
    LastDate: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxButton3: TcxButton;
    CompanyCheck: TcxCheckBox;
    cxLookupComboBox1: TcxLookupComboBox;
    ProjectCheck: TcxCheckBox;
    cxLookupComboBox2: TcxLookupComboBox;
    PackageCheck: TcxCheckBox;
    cxLookupComboBox3: TcxLookupComboBox;
    VisitStatusCheck: TcxCheckBox;
    cxLookupComboBox4: TcxLookupComboBox;
    cxSpinEdit1: TcxSpinEdit;
    cxLabel3: TcxLabel;
    cxComboBox1: TcxComboBox;
    CheckupCDS: TClientDataSet;
    CheckupDS: TDataSource;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxCheckBox1: TcxCheckBox;
    cxButton4: TcxButton;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxButton1: TcxButton;
    cxSpinEdit2: TcxSpinEdit;
    cxLabel14: TcxLabel;
    ageCheckbox: TcxCheckBox;
    cxSpinEdit3: TcxSpinEdit;
    cxLabel12: TcxLabel;
    sexCheckbox: TcxCheckBox;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxComboBox2: TcxComboBox;
    cxButton5: TcxButton;
    cxTextEdit1: TcxTextEdit;
    cxLabel4: TcxLabel;
    cxComboBox3: TcxComboBox;
    cxLabel5: TcxLabel;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxButton6: TcxButton;
    GroupBoxPrint: TcxGroupBox;
    cxLabel15: TcxLabel;
    ComboPrint: TcxComboBox;
    LabOrderCheck: TcxCheckBox;
    XrayOrderCheck: TcxCheckBox;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    cxButton7: TcxButton;
    N3: TMenuItem;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    cxGridDBTableView1Column7: TcxGridDBColumn;
    cxGridDBTableView1Column8: TcxGridDBColumn;
    NoInputCheck: TcxCheckBox;
    PopupMenu2: TPopupMenu;
    N4: TMenuItem;
    N5: TMenuItem;

    PopupMenu3: TPopupMenu;
    Package1: TMenuItem;
    N6: TMenuItem;
    SaleLabCheck: TcxCheckBox;
    SaleXrayCheck: TcxCheckBox;
    cxProgressBar1: TcxProgressBar;
    cxGroupBox2: TcxGroupBox;
    cxSplitter1: TcxSplitter;
    cxListView1: TcxListView;
    JvFormStorage1: TJvFormStorage;
    PackageCheckup1: TMenuItem;
    N7: TMenuItem;
    cxButton8: TcxButton;
    cxGridDBTableView1Column9: TcxGridDBColumn;
    cxGridDBTableView1Column10: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    cxButton2: TcxButton;
    labxray1: TMenuItem;
    labxray2: TMenuItem;
    ExportOutLabXrayCDS: TClientDataSet;
    MobileLink: TMenuItem;
    cxGridDBTableView1Column11: TcxGridDBColumn;

    procedure cxSpinEdit1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxGridDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure LastDatePropertiesChange(Sender: TObject);
    procedure FirstDatePropertiesChange(Sender: TObject);
    procedure cxLookupComboBox1PropertiesChange(Sender: TObject);
    procedure cxComboBox1PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox3PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox2PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox4PropertiesChange(Sender: TObject);
    procedure cxComboBox2PropertiesChange(Sender: TObject);
    procedure cxSpinEdit2PropertiesChange(Sender: TObject);
    procedure cxSpinEdit3PropertiesChange(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxComboBox3PropertiesChange(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure cxTextEdit1PropertiesChange(Sender: TObject);
    procedure Package1Click(Sender: TObject);
    procedure SaleXrayCheckClick(Sender: TObject);
    procedure SaleLabCheckClick(Sender: TObject);
    procedure XrayOrderCheckClick(Sender: TObject);
    procedure LabOrderCheckClick(Sender: TObject);
    procedure PackageCheckup1Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure cxGridDBColumn1GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure cxButton8Click(Sender: TObject);
    procedure labxray1Click(Sender: TObject);
    procedure labxray2Click(Sender: TObject);
    procedure MobileLinkClick(Sender: TObject);
  private
    { Private declarations }
    procedure SearchHN;
    procedure ConfirmVisit;
    procedure ConfirmVisitByThread;
    procedure OnBacodeReader(ReaderCode: String);
    procedure UpdateDataFromThread(delta : Variant; sql : string);
    procedure tmpBarCode(ReadCode:string);
    procedure CheckOpent;
    procedure CheckLab(xVN,xHN,xLabFormName,xProgICode : string);
    procedure UpdateProgress(xEnd : Boolean; xHN : string);
    procedure ImportExcelOutLabXray;
  public
    { Public declarations }

     procedure RefreshData;
  end;

var
  HOSxPCheckupRegisterForm: THOSxPCheckupRegisterForm;

implementation

uses BMSCheckupDMU, HOSxPDMU ,
   CheckupMedicalFormUnit,BMSApplicationConstUnit,
   ApplicationDMUnit, BMSApplicationUtil,
  HOSxPCheckupHistoryEntryFromUnit, HOSxPCheckupThreadUnit,
  HOSxPCheckupCheckLabXrayOrderListFormUnit;

var BarCodeList, BarCodeDone : TStringList;
    BarCodeQ : boolean = true;
    VisitLab, OpenInput : TStringList;
    posX : integer;
    fUseOldVisit : Boolean;
    fAllVisit : boolean;
{$R *.dfm}

procedure THOSxPCheckupRegisterForm.CheckLab(xVN,xHN,xLabFormName,xProgICode  : string);
var dtCDS : TClientDataSet ;
begin
  dtCDS := TClientDataSet.Create(nil);
  ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);
  simain.LogWarning('CHECKUP : Repeat Lab order '+ xVN);
  NewLabOrder(xVN,xHN,xLabFormName,xProgICode);

  ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
end;

procedure THOSxPCheckupRegisterForm.CheckOpent;
var i :integer;
  xcomma : TStringList;
  xguid, xprogID : string;
  xprice : double;
  FCheckupMedicalForm : TCheckupMedicalForm;
begin
  ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);
  simain.LogWarning('CHECKUP : check visit lab');
  xcomma := TStringList.Create;
//  FVN+','+FHN+','+ProgIcode
  for i := 0 to VisitLab.Count-1  do
  begin

    xcomma.Delimiter := ',';
    xcomma.DelimitedText := VisitLab[i];
    SiMain.LogWarning('CHECKUP : VN '+xcomma[0]+',HN '+xcomma[1]+',ProgIcode '+xcomma[2]);

    if not (GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where trim(ckup_prog_icode) = ''' +xcomma[2]+ ''' ') = 'Y') then
    begin
      if getsqldata('select count(lab_order_number) from lab_head '+
        ' where vn ="'+xcomma[0]+'" and form_name = "CHECKUP" ') = 0 then
           NewLabOrder(xcomma[0],xcomma[1],'CHECKUP',xcomma[2]);
    end;

  end;

    if not NoInputCheck.Checked then
    begin
      ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
      if OpenInput.Values['hn'] = '' then
        Exit;

      xprogID := vartostr(getsqldata('select ckup_prog_id from ckup_prog '+
      ' where ckup_prog_icode = '''+OpenInput.Values['ProgICODE']+''' '));
      FCheckupMedicalForm := TCheckupMedicalForm.Create(Application);
      try
         FCheckupMedicalForm.HN := OpenInput.Values['hn'];
         FCheckupMedicalForm.ProgramListID := xprogID;
         FCheckupMedicalForm.VN := OpenInput.Values['vn'];

         FCheckupMedicalForm.ShowModal;
      finally
        FCheckupMedicalForm.Free;
      end;
       OpenInput.Clear;
    end;
  xcomma.Free;
  VisitLab.Clear;
  ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);


end;

procedure THOSxPCheckupRegisterForm.ConfirmVisit;
var
    FHN, FVN, pttypeCode, ProgIcode : String;
    serviceT,CkserviceT, i, projectID, progID  : integer;
    preCDS, CheckupOvstCDS : TClientDataSet;
    ar:TValueArray;
    vstdatetime : TDatetime;

    xguid : string;
    price : double;
begin
     if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
     begin
         ShowAccessDenied;
         DoHideProgressDialog;
         Abort;
     end;

       vstdatetime :=  GetServerDateTime;
       pttypeCode := CheckupCDS.FieldByName('pttype').AsString ;
       progID     := CheckupCDS.FieldByName('ckup_prog_id').AsInteger;
       ProgIcode  := VarToStr(getsqldata('select ckup_prog_icode from ckup_prog '+
       ' where ckup_prog_id = '''+IntToStr(progID)+''' '));
       serviceT   := CheckupCDS.FieldByName('ckup_service_type_id').AsInteger;
       CkserviceT := CheckupCDS.FieldByName('ckup_per_visit_ovstist').AsInteger;

       if CheckupCDS.FieldByName('ckup_proj_id').AsInteger > 0 then
          projectID := CheckupCDS.FieldByName('ckup_proj_id').AsInteger;

   FHN := CheckupCDS.FieldByName('patient_hn').AsString;
   if FHN = '' then
      Exit;

    FVN := vartostr(getsqldata('select vn from ovst '+
        ' where hn = '''+fHN+''' '+
        ' and '+DateFieldSQL('vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',vstdatetime)+
        ''' '));

   if FVN <> '' then
   begin
      if getsqldata('select count(*) from ckup_ovst '+
     ' where  vn = '''+fvn+''' '+
     ' and ckup_prog_id = '''+CheckupCDS.FieldByName('ckup_prog_id').AsString+
     ''' ') > 0 then
     begin
          MessageDlg('ผู้ป่วยมีการส่งตรวจ และเลือก Package นี้แล้ว !!',
                  mtWarning,[mbOK],0);
          cxComboBox1.ItemIndex := 0;
          cxTextEdit1.Text := FHN;
          Exit;
     end;
   end;

    if FVN = '' then
       FVN :=  getNewVn(vstdatetime,FHN);
       vnLock(fvn);

     VisitToHOSxP(FVN,FHN,pttypeCode,vstdatetime,CkserviceT,0); //*edit 11.1.2018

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

        CheckupOvstCDS.FieldByName('vn').AsString := FVN;
        CheckupOvstCDS.FieldByName('patient_hn').AsString := FHN;
        CheckupOvstCDS.FieldByName('vstdate').AsDateTime := GetSQLData('select vstdate from ovst where vn = '''+FVN+''' ');
        CheckupOvstCDS.FieldByName('ckup_prog_id').Asinteger := progid;
        CheckupOvstCDS.FieldByName('ckup_service_type_id').AsInteger := serviceT;
        CheckupOvstCDS.FieldByName('staff').AsString := UserName;
        CheckupOvstCDS.FieldByName('last_update').AsDateTime := DB_datetime;
        CheckupOvstCDS.FieldByName('pttype').AsString := pttypeCode;

//        if GetSQLData('select count(ckup_pre_visit_doctor) from ckup_pre_visit '+               ///* add doctor
//                      ' where ckup_pre_visit_id = '''+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ') > 0 then
//        begin
//          CheckupOvstCDS.FieldByName('ckup_pre_visit_doctor').AsString := GetSQLData('select ckup_pre_visit_doctor from ckup_pre_visit '+
//                      ' where ckup_pre_visit_id = '''+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ');
//
//          SiMain.LogWarning('Add ckup_pre_visit_doctor in ConfirmVisit ==> '+ CheckupOvstCDS.FieldByName('ckup_pre_visit_doctor').AsString);
//        end;

        if projectID > 0 then
           CheckupOvstCDS.FieldByName('ckup_proj_id').AsInteger := projectID;
        CheckupOvstCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;

        if CheckupOvstCDS.State in [dsedit,dsinsert] then
           CheckupOvstCDS.Post;

        if CheckupOvstCDS.ChangeCount > 0 then
        begin
           HOSxP_UpdateDelta_log(CheckupOvstCDS,'select * from ckup_ovst '+
         ' where vn = '''+FVN+''' ','','',FVN);
           CheckupOvstCDS.MergeChangeLog;
        end;

    CheckupCDS.Edit;
    CheckupCDS.FieldByName('vn').AsString := FVN;
    CheckupCDS.Post;

    preCDS := TClientDataSet.Create(nil);
    preCDS.Data := hosxp_getdataset('select * from ckup_pre_visit '+
    ' where ckup_pre_visit_id = '''+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ');
    if preCDS.RecordCount > 0 then
    begin
       preCDS.edit;
       preCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 2;
       preCDS.FieldByName('ckup_ovst_id').AsInteger :=
           CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger;
       preCDS.Post;
    end;

   if preCDS.ChangeCount > 0 then
   begin
      HOSxP_UpdateDelta_log(preCDS,'select * from ckup_pre_visit '+
    ' where ckup_pre_visit_id = '''+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' '
    ,'','',CheckupCDS.FieldByName('patient_hn').AsString);
     preCDS.MergeChangeLog;
   end;

   preCDS.Free;
   CheckupOvstCDS.Free;

  MedicalStamp(FVN,FVN,progID,'Active');
  if FCheckLab or FCheckXRay then
    THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(FVN,FHN,ProgIcode,'uz',
      CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger)
  else begin
     ProgramLabXrayOrder(FVN,FHN,ProgIcode,
       LabOrderCheck.Checked, XrayOrderCheck.Checked,
       SaleLabCheck.Checked);

  end;

end;

procedure THOSxPCheckupRegisterForm.ConfirmVisitByThread;
var
    FHN, FVN, pttypeCode, ProgIcode, xGuid : String;
    serviceT, projectID, progID, preVisitID ,CkServiceT ,CkptCompid  : integer;
    preCDS, CheckupOvstCDS, pttChargeCDS : TClientDataSet;
    ar:TValueArray;
    vstdatetime : TDatetime;
    tc : TClientDataSet;
    price : double;
    numX, empID : integer;
    reVisit : boolean;
begin

     if cxProgressBar1.Position = cxProgressBar1.Properties.Max then
     begin
        posX := 0;
        cxProgressBar1.Properties.Max := 1;
        cxProgressBar1.Position := posX;
     end;

     if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
     begin
         ShowAccessDenied;
         DoHideProgressDialog;
         Abort;
     end;

       fckupDoctorCode := fdoctor_code;
       if GetHOSVariable('checkup_newvisit_predate') = 'Y' then
       vstdatetime :=  FirstDate.Date
       else
       vstdatetime :=  GetServerDateTime;

       pttypeCode := CheckupCDS.FieldByName('pttype').AsString ;
       progID     := CheckupCDS.FieldByName('ckup_prog_id').AsInteger;
       ProgIcode  := VarToStr(getsqldata('select ckup_prog_icode from ckup_prog '+
       ' where ckup_prog_id = '''+IntToStr(progID)+''' '));

       if not CheckupCDS.FieldByName('ckup_pre_visit_ovstist').IsNull then
           serviceT   := CheckupCDS.FieldByName('ckup_pre_visit_ovstist').AsInteger;  //

       if not CheckupCDS.FieldByName('ckup_service_type_id').IsNull then
           CkServiceT   := CheckupCDS.FieldByName('ckup_service_type_id').AsInteger;  //

       if not CheckupCDS.FieldByName('ckup_patient_comp_id').IsNull then
           CkptCompid   := CheckupCDS.FieldByName('ckup_patient_comp_id').AsInteger; //

       preVisitID := CheckupCDS.FieldByName('ckup_pre_visit_id').AsInteger;
       FHN := CheckupCDS.FieldByName('patient_hn').AsString;

       if progID > 0 then
          projectID := CheckupCDS.FieldByName('ckup_proj_id').AsInteger;


     if FHN = '' then
           Exit;

     FVN := vartostr(getsqldata('select vn from ovst '+
        ' where hn = '''+FHN+''' '+
        ' and '+DateFieldSQL('vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',vstdatetime)+''' '+
        '  '));

     if getsqldata('select count(*) from ckup_ovst '+
     ' where  vn = '''+FVN+''' '+
     ' and ckup_prog_id = '''+IntToStr(progID)+''' ') > 0 then
     begin
          ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
          MessageDlg('ผู้ป่วยมีการส่งตรวจ และเลือก Package นี้แล้ว !!',
          mtWarning,[mbOK],0);
//          cxComboBox1.ItemIndex := 0;
//          cxTextEdit1.Text := FHN;
//
//          Abort;
          Exit;
     end;

//     reVisit := true;
//     repeat
     if (FVN = '') or (not fUseOldVisit) then
      FVN :=  getNewVn(vstdatetime,FHN);

      VisitToHOSxP(FVN,FHN,pttypeCode,vstdatetime,serviceT,preVisitID);

      CheckupCDS.Edit;
      CheckupCDS.FieldByName('vn').AsString := FVN;
      CheckupCDS.Post;
     // set visit ckup_ovst

     CheckupOvstCDS := TClientDataSet.Create(nil);
     CheckupOvstCDS.Data := HOSxP_GetDataset('select * from ckup_ovst '+
       ' where vn = '''+fVN+'''  '+
       ' and ckup_prog_id = '''+IntToStr(ProgID)+''' ');

      if CheckupOvstCDS.RecordCount = 0 then
      begin
        CheckupOvstCDS.Append;
        repeat
          CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger :=
            GetSerialNumber('ckup_ovst_id');
        until GetSQLData('select count(*) from ckup_ovst '+
        ' where ckup_ovst_id = '''+
        CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString+''' ') = 0;
      end else
      begin
          CheckupOvstCDS.Edit;
      end;

      CheckupOvstCDS.FieldByName('vn').AsString := FVN ;
      CheckupOvstCDS.FieldByName('patient_hn').AsString := FHN ;
     try
      CheckupOvstCDS.FieldByName('vstdate').AsDateTime :=
         GetSQLData('select vstdate from ovst where vn = '''+FVN +''' ');
     except
      CheckupOvstCDS.FieldByName('vstdate').AsDateTime := DB_datetime;
     end;
      CheckupOvstCDS.FieldByName('ckup_prog_id').Asinteger := ProgID;
      CheckupOvstCDS.FieldByName('ckup_service_type_id').AsInteger := CkServiceT;   //
      CheckupOvstCDS.FieldByName('ckup_patient_comp_id').AsInteger := CkptCompid;   // add ck_pt_comp_id  2018.1.12
      CheckupOvstCDS.FieldByName('staff').AsString := username;

      try
        CheckupOvstCDS.FieldByName('last_update').AsVariant :=
          GetServerDateTime;
      except

      end;
      CheckupOvstCDS.FieldByName('pttype').AsString := pttypeCode;

      if projectID > 0 then
         CheckupOvstCDS.FieldByName('ckup_proj_id').AsInteger := projectID;

      CheckupOvstCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;

      if CheckupOvstCDS.State in [dsedit,dsinsert] then
         CheckupOvstCDS.Post;

      if CheckupOvstCDS.ChangeCount > 0 then
      begin
         HOSxP_UpdateDelta_log(CheckupOvstCDS,'select * from ckup_ovst '+
          ' where vn = '''+fVN+''' ','ckup_ovst',CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString,fVN);
         CheckupOvstCDS.MergeChangeLog;
      end;

      tc := TClientDataSet.Create(nil);
      tc.Data := hosxp_getdataset('select * from ovst '+
      ' where vn = '''+FVN+''' ');
      if CheckupOvstCDS.RecordCount > 0 then
      begin
        tc.Edit;
        tc.FieldByName('ovstist').AsString := Format('%.2d',[serviceT]);  //
        tc.Post;
      end;

      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc,'select * from ovst '+
      ' where vn = '''+FVN+''' ','','',FVN);
        tc.MergeChangeLog;
      end;
      tc.Free;

      preCDS := TClientDataSet.Create(nil);
      preCDS.Data := hosxp_getdataset('select * from ckup_pre_visit '+
      ' where ckup_pre_visit_id = '''+IntToStr(preVisitID)+''' ');
      if preCDS.RecordCount > 0 then
      begin
         preCDS.edit;
         preCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 2;
         preCDS.FieldByName('ckup_ovst_id').AsInteger :=
            getsqldata('select ckup_ovst_id from ckup_ovst '+
            ' where vn = '''+fVN +''' and ckup_prog_id = '+IntToStr(ProgID)+' ');
//             CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger;
         preCDS.Post;
      end;

     if preCDS.ChangeCount > 0 then
     begin
        HOSxP_UpdateDelta_log(preCDS,'select * from ckup_pre_visit '+
      ' where ckup_pre_visit_id = '''+IntToStr(PreVisitID)+''' '
      ,'','','');
       preCDS.MergeChangeLog;
     end;

      ConfirmVisitCheckupThread(FHN,FVN,pttypeCode,ProgIcode,serviceT,
                     projectID,progID,preVisitID);

    if GetHOSVariable('UPDATE_VISIT_COST_CENTER') = 'Y' then
    begin
      try
       empID := getsqldata('select emp_id from ckup_patient_comp '+
        ' where patient_hn = '''+CheckupOvstCDS.FieldByName('patient_hn').AsString+'''');
      except
       empID := 0;
      end;
      safeLoadPackage('HOSxPEmpCostVisitStampPackage.bpl');
      ExecuteRTTIFunction('HOSxPEmpCostVisitStampUnit.THOSxPEmpCostVisitStamp','EmpCostVisitStampVN',[fvn,EmpID]);
    end;

    MedicalStampThread(FVN,progID);

    if getsqldata('select count(*) from hospital_department '+
    ' where charge_new_patient = ''Y'' ') > 0 then
    begin
      pttChargeCDS := TClientDataSet.Create(nil);
      tc := TClientDataSet.Create(nil);

      pttChargeCDS.Data := HOSxP_GetDataSet('select * from pttype_service_charge '+
      ' where pttype  ='''+pttypeCode+''' and visit_type = ''I'' ');

      pttChargeCDS.First;
      while not pttChargeCDS.Eof do
      begin

       xGuid := GetNewGuid;

       CheckServiceOPDGUID(xGuid,FVN,pttChargeCDS.FieldByName('icode').AsString
          ,1,pttChargeCDS.FieldByName('price').AsCurrency,'');

       tc.Data := HOSxP_GetDataSet('select * from opitemrece '+
           ' where hos_guid = '''+xGuid+''' ') ;

       if tc.RecordCount >0 then
       begin
           tc.Edit;
           tc.FieldByName('paidst').AsString := pttChargeCDS.FieldByName('paidst').AsString;
           tc.FieldByName('income').AsString := pttChargeCDS.FieldByName('income').AsString;
           tc.Post;
       end;

       if tc.ChangeCount > 0 then
       begin

          HOSxP_UpdateDelta_log(tc,'select * from opitemrece '+
          ' where hos_guid = '''+xGuid+''' ','','','') ;
          tc.MergeChangeLog;
       end;

       pttChargeCDS.Next;
      end;

      pttChargeCDS.Free;
      tc.Free;
    end;




     //  set order lab xray
    if FCheckLab or FCheckXRay then
        THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(FVN,FHN,ProgIcode,'PreCkup',
            CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger)
    else
    begin

      simain.LogConditional(true,'set order lab xray');

      simain.LogWarning(PopupMenu1.Items[3].name);

        if LabOrderCheck.Checked then
            VisitLab.Add(FVN+','+FHN+','+ProgIcode);


        OrderLabXRayThread(FVN,FHN,ProgIcode,
           LabOrderCheck.Checked,XrayOrderCheck.Checked,ComboPrint.Text,
                SaleLabCheck.Checked, SaleXrayCheck.Checked,
                CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger) ;

    end;

    if not NoInputCheck.Checked then
    begin
       OpenInput.Clear;
       OpenInput.Values['vn'] := FVN;
       OpenInput.Values['hn'] := FHN;
       OpenInput.Values['ProgICODE'] := ProgIcode;
    end else
      ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);

    UnlockVN(FVN);

   simain.LogConditional(true,'CHECKUP : +++++++++ CHECKUP : Opent Visit Interface FINISH ++++++++++++');
end;

procedure THOSxPCheckupRegisterForm.cxButton1Click(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupRegisterForm.cxButton2Click(Sender: TObject);
begin
  ExportGridToExcel('checkup.xls',cxGrid2,true,true,false,'xls');

  ShellExecute(Handle,'open','checkup.xls',nil,nil,1);
end;

procedure THOSxPCheckupRegisterForm.cxButton3Click(Sender: TObject);
var str : string;
begin
 str := SearchPatientShowActive(0,0);
 if str <> '' then
  cxTextEdit1.Text := str;
// RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxButton4Click(Sender: TObject);
var FCheckupMedicalForm : TCheckupMedicalForm;
begin

//if cxComboBox1.ItemIndex = 1 then
//begin
////    ShowMessage('ItemIndex = 1');
//  SiMain.LogWarning('cxComboBox1.ItemIndex ==> เตรียมส่งตรวจ');
//    exit;
//end;


  fAllVisit := false;
  if CheckupCDS.Active then
    if CheckupCDS.RecordCount = 0 then
       Exit;


// if not CanOfficerTaskAccess('CHECKUP_REPORT','VIEW') then
// begin
//    ShowAccessDenied;
//    Exit;
// end;

//   DoShowProgressDialog('กรุณารอสักครู่',
//  'กำลังเตรียมข้อมูล');

  ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);
  if cxComboBox1.ItemIndex = 1 then    //เตรียมส่งตรวจ
  begin
     if cxComboBox3.ItemIndex = 1  then
     begin
//        DoHideProgressDialog;
        ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
        Exit;
     end;

       if NoInputCheck.Checked then
           ConfirmVisitByThread
       else
       begin
           ConfirmVisitByThread;

       end;

  end else
  begin
    ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
     FCheckupMedicalForm := TCheckupMedicalForm.Create(application);
      try
         FCheckupMedicalForm.HN := CheckupCDS.FieldByName('patient_hn').AsString;
         FCheckupMedicalForm.ProgramListID := CheckupCDS.FieldByName('ckup_prog_id').AsString;
         FCheckupMedicalForm.VN := CheckupCDS.FieldByName('vn').AsString;

         FCheckupMedicalForm.ShowModal;
      finally
        FCheckupMedicalForm.Free;
      end;

  end;
//    DoHideProgressDialog;

  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxButton5Click(Sender: TObject);
var fHOSxPCheckupHistoryEntryFrom : THOSxPCheckupHistoryEntryFrom;
begin
 if CheckupCDS.RecordCount = 0 then
    Exit;

    fHOSxPCheckupHistoryEntryFrom := THOSxPCheckupHistoryEntryFrom.Create(nil);
  try
    fHOSxPCheckupHistoryEntryFrom.HN := CheckupCDS.FieldByName('patient_hn').AsString;
    fHOSxPCheckupHistoryEntryFrom.ShowModal;
  finally
    fHOSxPCheckupHistoryEntryFrom.Free;
  end;
end;

procedure THOSxPCheckupRegisterForm.cxButton8Click(Sender: TObject);
begin
 RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxCheckBox1Click(Sender: TObject);
begin
    cxGridDBTableView1.OptionsView.GroupByBox  := TcxCheckBox(sender).Checked;
end;

procedure THOSxPCheckupRegisterForm.cxComboBox1PropertiesChange(
  Sender: TObject);
begin

  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxComboBox2PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxComboBox3PropertiesChange(
  Sender: TObject);
begin
 RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupRegisterForm.cxGridDBColumn1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
   AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupRegisterForm.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  cxButton4.Click;
end;

procedure THOSxPCheckupRegisterForm.cxLookupComboBox1PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxLookupComboBox2PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxLookupComboBox3PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxLookupComboBox4PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxSpinEdit1PropertiesChange(
  Sender: TObject);
begin
  FirstDate.date :=  EncodeDate(cxSpinEdit1.Value-544,11,1);
  LastDate.date :=  EncodeDate(cxSpinEdit1.Value-543,10,31);
end;

procedure THOSxPCheckupRegisterForm.cxSpinEdit2PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxSpinEdit3PropertiesChange(
  Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.cxTextEdit1PropertiesChange(
  Sender: TObject);
begin
   if Length(cxTextEdit1.Text) = 9 then
     RefreshData;
end;

procedure THOSxPCheckupRegisterForm.FirstDatePropertiesChange(Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if posX > 0 then
   if not (cxProgressBar1.Position = cxProgressBar1.Properties.Max) then
   begin
     MessageDlg('ระบบยังทำงานไม่เสร็จสิ้น !!',mtWarning,[mbok],0);
     Exit;
   end;
   FEndOpenVisit := nil;
   Action := cafree;
   BarCodeList.free;
   BarCodeDone.Free;
   VisitLab.Free;
   OpenInput.Free;
end;

procedure THOSxPCheckupRegisterForm.FormCreate(Sender: TObject);

begin
   ExecuteRTTIFunction('BMSUSBBarCodeReaderUnit.TUSBBarCodeReaderHelper',
      'DoInitBarCodeReader',[]);
   self.CustomGridActive := false;
   BMSUSBBarCodeReaderUnit.USBBarCodeReaderEvent := self.OnBacodeReader;
//   BMSUSBBarCodeReaderUnit.USBBarCodeReaderEvent := tmpBarCode;
    SafeLoadPackage('HOSxPMedicationOrderPackage.bpl');

      GetListFromTableEx4(cxComboBox2.Properties.Items,'select name from sex');
      if MonthOfTheYear(GetServerDate) > 10 then
           cxSpinEdit1.Value := strtoint(FormatDateTime('yyyy',DB_datetime))+544
      else  cxSpinEdit1.Value := strtoint(FormatDateTime('yyyy',DB_datetime))+ 543 ;

      GetListFromTableEx4(cxComboBox3.Properties.Items,'select ckup_visit_status_type_name '+
      ' from ckup_visit_status_type ');

      if cxComboBox3.Properties.Items.Count > 0 then
         cxComboBox3.ItemIndex := 0;

    FirstDate.Date := GetServerDate;
    LastDate.Date := GetserverDate;

    ComboPrint.Properties.Items.Assign(Printer.Printers);
    cxSplitter1.CloseSplitter;
//    FEndLab := CheckLab;
    fEventUpdateData := UpdateDataFromThread;
    fCheckServiceOPDFormThread := TBMSCheckupDM.CheckServiceOPDFormThread;
    FEndOpenVisit := UpdateProgress;
    posX := 0;
    cxProgressBar1.Position := 0;

    AddButtonLogview(JvNavPanelHeader1,'ckup_ovst','');

    BarCodeList := TStringList.Create;
    BarCodeDone := TStringList.Create;
    VisitLab := TStringList.Create;
    BarCodeQ := true;
    OpenInput := TStringList.Create;

    fUseOldVisit := GetHOSVariable('checkup_use_old_visit') = 'Y';

end;

procedure THOSxPCheckupRegisterForm.ImportExcelOutLabXray;
begin
 ExecuteRTTIFunction('HOSxPCheckupImportResultOutLabXrayFormUnit.THOSxPCheckupImportResultOutLabXrayForm','DoShowForm',[])

end;

procedure THOSxPCheckupRegisterForm.LabOrderCheckClick(Sender: TObject);
begin
   if TcxCheckBox(Sender).Checked then
     SaleLabCheck.Checked := false;

end;

procedure THOSxPCheckupRegisterForm.labxray1Click(Sender: TObject);
var i : integer;
begin
//  SMExportToExcel1.FileName := ExtractFileDir(paramstr(0))+'\checkup_out_lab_xray.xlsx';
//
//  ExportOutLabXrayCDS.Data := CheckupCDS.Data;
//
// SMExportToExcel1.Execute;

   ExportGridToExcel('checkup_out_lab_xray.xlsx',cxGrid2,true,true,false,'xls');

  ShellExecute(Handle,'open','checkup_out_lab_xray.xls',nil,nil,1);

end;

procedure THOSxPCheckupRegisterForm.labxray2Click(Sender: TObject);
begin
 ImportExcelOutLabXray;
end;

procedure THOSxPCheckupRegisterForm.LastDatePropertiesChange(Sender: TObject);
begin
 RefreshData;
end;

procedure THOSxPCheckupRegisterForm.MobileLinkClick(Sender: TObject);
begin
//   AddBroadCastMessage('Checkup_HL7:ReSend:'+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString);
end;

procedure THOSxPCheckupRegisterForm.N1Click(Sender: TObject);
begin
// DoShowProgressDialog('กรุณารอสักครู่  ','กำลังส่งตรวจ..');
 SiMain.LogColored(clRed,'N1Click');
 fAllVisit := true;
 CheckupCDS.First;
 while not CheckupCDS.Eof do
 begin
   ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);

     if NoInputCheck.Checked then
        ConfirmVisitByThread
     else
     begin
        ConfirmVisitByThread;
     end;

    Sleep(200);
    Application.ProcessMessages;
     SiMain.LogColored(clRed,'CheckupCDS');
    CheckupCDS.Next;
 end;
 RefreshData;
// DoHideProgressDialog;
end;

procedure THOSxPCheckupRegisterForm.N2Click(Sender: TObject);
var paramList : string;

begin
// if ComboPrint.ItemIndex = -1 then
//           raise Exception.Create('กรุณาเลื่อกเครื่องพิมพ์ !!');

 DoShowProgressDialog('กรุณารอสักครู่  ','กำลังสั่งตรวจ..');
 CheckupCDS.DisableControls;
 CheckupCDS.First;
 while not CheckupCDS.Eof do
 begin
      if CheckupCDS.RecNo = 1 then
         paramList := CheckupCDS.FieldByName('ckup_pre_visit_id').AsString
      else paramList := paramList+','+CheckupCDS.FieldByName(
        'ckup_pre_visit_id').AsString;
      CheckupCDS.Next;
 end;
 CheckupCDS.EnableControls;
 DoHideProgressDialog;
 safeloadpackage('ReportBuilderPackage.bpl');

 ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[paramList,'CHECKUP']);
end;

procedure THOSxPCheckupRegisterForm.N3Click(Sender: TObject);
begin

 safeloadpackage('ReportBuilderPackage.bpl');
 ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[CheckupCDS.FieldByName(
        'ckup_pre_visit_id').AsString,'CHECKUP']);
end;

procedure THOSxPCheckupRegisterForm.N4Click(Sender: TObject);
var paramList : string;
begin
 DoShowProgressDialog('กรุณารอสักครู่  ','กำลังสั่งตรวจ..');
 CheckupCDS.DisableControls;
 CheckupCDS.First;
 while not CheckupCDS.Eof do
 begin
      if CheckupCDS.RecNo = 1 then
         paramList := CheckupCDS.FieldByName('vn').AsString
      else paramList := paramList+','+CheckupCDS.FieldByName(
        'vn').AsString;
      CheckupCDS.Next;
 end;
 CheckupCDS.EnableControls;
 DoHideProgressDialog;
 safeloadpackage('ReportBuilderPackage.bpl');

 ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[paramList,'CHECKUP']);
end;

procedure THOSxPCheckupRegisterForm.N5Click(Sender: TObject);
begin
 SafeLoadPackage('ReportBuilderPackage.bpl');
 ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[CheckupCDS.FieldByName(
        'vn').AsString,'CHECKUP']);
end;

procedure THOSxPCheckupRegisterForm.N7Click(Sender: TObject);
var tc, tc2 : TClientDataSet;
begin
 if MessageDlg('ต้องการยกเลิกเตรียมส่งตรวจ ?',mtConfirmation,mbOKCancel,0) = mrCancel then
     Exit;

 if getsqldata('select ckup_ovst_id from ckup_pre_visit '+
 ' where ckup_pre_visit_id = '''+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ' ) > 0 then
 begin
   MessageDlg('มีการเปิด visit แล้ว',mtConfirmation,[mbOK],0);
   Exit;
 end;
  tc := TClientDataSet.Create(nil);
  tc.Data := HOSxP_GetDataSet('select * from ckup_pre_visit '+
  ' where ckup_pre_visit_id = '''+
  CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ');

  if not (tc.FieldByName('ckup_pre_lab_order_num_list').AsString = '') then
  begin
    RawExecuteSQL_RS('delete from ckup_pre_lab_head '+
    ' where ckup_pre_lab_order_number in ('+tc.FieldByName('ckup_pre_lab_order_num_list').AsString+') ');
    RawExecuteSQL_RS('delete from ckup_pre_lab_order '+
    ' where ckup_pre_lab_order_number in ('+
    tc.FieldByName('ckup_pre_lab_order_num_list').AsString+') ');
    RawExecuteSQL_RS('delete from ckup_pre_lab_order_service '+
    ' where ckup_pre_lab_order_number in ('+
    tc.FieldByName('ckup_pre_lab_order_num_list').AsString+') ');
  end;

  if getsqldata('select count(*) from ckup_mobile_link_list '+
  ' where ckup_pre_visit_id = '+CheckupCDS.FieldByName('ckup_pre_visit_id').AsString) > 0 then
  begin
    tc2 := TClientDataSet.Create(nil);
    tc2.Data := HOSxP_GetDataSet('select * from ckup_mobile_link_list '+
    ' where ckup_pre_visit_id = '+
    CheckupCDS.FieldByName('ckup_pre_visit_id').AsString);
    if tc2.RecordCount > 0 then
    begin
     tc2.edit;
     tc2.FieldByName('ckup_pre_visit_id').AsInteger := 0;
     tc2.FieldByName('pre_visit_success').AsString := 'N';
     tc2.FieldByName('ckup_prog_id').AsInteger := 0;
     tc2.Post;

     if tc2.ChangeCount > 0 then
       HOSxP_UpdateDelta(tc2.Delta,'select * from ckup_mobile_link_list '+
        ' where ckup_mobile_link_list_id = '+
        tc2.FieldByName('ckup_mobile_link_list_id').AsString);
    end;
    tc2.Free;
  end;

  if tc.RecordCount > 0 then
      tc.Delete;
  if tc.ChangeCount >0 then
  begin
     HOSxP_UpdateDelta_log(tc,'select * from ckup_pre_visit '+
      ' where ckup_pre_visit_id = '''+
    CheckupCDS.FieldByName('ckup_pre_visit_id').AsString+''' ','','','');
    tc.MergeChangeLog;
  end;

  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.OnBacodeReader(ReaderCode: String);
var xHN, xVN, rread, leftSQL : string;
    xProgid : integer;
    tsl1,tsl2 : Tstringlist;
    FCheckupMedicalForm : TCheckupMedicalForm;
    i : integer;
begin

     rread := CheckCutNoInt(ReaderCode);

//     if not BarCodeQ then
//     begin
//       if BarCodeList.IndexOf(rread) = -1 then
//          BarCodeList.Add(rread);
//       simain.LogColored(clLime,'Read Barcode for Q : '+inttostr(BarCodeList.Count));
//       Exit;
//     end;

//     BarCodeQ := false;
    ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);

     xHN := copy(rread,1,9);
     if length(rread) > 9 then
     try
        xProgid := strtoint(copy(rread,10,length(rread)));
     except
        xProgid := 0;
     end;

//     ShowMessage(ReaderCode+' tr :'+rread+' hn :'+xHN+' proid:'+IntToStr(xProgid));
    simain.LogColored(clRed,'Barcode : '+rread);

     xVN := '';
     xVN := vartostr(getsqldata('select vn from ovst '+
      ' where hn = '''+xHN+''' '+
      ' and '+DateFieldSQL('vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',db_datetime)+''' '));

     if (xProgid < 1) and (cxComboBox1.ItemIndex = 0) then
     begin
         BarCodeList.Delete(BarCodeList.IndexOf(rread));
         cxTextEdit1.Text := xHN;
         RefreshData;
         cxButton4.Click;
//         BarCodeQ := true;
        ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
        Exit;
     end;

   
    if cxComboBox1.ItemIndex = 1 then
    begin
      if xVN <> '' then
      begin
         if getsqldata('select count(vn) from ckup_ovst '+
        ' where vn = '''+xVN+''' '+
        ' and ckup_prog_id = '''+IntToStr(xProgid)+''' ') > 0 then
         begin
           ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);

            MessageDlg('ผู้ป่วยมีการส่งตรวจ '+
            'และเลือก Package นี้แล้ว !!',
              mtWarning,[mbOK],0);
              BarCodeList.Delete(BarCodeList.IndexOf(rread));
//            BarCodeQ := true;
//            numOftmpBarcode := 0;
            Exit;
         end;
      end;

//      DoShowProgressDialog('กรุณารอสักครู่ ','กำลังส่งตรวจ');
//      CheckupCDS.DisableControls;

//      if LowerCase(sys_db) = 'mysql' then
//         leftSQL := ' left outer join ovstist sv on sv.ovstist = ov.ckup_service_type_id '
//      else leftSQL := ' left outer join ovstist sv on cast(sv.ovstist as integer) = ov.ckup_service_type_id ';

      if LowerCase(sys_db) = 'mysql' then
     leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id '   //*12.1.2018
  else leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id ';

//   ' ,ov.ckup_pre_visit_ovstist,ov.ckup_service_type_id, ov.ckup_pre_visit_id '+        //   ' ,sv.ovstist ckup_service_type_id, ov.ckup_pre_visit_id '+
//    ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id,  ckst.ckup_service_type_name    '+  // ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id, sv.name as ckup_service_type_name    '+


      CheckupCDS.data :=
       hosxp_getdataset('select ov.patient_hn, pt.hn, ov.ckup_pre_visit_id            '+
      ' ,concat(pt.pname,pt.fname,'' '',pt.lname) as ptname,  pt.cid  , ''xxxxxxxxxxxxx'' as vn          '+
      ' ,st.ckup_visit_status_type_name as vn_status, ov.ckup_pre_visit_vstdate as vstdate,  ov.pttype   '+
      ' ,cp.ckup_prog_name, ov.ckup_pre_visit_vsttime vsttime                         '+
      ' ,ov.ckup_pre_visit_ovstist,ov.ckup_service_type_id, ov.ckup_pre_visit_id '+      // ' ,ov.ckup_service_type_id, ov.ckup_visit_status_type_id                        '+
      ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id,  ckst.ckup_service_type_name , ov.ckup_patient_comp_id   '+   // ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id, sv.name as ckup_service_type_name          '+
      ' ,c.ckup_comp_name, ov.ckup_proj_id, pj.ckup_proj_name , pty.name as ptyname   '+
      ' ,'+AgeSQL('pt.birthday')+' as age         '+
       ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name     '+
      ' from  ckup_pre_visit ov                                               '+
      ' left outer join patient pt on ov.patient_hn = pt.hn                   '+
      ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn '+
      ' left outer join ckup_comp c on pc.ckup_comp_id = c.ckup_comp_id       '+
      ' left outer join ckup_visit_status_type st on ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
      ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id     '+
      leftSQL+
      ' left outer join ckup_prog cp on ov.ckup_pre_visit_prog_id = cp.ckup_prog_id '+
      ' left outer join pttype pty on ov.pttype = pty.pttype      '+
      ' where ov.ckup_visit_status_type_id = 1 '+
      ' and ov.patient_hn = '''+xHN+'''        '+
      ' and ov.ckup_pre_visit_prog_id = '''+IntToStr(xprogid)+''' '+
      ' order by  ov.ckup_pre_visit_vstdate desc ');

      CheckupCDS.First;
      if CheckupCDS.RecordCount = 0 then
      begin
         ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
         MessageDlg('ไม่พบรายชื่อผู้ป่วย HN : '+xHN,mtWarning,[mbOK],0);
//         numOftmpBarcode := 0;
      end else
      begin
//          BarCodeQ := true;
          cxButton4.Click;

      end;

      if BarCodeDone.IndexOf(rread) = -1 then
         BarCodeDone.Add(rread);

//      CheckupCDS.EnableControls;
      ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
//      DoHideProgressDialog;
    end else
    begin
     cxTextEdit1.Text := xHN;
     RefreshData;
     ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
     cxButton4.Click;
     cxTextEdit1.Text := '';
    end;


   RefreshData;

//   if BarCodeDone.Count = 1 then
//      CheckOpent;
//   BarCodeQ := true;

end;

procedure THOSxPCheckupRegisterForm.Package1Click(Sender: TObject);
begin
   if not CanOfficerTaskAccess('CHECKUP_REPORT','DELETE') then
   begin
      ShowAccessDenied;
      Exit;
   end else
   begin
    if MessageDlg('ท่านต้องการยกเลิก Package และ Visit ?',mtError,mbOKCancel,0) = mrOk then
    begin
      if getsqldata('select count(*) from ckup_ovst '+
      ' where vn = '''+CheckupCDS.FieldByName('vn').AsString+''' ') > 1 then
      begin
       MessageDlg('Visit นี้มีรายการตรวจสุขภาพมากกว่า 1 รายการ !!'#13+
       ' ยกเลิก Visit ไม่ได้',
        mtWarning,[mbOK],0);

       Exit;
      end;
      DoShowProgressDialog('กำลังยกเลิก','กำลังยกเลิก');
       CancelPackage(CheckupCDS.FieldByName('ckup_ovst_id').AsInteger
          ,CheckupCDS.FieldByName('vn').AsString,true,true);
      DoHideProgressDialog;
    end;
   end;
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.PackageCheckup1Click(Sender: TObject);
begin
   if not CanOfficerTaskAccess('CHECKUP_REPORT','DELETE') then
   begin
      ShowAccessDenied;
      Exit;
   end else
   begin
    if MessageDlg('ท่านต้องการยกเลิก Package ?',mtError,mbOKCancel,0) = mrOk then
    begin
      DoShowProgressDialog('กำลังยกเลิก','กำลังยกเลิก');
       CancelPackage(CheckupCDS.FieldByName('ckup_ovst_id').AsInteger
          ,CheckupCDS.FieldByName('vn').AsString,false,false);
     DoHideProgressDialog;
    end;
   end;
  RefreshData;
end;

procedure THOSxPCheckupRegisterForm.RefreshData;
var DateF,DateL,
   sqlWhere, checkSql, xHN, leftSQL  : string;
   fsex : integer;
begin

    //cxSpinEdit1.Value := strtoint(FormatDateTime('yyyy',DB_datetime))+543;

  DoHideProgressDialog;
  GroupBoxPrint.Visible := cxComboBox1.ItemIndex = 1;
  cxProgressBar1.Visible := GroupBoxPrint.Visible;

//  if cxComboBox1.ItemIndex = 0 then
//      NoInputCheck.Checked := false;
  if (FirstDate.Text = '') or (LastDate.Text = '') then
     Exit;

  cxGridDBTableView1.OptionsView.GroupByBox := cxCheckBox1.Checked;
  DateF := FormatDateTime('yyyy-mm-dd',FirstDate.date);
  DateL := FormatDateTime('yyyy-mm-dd',lastDate.date);


 try
  Screen.Cursor := crHourGlass;
  checkSql := ' ';

  if ageCheckbox.Checked then
      checkSql := checkSql+' and '+agesql('pt.birthday')+
      ' between '''+IntToStr(cxSpinEdit2.Value)+''' and '''+IntToStr(cxSpinEdit3.Value)+''' '
  else checkSql := '';

  fsex := 0;
  if sexCheckbox.Checked and (cxComboBox2.text <> '') then
     fsex := getsqldata('select * from sex where name = '''+cxComboBox2.Text+'''');

  if fsex > 0 then
      checkSql := checkSql+' and pt.sex = '''+IntToStr(fsex)+''' '
  else checkSql := checkSql+' ';

  if CompanyCheck.Checked  then
     checkSql := checkSql+' and c.ckup_comp_name = '+
     ' (case when '''+cxLookupComboBox1.Text+''' = '''' then null else '''+cxLookupComboBox1.text+''' end) ';

  if ProjectCheck.Checked  then
     checkSql := checkSql+' and ov.ckup_proj_id = ('''+vartostr(getsqldata('select ckup_proj_id from ckup_proj '+
      ' where ckup_proj_name = '''+cxLookupComboBox2.Text+''' '))+''') ';

//  if VisitStatusCheck.Checked  then
//     checkSql := checkSql+' and sv.name = '''+cxLookupComboBox4.text+''' ';

   if VisitStatusCheck.Checked  then
     checkSql := checkSql+' and ckst.ckup_service_type_name = '''+cxLookupComboBox4.text+''' ';  //11.1.2018

  if PackageCheck.Checked then
  begin

     if cxComboBox1.ItemIndex = 0 then
        checkSql := checkSql+' and ov.ckup_prog_id = '''+vartostrdef(
       getsqldata('select ckup_prog_id from ckup_prog '+
       ' where ckup_prog_name = '''+cxLookupComboBox3.Text+''' '),'0')+''' '
     else
       checkSql := checkSql+' and ov.ckup_pre_visit_prog_id = '''+vartostrdef(
       getsqldata('select ckup_prog_id from ckup_prog '+
       ' where ckup_prog_name = '''+cxLookupComboBox3.Text+''' '),'0')+''' '
  end;

  if cxComboBox3.Text <> '' then
     checkSql := checkSql+' and st.ckup_visit_status_type_name = '''+cxComboBox3.Text+''' ';

  if cxTextEdit1.Text <> '' then
     checkSql := checksql+' and ov.patient_hn = '''+cxTextEdit1.Text+''' ';

//   if LowerCase(sys_db) = 'mysql' then
//      leftSQL := ' left outer join ovstist sv on sv.ovstist = ov.ckup_service_type_id '
//   else leftSQL := ' left outer join ovstist sv on cast(sv.ovstist as integer) = ov.ckup_service_type_id ';

  if LowerCase(sys_db) = 'mysql' then
     leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id '   //*11.1.2018
  else leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id ';

  CheckupCDS.DisableControls;
  if cxComboBox1.ItemIndex = 0 then
     sqlWhere := ' '
  else if cxComboBox1.ItemIndex = 1 then
  begin
     CheckupCDS.Data := hosxp_getdataset('select co.digital_cert,ov.patient_hn, pt.hn            '+
    ' ,concat(pt.pname,pt.fname,'' '',pt.lname) as ptname,  pt.cid  , ''xxxxxxxxxxxxx'' as vn              '+
    ' ,st.ckup_visit_status_type_name as vn_status, ov.ckup_pre_visit_vstdate as vstdate,  ov.pttype   '+
    ' ,cp.ckup_prog_name, ov.ckup_pre_visit_vsttime vsttime              '+
    ' ,ov.ckup_pre_visit_ovstist,ov.ckup_service_type_id, ov.ckup_pre_visit_id '+        //   ' ,sv.ovstist ckup_service_type_id, ov.ckup_pre_visit_id '+
    ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id,  ckst.ckup_service_type_name  ,ov.ckup_patient_comp_id  '+  // ' ,ov.ckup_pre_visit_prog_id as ckup_prog_id, sv.name as ckup_service_type_name    '+
    ' ,c.ckup_comp_name, ov.ckup_proj_id, pj.ckup_proj_name , pty.name as ptyname        '+
    ' ,'+agesql('pt.birthday')+' as age    '+
    ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
    ' ,e.emp_official_number,case when ov.ckup_ovst_id > 0 then 1 else 0 end visit, ov.ckup_pre_visit_id           '+
    ' from  ckup_pre_visit ov          ' +
    ' left outer join patient pt on ov.patient_hn = pt.hn   and ov.patient_hn is not null                     '+
    ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn     '+
    ' LEFT OUTER JOIN ckup_ovst co  ON co.ckup_ovst_id = ov.ckup_ovst_id  '+
    //and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id '+   // 12.1.2018  and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id
    ' left outer join ckup_comp c on pc.ckup_comp_id = c.ckup_comp_id   '+
    ' left outer join ckup_visit_status_type st on ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
    ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id '+ leftSQL+
    ' left outer join ckup_prog cp on ov.ckup_pre_visit_prog_id = cp.ckup_prog_id '+
    ' left outer join pttype pty on ov.pttype = pty.pttype '+
    ' left outer join emp e on pt.cid = e.emp_cid '+
//    '  left outer join		pttype_company_contact p1 on ov.pttype_company_contact_id=p1.pttype_company_contact_id '+
//    '  left outer join  	company_contact c1 on  c1.company_id = p1.company_id      '+
    ' where  '+DateFieldSQL('ov.ckup_pre_visit_vstdate')+
          ' between '''+datef+''' and '''+datel+''' '+
    ' and ov.ckup_ovst_id is null '+ checkSql +
    ' order by  ov.ckup_pre_visit_id, ov.ckup_pre_visit_vstdate desc ');

     cxButton6.Visible := false;
     cxGridDBTableView1.PopupMenu := nil;
     cxGrid2.SetFocus;
     cxGridDBTableView1Column10.Visible := true;
     cxGridDBTableView1Column9.Visible := true;
     cxbutton4.caption := 'ส่งตรวจรายคน';
     cxButton4.OptionsImage.ImageIndex :=-1;
//     CheckOpent;
  end ;

  if not (cxComboBox1.ItemIndex = 1) then
  begin
     cxGridDBTableView1Column10.Visible := false;
     cxGridDBTableView1Column9.Visible := false;

     cxGridDBTableView1.PopupMenu := PopupMenu3;
      CheckupCDS.Data := hosxp_getdataset('select co.digital_cert,ov.patient_hn, pt.hn, pt.cid            '+
    ' ,concat(pt.pname,pt.fname,'' '',pt.lname) as ptname               '+
    ' ,st.ckup_visit_status_type_name as vn_status, ov.vstdate, ov.vn, ov.pttype   '+
    ' ,cp.ckup_prog_name, ov.ckup_service_type_id  '+
    ' ,ov.ckup_prog_id, ckst.ckup_service_type_name , pty.name as ptyname   '+   // ' ,ov.ckup_prog_id, sv.name as ckup_service_type_name , pty.name as ptyname   '+
    ' ,c.ckup_comp_name, ov.ckup_proj_id, pj.ckup_proj_name   '+
    ' ,'+ageSQL('pt.birthday')+' as age     '+
    ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
    ' ,e.emp_official_number, ov.ckup_result, ov.ckup_ovst_id '+
    ' from  ckup_ovst ov                     '+
    ' left outer join patient pt on ov.patient_hn = pt.hn                         '+
    ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn '+
    ' LEFT OUTER JOIN ckup_ovst co  ON co.ckup_ovst_id = ov.ckup_ovst_id  '+
    //and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id  '+ //2018.1.12  and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id
    ' left outer join ckup_comp c on pc.ckup_comp_id = c.ckup_comp_id             '+
    ' left outer join ckup_visit_status_type st on ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
    ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id           '+
    leftSQL+
    ' left outer join ckup_prog cp on ov.ckup_prog_id = cp.ckup_prog_id           '+
    ' left outer join pttype pty on ov.pttype = pty.pttype                        '+
    ' left outer join emp e on pt.cid = e.emp_cid                                 '+
    ' where  '+DateFieldSQL('ov.vstdate')+' between '''+datef+''' and '''+datel+'''          '
     + sqlWhere+ checkSql + ' order by ov.vstdate desc ');
     cxButton6.Visible := true;
     cxbutton4.caption := 'รายละเอียด';
     cxButton4.OptionsImage.ImageIndex :=3;
  end;
  CheckupCDS.EnableControls;
 finally
   Screen.Cursor := crDefault;
 end;
 if not NoInputCheck.Checked then
   ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
end;

procedure THOSxPCheckupRegisterForm.SaleLabCheckClick(Sender: TObject);
begin
   if TcxCheckBox(Sender).Checked then
     LabOrderCheck.Checked := false;
end;

procedure THOSxPCheckupRegisterForm.SaleXrayCheckClick(Sender: TObject);
begin

  if TcxCheckBox(Sender).Checked then
     XrayOrderCheck.Checked := false;

end;

procedure THOSxPCheckupRegisterForm.SearchHN;
  var fhn, leftSQL : string;
begin
 fhn := cxTextEdit1.Text;
 if fhn = '' then
    Exit;

//  if LowerCase(sys_db) = 'mysql' then
//     leftSQL := ' left outer join ovstist sv on sv.ovstist = ov.ckup_service_type_id '
//  else leftSQL := ' left outer join ovstist sv on cast(sv.ovstist as integer) = ov.ckup_service_type_id ';

  if LowerCase(sys_db) = 'mysql' then
     leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id '   //*11.1.2018
  else leftSQL := ' left outer join ckup_service_type ckst on ckst.ckup_service_type_id = ov.ckup_service_type_id ';

  CheckupCDS.Data := hosxp_getdataset('select ov.patient_hn, pt.hn, pt.cid            '+
  ' ,concat(pt.pname,pt.fname,'' '',pt.lname) as ptname               '+
  ' ,st.ckup_visit_status_type_name as vn_status, ov.vstdate, ov.vn, ov.pttype   '+
  ' ,cp.ckup_prog_name  '+
  ' ,ov.ckup_prog_id , ckst.ckup_service_type_name , pty.name as ptyname   '+  //' ,ov.ckup_prog_id , sv.name as ckup_service_type_name , pty.name as ptyname   '+
  ' ,c.ckup_comp_name, ov.ckup_proj_id, pj.ckup_proj_name    '+
  ' ,'+AgeSQL('pt.birthday')+' as age    '+
  ' , case when pt.sex = ''1'' then ''ชาย'' else ''หญิง'' end as sex_name  '+
  ' from  ckup_ovst ov            '+
  ' left outer join patient pt on ov.patient_hn = pt.hn                         '+
  ' left outer join ckup_patient_comp pc on ov.patient_hn = pc.patient_hn and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id '+  // 2018.1.12 and ov.ckup_patient_comp_id = pc.ckup_patient_comp_id
  ' left outer join ckup_comp c on pc.ckup_comp_id = c.ckup_comp_id   '+
  ' left outer join ckup_visit_status_type st on ov.ckup_visit_status_type_id = st.ckup_visit_status_type_id '+
  ' left outer join ckup_proj pj on ov.ckup_proj_id = pj.ckup_proj_id '+
  leftSQL+
  ' left outer join ckup_prog cp on ov.ckup_prog_id = cp.ckup_prog_id '+
  ' left outer join pttype pty on ov.pttype = pty.pttype '+
  ' where ov.patient_hn = '''+FHN+''' order by ov.vstdate ');

end;


procedure THOSxPCheckupRegisterForm.tmpBarCode(ReadCode: string);
var rread : string;
    i : integer;

begin
   rread := CheckCutNoInt(ReadCode);

   if BarCodeList.IndexOf(rread) = -1 then
        BarCodeList.Add(rread);
     simain.LogColored(clLime,'Read Barcode for Q : '+inttostr(BarCodeList.Count));
     simain.LogColored(clLime,'Read Barcode for Done : '+inttostr(BarCodeDone.Count));
   if  BarCodeList.Count = 1 then
        OnBacodeReader(rread);
//   TBarCodeQThread.ThreadOpenVisit(rread,OnBacodeReader);

end;

procedure THOSxPCheckupRegisterForm.UpdateDataFromThread(delta: Variant;
  sql: string);
 var  tc : TClientDataSet;
 reSave : boolean;
begin
  tc := TClientDataSet.Create(nil);
  tc.Data := delta;

 reSave := true;
 repeat
   try
     HOSxP_UpdateDelta_log(tc,sql,'','','');
     Application.ProcessMessages;
   except
     reSave := false;
   end;
 until reSave;

  simain.LogWarning('CHECKUP : Update by Main +++Success+++ : '+sql);
  tc.Free;
end;

procedure THOSxPCheckupRegisterForm.UpdateProgress(xEnd : Boolean; xHN : string);
var xIndex, xProc : integer;
  function findIndex(xitems : TListItems; aHN : string) : integer;
  var i : integer;
  begin
    result := -1;
    for i := 0 to xitems.Count-1 do
    begin
       if xitems[i].Caption = aHN then
       begin
          result := i;
          Break;
       end;
    end;

  end;
begin

  if xend then
  begin
     xIndex :=  findIndex(cxListView1.Items,xHN);
    if xIndex > -1 then
    begin
      xProc := strtoint(cxListView1.Items[xIndex].SubItems[0]);
      if xProc > 0 then
      begin
         inc(xproc,-1);
         cxListView1.Items[xIndex].SubItems[0] := IntToStr(xProc);
         if xProc = 0 then
           cxListView1.Items.Delete(xIndex);
      end
      else
      begin
        cxListView1.Items.Delete(xIndex);
//        UnlockVN(xx);
      end;

    end;

    if not fAllVisit then
     RefreshData;
//    inc(posX,-1);
    cxProgressBar1.Position := cxProgressBar1.Position+1;
  end
  else begin
    cxSplitter1.OpenSplitter;
    xIndex :=  findIndex(cxListView1.Items,xHN);
    if xIndex = -1 then
    begin
       cxListView1.Items.Add.Caption := xHN;
       xIndex := cxListView1.Items.Count-1;
       xProc := 1;
         cxListView1.Items[xIndex].SubItems.Clear;
         cxListView1.Items[xIndex].SubItems.Add(IntToStr(xproc));
    end else
    begin
     xProc := strtoint(cxListView1.Items[xIndex].SubItems[0]);
     inc(xProc);
     cxListView1.Items[xIndex].SubItems[0] := IntToStr(xproc);
    end;

    if cxProgressBar1.Position = cxProgressBar1.Properties.Max then
       posX := 0;
    inc(posX);
    cxProgressBar1.Properties.Max := posX;

  end;

   simain.LogWarning('CHECKUP : progress max : '+FloatToStr(cxProgressBar1.Properties.Max) +
   ' position : '+floatToStr(cxProgressBar1.Position));

//  if (cxProgressBar1.Position = cxProgressBar1.Properties.Max) and self.Showing then
//       CheckOpent;
end;

procedure THOSxPCheckupRegisterForm.XrayOrderCheckClick(Sender: TObject);
begin
  if TcxCheckBox(Sender).Checked then
     SaleXrayCheck.Checked := false;

end;

{ TBarCodeQThread }

procedure TBarCodeQThread.Execute;
begin
  inherited;
  simain.LogColored(clRed,'Create Q');
  Synchronize(
     procedure
     begin
       fOnOpenVisit( fReaderCode );
     end
    );
end;

class procedure TBarCodeQThread.ThreadOpenVisit(xReaderCode: string;
  xOpenvistiEvent: TOpenVistiEvent);
  var xThread : TBarCodeQThread;
begin
    xThread := TBarCodeQThread.Create(ApplicationDM.ZConnection);
    xThread.FreeOnTerminate := true;
    xThread.OnOpentVisit := xOpenvistiEvent;
    xThread.ReaderCode := xReaderCode;
    xThread.Resume;
end;
 initialization
THOSxPCheckupRegisterForm.classname;
end.
