unit HOSxPCheckupPreDataForMobileUnitListFormUnit;
  //HOSxPCheckupPreDataForMobileUnitListFormUnit.THOSxPCheckupPreDataForMobileUnitListForm
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, HOSxPCheckupStandardHOSxPXE4FormUnit, JvExControls,
  JvNavigationPane, siComp, siLangRT, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, ExtCtrls, cxGroupBox, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Menus,
  StdCtrls, cxButtons, cxLabel, Mask, JvExMask, JvToolEdit, ExportDS, SME2Cell, SME2OLE, DBClient,ComObj, Grids, DBGrids, cxDBLookupComboBox, siauto, Rtti,
  cxCheckBox, cxSplitter, dxDateRanges, dxScrollbarAnnotations;

type

  THOSxPCheckupPreDataForMobileUnitListForm = class(THOSxPCheckupStandardHOSxPXE4Form)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGroupBox1: TcxGroupBox;
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxButton1: TcxButton;
    JvFilenameEdit1: TJvFilenameEdit;
    cxLabel1: TcxLabel;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    ExcelCDS: TClientDataSet;
    ExcelDS: TDataSource;
    cxGrid1DBTableView1cid: TcxGridDBColumn;
    cxGrid1DBTableView1pname: TcxGridDBColumn;
    cxGrid1DBTableView1fname: TcxGridDBColumn;
    cxGrid1DBTableView1lname: TcxGridDBColumn;
    cxGrid1DBTableView1occupation: TcxGridDBColumn;
    cxGrid1DBTableView1occupation_name: TcxGridDBColumn;
    cxGrid1DBTableView1citizenship: TcxGridDBColumn;
    cxGrid1DBTableView1citizenship_name: TcxGridDBColumn;
    cxGrid1DBTableView1birthday: TcxGridDBColumn;
    cxGrid1DBTableView1addrpart: TcxGridDBColumn;
    cxGrid1DBTableView1moopart: TcxGridDBColumn;
    cxGrid1DBTableView1tmbpart: TcxGridDBColumn;
    cxGrid1DBTableView1amppart: TcxGridDBColumn;
    cxGrid1DBTableView1chwpart: TcxGridDBColumn;
    cxGrid1DBTableView1informaddr: TcxGridDBColumn;
    cxGrid1DBTableView1pttype: TcxGridDBColumn;
    cxGrid1DBTableView1pttype_name: TcxGridDBColumn;
    cxGrid1DBTableView1religion: TcxGridDBColumn;
    cxGrid1DBTableView1religion_name: TcxGridDBColumn;
    cxGrid1DBTableView1sex: TcxGridDBColumn;
    cxGrid1DBTableView1nationality: TcxGridDBColumn;
    cxGrid1DBTableView1nationality_name: TcxGridDBColumn;
    cxGrid1DBTableView1package_id: TcxGridDBColumn;
    cxGrid1DBTableView1package_name: TcxGridDBColumn;
    cxGrid1DBTableView1company_id: TcxGridDBColumn;
    cxGrid1DBTableView1company_name: TcxGridDBColumn;
    cxButton4: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGroupBox2: TcxGroupBox;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    HisExcelCDS: TClientDataSet;
    HisExcelDS: TDataSource;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    CheckHist: TcxCheckBox;
    cxGrid2DBTableView1Column3: TcxGridDBColumn;
    cxSplitter1: TcxSplitter;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxButton7: TcxButton;
    SMExportToExcel2: TSMExportToExcel;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    tmpDS: TDataSource;
    tmpCDS: TClientDataSet;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    SMExportToExcel1: TSMExportToExcel;
    procedure FormCreate(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid1DBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxButton4Click(Sender: TObject);
    procedure cxGrid2DBTableView1Column2GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure CheckHistClick(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
  private
    { Private declarations }
    function CheckInt(xStr : string) : boolean;
    procedure RefreshHist(xMoblinkID : integer);

  public
    { Public declarations }
     procedure ExportNoHN(xMoblinkID : integer);
   class procedure DoShowForm;
  end;

  procedure MobileLinkHL7(aLinkCDS:TClientDataSet; aUseExcel:boolean = false; aExcelName : string = '' );
  function ChangeDate(aDateStr: string): TDateTime;

var
  HOSxPCheckupPreDataForMobileUnitListForm: THOSxPCheckupPreDataForMobileUnitListForm;

implementation

uses BMSCheckupDMU, HOSxPDMU, BMSApplicationUtil,
  HOSxPCheckupThreadHL7Unit, ApplicationDMUnit;

{$R *.dfm}
var OpentExcelfinish : Boolean;


function ChangeDate(aDateStr: string): TDateTime;
var  yy,mm,dd : integer;
   fy : boolean;
begin

  simain.LogWarning('Excel Date : '+aDateStr);
   try
    aDateStr := Trim(StringReplace(aDateStr,' ','*',[rfReplaceAll]));
    aDateStr := Trim(StringReplace(aDateStr,'/','*',[rfReplaceAll]));
    aDateStr := Trim(StringReplace(aDateStr,':','*',[rfReplaceAll]));
    aDateStr := Trim(StringReplace(aDateStr,'-','*',[rfReplaceAll]));

    fy := pos(aDateStr,'*') = 5;

    aDateStr := Trim(StringReplace(aDateStr,'*','',[rfReplaceAll]));

     if StrToIntDef(copy(aDateStr,1,4),0) > 2200 then
         yy := StrToIntDef(copy(aDateStr,1,4),0)-543
     else   yy := StrToIntDef(copy(aDateStr,1,4),0);
      mm := StrToIntDef(copy(aDateStr,5,2),0);
      dd := StrToIntDef(copy(aDateStr,7,2),0);

       if mm = 0 then
          mm := 1;

       if dd = 0 then
          dd := 1;

     result := EncodeDate(yy,mm,dd);
   except on E:exception do
    begin
//     raise Exception.Create('Checkup Date Error : ('+IntToStr(yy)+':'+IntToStr(mm)+':'+IntToStr(dd)+') '+e.Message);
      simain.LogWarning('Checkup Date Error : ('+IntToStr(yy)+':'+IntToStr(mm)+':'+IntToStr(dd)+') '+e.Message);
//     DoLogError('Error '+FormatDateTime('hh:nn:ss',Now)+' Migrate Data Convert Date fails '+inttostr(yy)+':'+inttostr(mm)+':'+inttostr(dd));
     result := null;
    end;
   end;

end;

procedure MobileLinkHL7(aLinkCDS:TClientDataset; aUseExcel:Boolean; aExcelName:String);
 var CompCDS, CompPTCDS, PreVCDS, MobCDS, MobLinkCDS : TClientDataSet;
   compID, mobID, linkNum, preID, preNum : integer;
   athread : ThreadCheckupExportHL7;
   reExport, genMoblink : boolean;
begin
 if aLinkCDS.RecordCount = 0 then
 begin
  MessageDlg('Empty Data !!',mtWarning,[mbok],0);
  Exit;
 end;

 CompCDS := TClientDataSet.Create(nil);
 CompPTCDS := TClientDataSet.Create(nil);
 PreVCDS := TClientDataSet.Create(nil);
 MobCDS := TClientDataSet.Create(nil);
 MobLinkCDS := TClientDataSet.Create(nil);

  if aUseExcel then
  begin
    MobCDS.Data := hosxp_getdataset('select * from ckup_mobile_link '+
      ' where excel_file_name = '''+ExtractFileName(aExcelName)+''' ');
  end else
  begin
    MobCDS.Data := hosxp_getdataset('select * from ckup_mobile_link '+
      ' where excel_file_name = '''+aExcelName+''' ');
  end;

  reExport := false;
  if MobCDS.RecordCount > 0 then
  begin
   reExport := true;
   if aUseExcel then
      MessageDlg('เคยนำเข้าไฟล์นี้แล้ว!!',mtInformation ,[mbok],0);
    MobCDS.Edit;
    mobID := MobCDS.FieldByName('ckup_mobile_link_id').AsInteger;
  end else
  begin
    MobCDS.Append;
    repeat
      MobCDS.FieldByName('ckup_mobile_link_id').AsInteger := GetSerialNumber('ckup_mobile_link_id');
    until getsqldata('select count(*) from ckup_mobile_link '+
    ' where ckup_mobile_link_id = '''+ MobCDS.FieldByName('ckup_mobile_link_id').Asstring+''' ') = 0;

    mobID := MobCDS.FieldByName('ckup_mobile_link_id').AsInteger;

    if aUseExcel then
    begin
      MobCDS.FieldByName('use_excel').AsString := 'Y';
      MobCDS.FieldByName('pre_visit_count').AsInteger := 0;
    end else
    begin
     MobCDS.FieldByName('use_excel').AsString := 'N';
     MobCDS.FieldByName('pre_visit_count').AsInteger := aLinkCDS.RecordCount;
    end;
    MobCDS.FieldByName('excel_file_name').AsString := ExtractFileName(aExcelName);

    MobCDS.FieldByName('link_date').AsDateTime := GetServerDate;
    MobCDS.FieldByName('link_doctor').AsString := fdoctor_code;
    MobCDS.FieldByName('link_count').AsInteger := aLinkCDS.RecordCount;
    MobCDS.FieldByName('link_success_count').AsInteger := 0;


    MobCDS.FieldByName('receive_result_count').AsInteger := 0;
    MobCDS.FieldByName('receive_result_success').AsInteger := 0;

  end;

  MobLinkCDS.data := HOSxP_GetDataSet('select * from ckup_mobile_link_list '+
  ' where ckup_mobile_link_id = '''+IntToStr(mobID)+''' ');

  linkNum := 0;
  preNum := 0;
  aLinkCDS.First;

  SiMain.LogSeparator;
  SiMain.LogDebug('company_id:'+aLinkCDS.FieldByName('company_id').AsString);

  while not aLinkCDS.Eof do
  begin
    if aUseExcel then
    begin
       if getsqldata('select count(*) from ckup_comp '+
          ' where ckup_comp_id = '''+aLinkCDS.FieldByName('company_id').AsString+''' ') > 0 then
       begin
          compID := aLinkCDS.FieldByName('company_id').AsInteger;
       end else
       begin
          compID := 998;
          CompCDS.Data := HOSxP_GetDataSet('select * from ckup_comp '+
          ' where ckup_comp_id = '''+IntToStr(compID)+''' ');
          if CompCDS.RecordCount = 0 then
          begin
            CompCDS.Append;
            CompCDS.FieldByName('ckup_comp_id').AsInteger := compID;
            CompCDS.FieldByName('ckup_comp_name').AsString := 'ไม่ระบุองค์กร(Mobile Link)';
            CompCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;
            CompCDS.FieldByName('staff').AsString := username;
            CompCDS.Post;
            if CompCDS.ChangeCount > 0 then
            begin
              HOSxP_UpdateDelta_log(CompCDS,'select * from ckup_comp '+
               ' where ckup_comp_id = '''+IntToStr(compID)+''' ','','','');
              CompCDS.MergeChangeLog;
            end;
          end;
       end;

      CompPTCDS.Data := HOSxP_GetDataSet('select * from ckup_patient_comp '+
      ' where cid = '''+aLinkCDS.FieldByName('cid').AsString+''' ');

      if CompPTCDS.RecordCount > 0 then
      begin
        CompPTCDS.Edit;

      end
      else if length(aLinkCDS.FieldByName('cid').AsString) = 13 then
      begin
        CompPTCDS.Append;
        repeat
          CompPTCDS.FieldByName('ckup_patient_comp_id').AsInteger := GetSerialNumber('ckup_patient_comp_id');
        until getsqldata('select count(*) from ckup_patient_comp '+
        ' where ckup_patient_comp_id = '''+CompPTCDS.FieldByName('ckup_patient_comp_id').AsString+''' ') = 0;

       CompPTCDS.FieldByName('cid').asString := aLinkCDS.FieldByName('cid').asString;


       if not (trim(aLinkCDS.FieldByName('pname').asString) = '') then
         CompPTCDS.FieldByName('ckup_patient_pname').asString := aLinkCDS.FieldByName('pname').asString;
       if not (trim(aLinkCDS.FieldByName('fname').asString) = '') then
         CompPTCDS.FieldByName('ckup_patient_fname').asString := aLinkCDS.FieldByName('fname').asString;
       if not (trim(aLinkCDS.FieldByName('lname').asString) = '') then
         CompPTCDS.FieldByName('ckup_patient_lname').asString := aLinkCDS.FieldByName('lname').asString;
       if not (trim(aLinkCDS.FieldByName('birthday').asString) = '') then
         CompPTCDS.FieldByName('ckup_patient_birthdate').AsDateTime := aLinkCDS.FieldByName('birthday').AsDateTime;

       CompPTCDS.FieldByName('ckup_patient_comp_active').AsString := 'Y';
       CompPTCDS.FieldByName('ckup_patient_comp_regdate').AsDateTime := GetServerDate;
       CompPTCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;
       CompPTCDS.FieldByName('staff').AsString := username;
       CompPTCDS.FieldByName('ckup_patient_comp_type_id').AsInteger := 1;
       CompPTCDS.FieldByName('ckup_comp_id').AsInteger := compID;

      end else
      begin
        aLinkCDS.Next;
        Continue;
      end;

      if CompPTCDS.State in [dsinsert,dsedit] then
      begin
        CompPTCDS.FieldByName('patient_hn').asString := VarToStr(getsqldata('select hn from patient '+
       ' where cid = '''+aLinkCDS.FieldByName('cid').asString+''' '));
       // CompPTCDS.FieldByName('ckup_comp_id').AsInteger := compID;
        CompPTCDS.Post;
      end;

      if CompPTCDS.ChangeCount > 0 then
      begin
       HOSxP_UpdateDelta_log(CompPTCDS,'select * from ckup_patient_comp '+
          ' where cid = '''+aLinkCDS.FieldByName('cid').AsString+''' ','','','');
//       CompPTCDS.MergeChangeLog;
      end;
    end
    else begin
      CompPTCDS.Data := HOSxP_GetDataSet('select * from ckup_patient_comp '+
      ' where ckup_patient_comp_id = '''+aLinkCDS.FieldByName('ckup_patient_comp_id').AsString+''' ');
    end;


    preID := 0;
    MobLinkCDS.First;
    if reExport then
    begin
     genMoblink := not MobLinkCDS.Locate('ckup_patient_comp_id',
      CompPTCDS.FieldByName('ckup_patient_comp_id').AsInteger,[]);
    end else
    begin
     genMoblink := not MobLinkCDS.Locate('ckup_patient_comp_id;ckup_prog_id',
        VarArrayOf([CompPTCDS.FieldByName('ckup_patient_comp_id').AsInteger,
        aLinkCDS.FieldByName('package_id').AsString]),[]);
    end;

    if genMoblink then
    begin
     MobLinkCDS.Append;

     repeat
        MobLinkCDS.FieldByName('ckup_mobile_link_list_id').AsInteger := GetSerialNumber('ckup_mobile_link_list_id');
     until getsqldata('select count(*) from ckup_mobile_link_list '+
     ' where ckup_mobile_link_list_id = '''+MobLinkCDS.FieldByName('ckup_mobile_link_list_id').AsString+''' ') = 0;

     if (CompPTCDS.FieldByName('patient_hn').asString = '') or (length(CompPTCDS.FieldByName('cid').asString) < 13)
     or (getsqldata('select count(*) from ckup_prog '+
     ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' ') = 0) then
        MobLinkCDS.FieldByName('link_success').AsString := 'N'
     else begin
      MobLinkCDS.FieldByName('link_success').AsString := 'Y';
      inc(linkNum);

       if aUseExcel then
       begin
         preID := PackagePreVisit(CompPTCDS.FieldByName('patient_hn').asString,
           aLinkCDS.FieldByName('package_id').AsInteger,'01',
           getsqldata('select ckup_prog_icode from ckup_prog '+
           ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' '),
           aLinkCDS.FieldByName('pttype').AsString,'','',
           aLinkCDS.FieldByName('register_date').AsDateTime+EncodeTime(random(9)+6,30,00,00),
           0,compID,0  );
         inc(preNum);
       end else
       begin
        preID := aLinkCDS.FieldByName('ckup_pre_visit_id').AsInteger;
       end;
     end;

     if trim(aLinkCDS.FieldByName('flg_register').AsString) = '0' then
         MobLinkCDS.FieldByName('flg_register').AsInteger := 0
     else
         MobLinkCDS.FieldByName('flg_register').AsInteger := 1;

//     MobLinkCDS.FieldByName('receive_hl7_file')
      MobLinkCDS.FieldByName('read_file').AsString := 'N';

    end else
    begin
     MobLinkCDS.Edit;

     if (CompPTCDS.FieldByName('patient_hn').asString = '') or (length(CompPTCDS.FieldByName('cid').asString) < 13)
     or (getsqldata('select count(*) from ckup_prog '+
     ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' ') = 0) then
        MobLinkCDS.FieldByName('link_success').AsString := 'N'
     else begin
      MobLinkCDS.FieldByName('link_success').AsString := 'Y';
      inc(linkNum);
       if aUseExcel and (MobLinkCDS.FieldByName('pre_visit_success').AsString = 'N') then
       begin
         preID := PackagePreVisit( CompPTCDS.FieldByName('patient_hn').asString,
           aLinkCDS.FieldByName('package_id').AsInteger,'01',
           getsqldata('select ckup_prog_icode from ckup_prog '+
           ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' '),
           aLinkCDS.FieldByName('pttype').AsString,'','',aLinkCDS.FieldByName('register_date').AsDateTime,
           0,compID,0  );
         inc(preNum);
       end else
       begin
        if MobLinkCDS.FieldByName('pre_visit_success').AsString = 'Y' then
          preID := PackagePreVisit( CompPTCDS.FieldByName('patient_hn').asString,
           aLinkCDS.FieldByName('package_id').AsInteger,'01',
           getsqldata('select ckup_prog_icode from ckup_prog '+
           ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' '),
           aLinkCDS.FieldByName('pttype').AsString,'','',aLinkCDS.FieldByName('register_date').AsDateTime,
           0,compID,MobLinkCDS.FieldByName('ckup_pre_visit_id').AsInteger )
        else
          preID := PackagePreVisit( CompPTCDS.FieldByName('patient_hn').asString,
           aLinkCDS.FieldByName('package_id').AsInteger,'01',
           getsqldata('select ckup_prog_icode from ckup_prog '+
           ' where ckup_prog_id = '''+aLinkCDS.FieldByName('package_id').AsString+''' '),
           aLinkCDS.FieldByName('pttype').AsString,'','',aLinkCDS.FieldByName('register_date').AsDateTime,
           0,compID,aLinkCDS.FieldByName('ckup_pre_visit_id').AsInteger);
       end;

     end;

    end;

    MobLinkCDS.FieldByName('pre_visit_success').AsString := 'N';
    MobLinkCDS.FieldByName('ckup_prog_id').AsInteger := aLinkCDS.FieldByName('package_id').AsInteger;
    MobLinkCDS.FieldByName('pttype').AsString := aLinkCDS.FieldByName('pttype').AsString;
    MobLinkCDS.FieldByName('ckup_patient_comp_id').AsInteger := CompPTCDS.FieldByName('ckup_patient_comp_id').AsInteger;
    MobLinkCDS.FieldByName('ckup_mobile_link_id').AsInteger := mobID;

    if preID > 0 then
    begin
      MobLinkCDS.FieldByName('ckup_pre_visit_id').AsInteger := preID;
      MobLinkCDS.FieldByName('pre_visit_success').AsString := 'Y';
    end;

    MobLinkCDS.Post;

    Application.ProcessMessages;
    aLinkCDS.Next;
  end;

  if MobLinkCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(MobLinkCDS,'select * from ckup_mobile_link_list '+
    ' where ckup_mobile_link_id = '''+IntToStr(mobID)+''' ','','',mobID);

  end;

  if MobCDS.State in [dsinsert, dsedit] then
  begin

    if aUseExcel then
    begin
       MobCDS.FieldByName('link_success_count').AsInteger := linkNum;
       MobCDS.FieldByName('pre_visit_count').AsInteger := StrToInt(VarToStrDef(
       getsqldata('select count(*) from ckup_mobile_link_list '+
       ' where ckup_mobile_link_id = '''+IntToStr(mobID)+''' and  pre_visit_success = ''Y'' '),'0'));
    end
    else begin
     MobCDS.FieldByName('pre_visit_count').AsInteger := aLinkCDS.RecordCount;
     MobCDS.FieldByName('link_success_count').AsInteger := aLinkCDS.RecordCount;
    end;

    MobCDS.FieldByName('staff').AsString := username;
    MobCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;

    MobCDS.Post;
    if MobCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(MobCDS,'select * from ckup_mobile_link '+
      ' where ckup_mobile_link_id = '''+IntToStr(mobID)+''' ','','','');
      MobCDS.MergeChangeLog;
    end;

  end;

  athread :=  ThreadCheckupExportHL7.Create(ApplicationDM.ZConnection);
  athread.StopThread := false;
  athread.CDSData := MobLinkCDS.Data;
  athread.EventFinishThread := TBMSCheckupDM.MobileLinkHL7Done;
  athread.FreeOnTerminate := true;
  athread.Resume;
  MobLinkCDS.MergeChangeLog;

  if Assigned(HOSxPCheckupPreDataForMobileUnitListForm) then
  begin
    HOSxPCheckupPreDataForMobileUnitListForm.ExportNoHN(mobID);
  end;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.CheckHistClick(
  Sender: TObject);
begin
  if TcxCheckBox(Sender).Checked then
  begin
    cxGroupBox2.Visible := true;
    HisExcelCDS.Data := HOSxP_GetDataSet('select * from ckup_mobile_link '+
     ' order by link_date desc');
    HisExcelCDS.First;
    RefreshHist(HisExcelCDS.FieldByName('ckup_mobile_link_id').AsInteger);
  end else
  begin
    cxGroupBox2.Visible := false;
    ExcelCDS.Close;
  end;
end;

function THOSxPCheckupPreDataForMobileUnitListForm.CheckInt(
  xStr: string): boolean;
  var x : integer;
begin
  SiMain.LogWarning(xStr);
  if xStr = '' then
  begin
   result := false;
   Exit;
  end
  else result := true;

  length(xStr);
  for x := 0 to length(xStr)-1 do
  begin
   try
    SiMain.LogWarning(xStr[x]);
    strtoint(xStr[x]);
   except on e:exception do
     begin
       simain.LogFatal(e.Message);
       result := false;
       break;
     end;
   end;
  end;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton1Click(
  Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton2Click(
  Sender: TObject);
 var
  Excel,WorkSheetCell : Variant;
  Rows, Cols, i,j, chkEmpt : integer;
  xerr : boolean;
  ErrStr : string;
begin
  if not FileExists(JvFilenameEdit1.FileName) then
  begin
    MessageDlg('ไม่พบ File ',mtWarning,[mbok],0);
    Exit;
  end;
  Screen.Cursor := crHourGlass;
  CheckHist.Checked := false;
  self.Enabled := false;

  Excel := CreateOleObject('Excel.Application');
  Excel.Workbooks.Open(JvFilenameEdit1.FileName);

  ExcelCDS.data := hosxp_getdataset('select '+
  ' cid,pname,fname,lname,occupation,"" as occupation_name, '+
  ' birthday,addrpart,moopart,tmbpart,amppart,chwpart, '+
  ' informaddr,pttype,"" as pttype_name,religion,"" as religion_name,sex,'+
  ' citizenship,"" as citizenship_name,nationality,"" as nationality_name, '+
  ' 0 as package_id,"" as package_name,0 as company_id,"" as company_name, '+
  ' 1 as flg_register, current_date as register_date, '+
  ' "Y" as cid_chk '+
  '  '+
  ' from patient where 0>1' );

  WorkSheetCell := Excel.ActiveSheet;

  Cols := ExcelCDS.FieldCount-1;//WorkSheetCell.UsedRange.Columns.count;
  Rows := WorkSheetCell.UsedRange.Rows.count;
  xerr := false;
  for i := 1 to Rows do
  begin

     if i > 1 then
      ExcelCDS.Append;

     chkEmpt := 0;
     for j := 1 to Cols do
     begin
      if i > 1 then
      begin
        if  vartostr(WorkSheetCell.Cells[i,j].value) = '' then
        begin
            inc(chkEmpt);
        end;

        try
         if WorkSheetCell.Cells[1,j].value = 'flg_register' then
         begin
           if (VarToStr(WorkSheetCell.Cells[i,j].value) = '') or (WorkSheetCell.Cells[i,j].value = 1) then
              ExcelCDS.FieldValues[WorkSheetCell.Cells[1,j].value] := 1
           else
              ExcelCDS.FieldValues[WorkSheetCell.Cells[1,j].value] := 0;
         end else
         if WorkSheetCell.Cells[1,j].value = 'register_date' then
         begin
           try
             FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value);

           except
              xerr := true;
           end;

           if xerr then
           begin

            ErrStr := 'Format วันที่ไม่ถูกต้อง'#13'หรือมีเว้นวรรคในวันที่ !! ';
            Break;
           end;
           if ChangeDate(FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value)) = Null then
           begin

            Break;
           end else
            ExcelCDS.FieldValues[WorkSheetCell.Cells[1,j].value] :=
               ChangeDate(FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value));
         end else
         if WorkSheetCell.Cells[1,j].value = 'birthday' then
         begin

           try
             FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value);
           except
              xerr := true;
           end;

           if xerr then
           begin

            ErrStr := 'Format วันที่ไม่ถูกต้อง'#13'หรือมีเว้นวรรคในวันที่ !! ';
            Break;
           end;

           if ChangeDate(FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value)) = Null then
           begin
            Break;
           end else
            ExcelCDS.FieldValues[WorkSheetCell.Cells[1,j].value] :=
               ChangeDate(FormatDateTime('yyyy-mm-dd',WorkSheetCell.Cells[i,j].value));
         end else
          ExcelCDS.FieldValues[WorkSheetCell.Cells[1,j].value] :=
            WorkSheetCell.Cells[i,j].value;



        except
          begin
            xerr := true;
            ErrStr :=  'โครงสร้างไฟล์ไม่ตรงกัน';
            Break;
          end;
        end;

      end;

//       SiMain.LogWarning('Checkup Import excel :'+WorkSheetCell.Cells[1,j].value);
//      StringGrid1.Cells[i,j] := WorkSheetCell.Cells[j,i].value;
     end;

     if chkEmpt = Cols then
     begin
         ExcelCDS.Cancel;
         Break;
     end;

     if xerr then
     begin
       MessageDlg(ErrStr,mtError,[mbok],0);
       Break;
     end;

     if i > 1 then
     begin
      if not (length(ExcelCDS.FieldByName('cid').AsString) = 13 ) then
       ExcelCDS.FieldByName('cid_chk').AsString := 'N';
       ExcelCDS.Post;
     end;
            SiMain.LogDebug('cid:'+ExcelCDS.FieldByName('cid').AsString);
            SiMain.LogDebug('company_id:'+ExcelCDS.FieldByName('company_id').AsString);
            SiMain.LogDebug('company_name:'+ExcelCDS.FieldByName('company_name').AsString);

//     if (i mod 10) = 0 then
//         Application.ProcessMessages;
  end;

  self.Enabled := true;
  Screen.Cursor := crDefault;
  Excel.Workbooks.close;
  try
    ExitProcess(Excel);
  except
  end;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton3Click(
  Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  SMExportToExcel1.FileName := GetTempDir+'HOSxP XE Checkup Import.xlsx';
  ExcelCDS.data := hosxp_getdataset('select '+
  ' cid,pname,fname,lname,occupation,"" as occupation_name, '+
  ' birthday,addrpart,moopart,tmbpart,amppart,chwpart, '+
  ' informaddr,pttype,"" as pttype_name,religion,"" as religion_name,sex,'+
  ' citizenship,"" as citizenship_name,nationality,"" as nationality_name, '+
  ' 0 as package_id,"" as package_name,0 as company_id,"" as company_name, '+
  ' 1 as flg_register , '+FormatDateTime('yyyy-mm-dd',date)+' as register_date '+
  ' from patient where 0>1' );
  SMExportToExcel1.Execute;
  Screen.Cursor := crDefault;

end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton4Click(
  Sender: TObject);
begin
  if CheckHist.Checked then
  begin
   if pos('.xlsx',HisExcelCDS.FieldByName('excel_file_name').AsString) > 0 then
    MobileLinkHL7(ExcelCDS,true,
     HisExcelCDS.FieldByName('excel_file_name').AsString)
    else  MobileLinkHL7(ExcelCDS,false,
     HisExcelCDS.FieldByName('excel_file_name').AsString)
  end
  else begin
    HOSxPCheckupPreDataForMobileUnitListForm := self;
    MobileLinkHL7(ExcelCDS,true,JvFilenameEdit1.FileName);

  end;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton5Click(
  Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  SMExportToExcel2.FileName := GetTempDir+'HOSxP XE Checkup Package.xlsx';
  tmpCDS.data := hosxp_getdataset('select ckup_prog_id, ckup_prog_name from ckup_prog where ckup_prog_active = ''Y'' ' );
  SMExportToExcel2.Execute;
  Screen.Cursor := crDefault;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton6Click(
  Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  SMExportToExcel2.FileName := GetTempDir+'HOSxP XE Checkup Company.xlsx';
  tmpCDS.data := hosxp_getdataset('select ckup_comp_id, ckup_comp_name from ckup_comp');
  SMExportToExcel2.Execute;
  Screen.Cursor := crDefault;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton7Click(
  Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  SMExportToExcel2.FileName := GetTempDir+'HOSxP XE Checkup Pttype.xlsx';
  tmpCDS.data := hosxp_getdataset('select pttype,name from pttype ' );
  SMExportToExcel2.Execute;
  Screen.Cursor := crDefault;

end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxButton8Click(
  Sender: TObject);
begin
  inherited;
   SMExportToExcel1.KeyGenerator := 'HOSxP Checkup HN Not Found';
   SMExportToExcel1.FileName := GetTempDir+'HOSxP Checkup Import HN Not Found.xlsx';
   SMExportToExcel1.Execute;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
// if AViewInfo.GridRecord.Values[Sender.Items[1].Index] = 'Y' then
//    Canvas.Brush.Color := clRed;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxGrid2DBTableView1Column2GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  RefreshHist(HisExcelCDS.FieldByName('ckup_mobile_link_id').AsInteger);
end;

class procedure THOSxPCheckupPreDataForMobileUnitListForm.DoShowForm;
var fform : THOSxPCheckupPreDataForMobileUnitListForm;
begin
   fform := THOSxPCheckupPreDataForMobileUnitListForm.Create(application);
   try
    fform.Show;
   finally
//    fform.Free;
   end;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.ExportNoHN(
  xMoblinkID: integer);
begin
  Screen.Cursor := crHourGlass;
   ExcelCDS.Data :=  HOSxP_GetDataSet('select l.ckup_prog_id package_id, l.pttype, c.ckup_comp_id company_id, '+
  ' case when c.ckup_patient_pname is null then p.pname else c.ckup_patient_pname end pname, '+
  ' case when c.ckup_patient_fname is null then p.fname else c.ckup_patient_fname end fname, '+
  ' case when c.ckup_patient_lname is null then p.lname else c.ckup_patient_lname end lname,  '+
  ' case when c.ckup_patient_birthdate is null then p.birthday else c.ckup_patient_birthdate end birthday, '+
  ' c.cid,oc.occupation, oc.name occupation_name, pt.name pttype_name, re.religion, re.name religion_name, '+
  ' pg.ckup_prog_name package_name, cp.ckup_comp_name company_name, p.sex, cz.name citizenship_name,   '+
  ' p.addrpart,p.moopart,p.chwpart,th1.name amppart,th2.name tmbpart '+
  ' from ckup_mobile_link_list l '+
  ' left join ckup_patient_comp c on l.ckup_patient_comp_id = c.ckup_patient_comp_id '+
  ' left join patient p on c.cid = p.cid '+
  ' left join occupation oc on p.occupation = oc.occupation '+
  ' left join pttype pt on l.pttype = pt.pttype '+
  ' left join religion re on p.religion = re.religion '+
  ' left join ckup_prog pg on l.ckup_prog_id = pg.ckup_prog_id '+
  ' left join ckup_comp cp on c.ckup_comp_id = cp.ckup_comp_id '+
  ' left join nationality cz on p.citizenship = cz.nationality '+
  ' left join thaiaddress th1 on p.amppart = th1.amppart and p.chwpart = th1.chwpart and th1.codetype = ''2'' '+
  ' left join thaiaddress th2 on p.tmbpart = th2.tmbpart and p.amppart = th2.amppart '+
  '       and p.chwpart = th2.chwpart and th2.codetype = ''3'' '+
  ' where l.ckup_mobile_link_id = '''+inttostr(xMoblinkID)+''' '+
  ' and p.hn is null ');

  if ExcelCDS.RecordCount > 0 then
  begin
   MessageDlg('มีผู้ตรวจที่ไม่มี OPD Card จำนวน '+inttostr(ExcelCDS.RecordCount)+' รายการ'
    ,mtWarning,[mbok],0);

   SMExportToExcel1.KeyGenerator := 'HOSxP Checkup HN Not Found';
   SMExportToExcel1.FileName := GetTempDir+'HOSxP Checkup Import HN Not Found.xlsx';
   SMExportToExcel1.Execute;

  end;
  Screen.Cursor := crDefault;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.FormClose(
  Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure THOSxPCheckupPreDataForMobileUnitListForm.FormCreate(
  Sender: TObject);
begin
  AddButtonLogview(JvNavPanelHeader1,'','');
//  SafeLoadPackage('HOSxPCheckupHL7GatewayPackage.bpl');
//  HisExcelCDS.Data := HOSxP_GetDataSet('select * from ckup_mobile_link '+
//  ' order by link_date desc');
  HOSxPCheckupPreDataForMobileUnitListForm := self;
end;


procedure THOSxPCheckupPreDataForMobileUnitListForm.RefreshHist(xMoblinkID : integer);
begin
  if not CheckHist.Checked then
    Exit;

  if not HisExcelCDS.Active then
     Exit;

  ExcelCDS.Data :=  HOSxP_GetDataSet('select p.hn as patient_hn,l.ckup_prog_id package_id, l.pttype,'+
  ' c.ckup_comp_id company_id, '+
  ' case when c.ckup_patient_pname is null then p.pname else c.ckup_patient_pname end pname, '+
  ' case when c.ckup_patient_fname is null then p.fname else c.ckup_patient_fname end fname, '+
  ' case when c.ckup_patient_lname is null then p.lname else c.ckup_patient_lname end lname,  '+
  ' case when c.ckup_patient_birthdate is null then p.birthday else c.ckup_patient_birthdate end birthday, '+
  ' c.cid,oc.occupation, oc.name occupation_name, pt.name pttype_name,re.religion, re.name religion_name, '+
  ' pg.ckup_prog_name package_name, cp.ckup_comp_name company_name, p.sex, cz.name citizenship_name,   '+
  ' p.addrpart,p.moopart,p.chwpart,th1.name amppart,th2.name tmbpart, ' +
  ' l.flg_register , v.ckup_pre_visit_vstdate as register_date '+
  ' from ckup_mobile_link_list l '+
  ' left join ckup_pre_visit v on l.ckup_pre_visit_id = v.ckup_pre_visit_id '+
  ' left join ckup_patient_comp c on l.ckup_patient_comp_id = c.ckup_patient_comp_id '+
  ' left join patient p on c.cid = p.cid '+
  ' left join occupation oc on p.occupation = oc.occupation '+
  ' left join pttype pt on l.pttype = pt.pttype '+
  ' left join religion re on p.religion = re.religion '+
  ' left join ckup_prog pg on l.ckup_prog_id = pg.ckup_prog_id '+
  ' left join ckup_comp cp on c.ckup_comp_id = cp.ckup_comp_id '+
  ' left join nationality cz on p.citizenship = cz.nationality '+
  ' left join thaiaddress th1 on p.amppart = th1.amppart and p.chwpart = th1.chwpart and th1.codetype = ''2'' '+
  ' left join thaiaddress th2 on p.tmbpart = th2.tmbpart and p.amppart = th2.amppart and p.chwpart = th2.chwpart '+
  '     and th2.codetype = ''3'' '+
  ' where ckup_mobile_link_id = '''+inttostr(xMoblinkID)+''' ');

end;

end.
