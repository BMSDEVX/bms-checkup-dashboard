unit BMSCheckupDMU;

interface

uses
  windows, SysUtils, Forms, Classes, Variants, DB, MemDS, DBAccess, MyAccess,
  Provider, DBClient, IniFiles,
  dialogs, dxLayoutLookAndFeels, ImgList, Controls,
  cxTextEdit, Rtti, ShellAPI, DateUtils, cxClasses, SiAuto,
  cxGraphics, cxGroupBox, JvErrorIndicator, JvComponentBase, JvValidators,
  StdCtrls,
  BMSApplicationutil, BMSApplicationLicenseKeyUtil, JvAppStorage,
  JvAppIniStorage, Graphics, BMSEncryptionUtil, BMSApplicationConstUnit,
  cxImageList, AppEvnts;

var
  FUserLogin, FDepartmentCode, _Fhcode, FDM_Clinic_Code, fDepName: string;
  FLabXrayOrder, FVNToHOSxP, FVNFromHOSxP, FShowMedicalAfterSave,
    FServiceAllDepcode, FCheckLab, FCheckXRay, FCutPricePackage,
    FSplitLabFormWithItemsGroup: boolean;
  FDoctorSTDID, fhospDepID: integer;
  fckupDoctorCode, FcomputerName: string;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}

type
  TBMSCheckupDM = class(TDataModule)
    CheckupGroupCDS: TClientDataSet;
    CheckupGroupDS: TDataSource;
    CheckupTmpCDS: TClientDataSet;
    CheckupTmpDS: TDataSource;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutSkinLookAndFeel1: TdxLayoutSkinLookAndFeel;
    serviceTypeCDS: TClientDataSet;
    serviceTypeDS: TDataSource;
    visitStatusCDS: TClientDataSet;
    visitStatusDS: TDataSource;
    chwCDS: TClientDataSet;
    chwDS: TDataSource;
    ampCDS: TClientDataSet;
    ampDS: TDataSource;
    tmbCDS: TClientDataSet;
    tmbDS: TDataSource;
    incomeCDS: TClientDataSet;
    incomeDS: TDataSource;
    ProgramCDS: TClientDataSet;
    ProgramDS: TDataSource;
    NondrugItemsCDS: TClientDataSet;
    NondrugItemsDS: TDataSource;
    ProgDetailTypeCDS: TClientDataSet;
    ProgDetailTypeDS: TDataSource;
    LabItemsCDS: TClientDataSet;
    LabItemsDS: TDataSource;
    PttypeCDS: TClientDataSet;
    PttypeDS: TDataSource;
    CheckupPositionCDS: TClientDataSet;
    CheckupPositionDS: TDataSource;
    checkupPatientTypeCDS: TClientDataSet;
    CheckupPatientTypeDS: TDataSource;
    ResonNoMensesCDS: TClientDataSet;
    ResonNoMensesDS: TDataSource;
    cxImageList1: TcxImageList;
    VATypeCDS: TClientDataSet;
    VATypeDS: TDataSource;
    ChkProjectCDS: TClientDataSet;
    ChkProjectDS: TDataSource;
    ChkCompanyCDS: TClientDataSet;
    ChkCompanyDS: TDataSource;
    KSKDepCDS: TClientDataSet;
    KSKDepDS: TDataSource;
    JvValidationSummary1: TJvValidationSummary;
    JvErrorIndicator1: TJvErrorIndicator;
    LeadLabTypeCDS: TClientDataSet;
    LeadLabTypeDS: TDataSource;
    JvValidators1: TJvValidators;
    EarAbnormalTypeCDS: TClientDataSet;
    EarAbnormalTypeDS: TDataSource;
    EmpPositionCDS: TClientDataSet;
    EmpPositionDS: TDataSource;
    dxLayoutSkinLookAndFeel2: TdxLayoutSkinLookAndFeel;
    PosSTDCDS: TClientDataSet;
    PosSTDDS: TDataSource;
    JvAppIniFileStorage1: TJvAppIniFileStorage;
    DoctorCDS: TClientDataSet;
    DoctorDS: TDataSource;
    CkServiceTypeCDS: TClientDataSet;
    CkServiceTypeDS: TDataSource;
    ApplicationEvents1: TApplicationEvents;
    procedure DataModuleCreate(Sender: TObject);
    procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
  private
    { Private declarations }
    procedure CheckConnection;
    procedure StartCDS;

    procedure SaveOption;
  public

    procedure LoadOption;
    { Public declarations }
    class function DMGetDoctorPosSTDDataset(xFormName: string): Variant;
    class procedure CheckServiceOPDFormThread(xGuid, xVN, xIcode: string;
      xQty: integer; xPrice: Currency; xItemType: string);
    class procedure MobileLinkHL7Done(Sender: TObject);
    class procedure HOSxP_UpdateDelta_fromThread(xDelta: Variant; xSql: string);
  end;

type
  TCheckDetailType = class
  public
    DetailTypeID: integer;
    ItemsCode: Variant;
    LinkCode: string;

  end;

function GetNewGuid: string;
function add_0(xx: string; add_0: integer): string;
procedure CheckSave(Validator: TJvValidators);
procedure SearchDialogShow(Fcxedittext: TcxTextEdit; fleft, ftop: integer;
  fFieldCode, fFieldName, fTable: string);
function SearchPatientShowActive(mouse_x, mouse_y: integer): string;
function GetDoctorPosSTDDataset(xFormName: string): Variant;

function DB_datetime: Tdatetime;
function getNewVn(DateVn: Tdatetime; fHN: string): string;
function vnLock(vn: string): boolean;
procedure vnUnLock(vn: string);
function ComputerName: string;
function FindForm(FormClass: TFormClass): TForm;

procedure LabOrder(vn, HN, LabIcode: string; LabFormName: string);
procedure NewLabOrder(vn, HN: string; LabFormName: string;
  ProgramICode: string);
function XrayRequest(vn, HN, XrayIcode: string; xGuidProg: string = '';
  xrayItemsID: integer = 0): string;
procedure ProgramLabXrayOrder(vn, HN, ProgramICode: string;
  const lab: boolean = true; const xray: boolean = true;
  const SaleLab: boolean = false; const SaleXray: boolean = false);
function checkProgDetailType(icode: string): TCheckDetailType;
function checkProgDetailTypeCode(icode, DetailType,
  labItemname: string): string;
function checkProgDetailTypeEcode(icode, DetailType,
  labItemcode: string): string;
procedure MedicalStamp(vn, FirstVN: string; ProgramID: integer = 0;
  const SysName: string = 'checkup_service_screen');
procedure PreLabOrder(preOrderNumber: integer; HN, LabIcode: string;
  LabFormName: string);
procedure ProgramPreLabOrder(preOrderNumber: integer; HN, ProgramICode: string;
  const lab: boolean = true);
procedure CancelPackage(xCkupovstID: integer; xVN: string;
  const ChkAlert: boolean = true; aClearVisit: boolean = true);
/// //
function PackagePreVisit(xHN: String; xProgid: integer; xServiceT: string;
  xProgIcode, xPttype, xDoctor, xPreListID: String; xVSTDate: Tdatetime;
  xProJID, xCompID, xPreVisitID: integer): integer;

function getPriceByDoctorType(xVN, xIcode: string): Currency;
procedure VisitToHOSxP(vn, HN, pttype: string; vnDateTime: Tdatetime;
  serviceT, preVisitID: integer);
// procedure ResyncVN(vn: string);
function CheckPID(pid: string): boolean;
// function GetHOSVariable(sn: string): string;
procedure SetOpitemrece(xGuid, vn, HN, icode, depCode: string; qty: integer);
function CheckInputData(cds: TClientDataSet): boolean;
function CheckCutNoInt(xStr: string): string;

procedure OPenVisitComp;
function GetDatabaseBrand: string;
function ConcatToOracle(fieldAll: string; fieldNum: integer): string;
procedure addTabMenu;
function NextEditText(Sender: TObject; Key: Char): TCustomControl;
function GetBPLVersion(BPLName: string): string;
function AgeSQL(xField: string): string;
function DateFieldSQL(xField: string): string;
function GetPriceOPD(AVN, AICode: String): Currency;

var
  BMSCheckupDM: TBMSCheckupDM;
  // HOSxPDBConnection : TMyConnection;

  FileINI_Name, FBrandDatabase: string;
  controlstore1, fFileINI: Tinifile;
  HOSxP_DBCriticalSection: TRtlCriticalsection;
  MainForm: TForm;
  FDMUxrayroom: String;

implementation

uses ThaiDate, HOSxPDMU, StrUtils,
  CheckupMainUnit, HOSxPCheckupSearchDiaglogFormUnit,
  PatientInformationFormUnit, ApplicationDMUnit;

{$R *.dfm}

function PackagePreVisit(xHN: String; xProgid: integer; xServiceT: string;
  xProgIcode, xPttype, xDoctor, xPreListID: String; xVSTDate: Tdatetime;
  xProJID, xCompID, xPreVisitID: integer): integer;
var
  tc, PreVisitCDS: TClientDataSet;
  i, x, n, orderNumber: integer;

  OrderNumList: TStringList;
begin
  PreVisitCDS := TClientDataSet.Create(nil);
  OrderNumList := TStringList.Create;
  OrderNumList.Clear;

  orderNumber := 0;
  inc(x);
  // PreVisitCDS.Data := hosxp_getdataset('select * from ckup_pre_visit ' +
  // ' where patient_hn = '''+xHN+''' '+
  // ' and ckup_pre_visit_prog_id = '''+IntToStr(xProgid)+''' '+
  // ' and '+DateFieldSQL('ckup_pre_visit_vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',xVSTDate)+''' ');

  PreVisitCDS.Data := hosxp_getdataset('select * from ckup_pre_visit ' +
    ' where patient_hn = ''' + xHN + ''' ' + ' and ckup_pre_visit_id =' +
    IntToStr(xPreVisitID));

  tc := TClientDataSet.Create(nil);

  if PreVisitCDS.RecordCount > 0 then
  begin
    PreVisitCDS.Edit;

    if GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + IntToStr(xProgid) + ''' ') = 'Y' then
    begin

      OrderNumList.Delimiter := ',';
      OrderNumList.DelimitedText :=
        vartostr(GetSQLData('select ckup_pre_lab_order_num_list ' +
        ' from ckup_pre_visit ' + ' where  ckup_pre_visit_id = ''' +
        PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString + ''' '));

      orderNumber := PreVisitCDS.FieldByName('ckup_pre_lab_order_number')
        .AsInteger;
    end
    else
    begin
      orderNumber := PreVisitCDS.FieldByName('ckup_pre_lab_order_number')
        .AsInteger;
      OrderNumList.Add(PreVisitCDS.FieldByName('ckup_pre_lab_order_number')
        .AsString);
    end;
  end
  else
  begin
    if GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + IntToStr(xProgid) + ''' ') = 'Y' then
    begin

      if GetSQLData('select ckup_split_lab_option from ckup_prog ' +
        ' where ckup_prog_id = ' + IntToStr(xProgid)) = 'SEV' then
      begin
        tc.Data := hosxp_getdataset
          ('select s.ckup_service_name department, s.ckup_service_id depcode ' +
          '  from ckup_service s  ' +
          '  left join ckup_prog_service p on s.ckup_service_id = p.ckup_service_id  '
          + '  where p.ckup_prog_id = ' + IntToStr(xProgid) +
          '  and s.ckup_service_id in ( ' +
          '   select ckup_service_id from ckup_prog_detail ' +
          '   where ckup_prog_id = ' + IntToStr(xProgid) + ' ' +
          '   and ckup_prog_detail_type_id in (2,3) )  ');
      end
      else
      begin
        tc.Data := hosxp_getdataset('select  k.department, k.depcode  ' +
          '  from ckup_prog_detail d  ' +
          '  left join ckup_room_service r on d.ckup_service_id = r.ckup_service_id  '
          + '  left join kskdepartment k on r.depcode = k.depcode  ' +
          '  where d.ckup_prog_id = ' + IntToStr(xProgid) +
          '  and d.ckup_prog_detail_type_id in (2,3)  ' +
          '  group by k.department, k.depcode  ');
      end;

      tc.First;
      while not tc.Eof do
      begin
        repeat
          orderNumber := GetSerialNumber('lab_order_number');
        until (GetSQLData('select count(*) from lab_head ' +
          ' where lab_order_number = ' + IntToStr(orderNumber)) = 0) and
          (GetSQLData('select count(*) from ckup_pre_visit ' +
          ' where ckup_pre_lab_order_number = ' + IntToStr(orderNumber)) = 0);

        OrderNumList.Add(IntToStr(orderNumber));
        tc.Next;
      end;

    end
    else
    begin

      repeat
        orderNumber := GetSerialNumber('lab_order_number');
      until (GetSQLData('select count(*) from lab_head ' +
        ' where lab_order_number = ' + IntToStr(orderNumber)) = 0) and
        (GetSQLData('select count(*) from ckup_pre_visit ' +
        ' where ckup_pre_lab_order_number = ' + IntToStr(orderNumber)) = 0);

      OrderNumList.Add(IntToStr(orderNumber));
    end;

    PreVisitCDS.Append;
    repeat
      PreVisitCDS.FieldByName('ckup_pre_visit_id').AsInteger :=
        GetSerialNumber('ckup_pre_visit_id');
    until GetSQLData('select count(*) from ckup_pre_visit ' +
      ' where ckup_pre_visit_id = ''' + PreVisitCDS.FieldByName
      ('ckup_pre_visit_id').AsString + ''' ') = 0;

  end;

  if x = 1 then
    xPreListID := trim(PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString)
  else
    xPreListID := xPreListID + ',' +
      trim(PreVisitCDS.FieldByName('ckup_pre_visit_id').AsString);

  PreVisitCDS.FieldByName('patient_hn').AsString := xHN;
  PreVisitCDS.FieldByName('ckup_pre_visit_depcode').AsString :=
    fcomputerdepcode;
  PreVisitCDS.FieldByName('ckup_pre_visit_vstdate').AsDateTime := xVSTDate;
  PreVisitCDS.FieldByName('ckup_pre_visit_vsttime').AsDateTime :=
    Frac(xVSTDate);

  if xPttype = '' then
  begin
    PreVisitCDS.FieldByName('pttype').AsString :=
      vartostr(GetSQLData('select pttype from patient_pttype ' +
      ' where hn = ''' + xHN + ''' '));
  end
  else
  begin
    PreVisitCDS.FieldByName('pttype').AsString := xPttype;
  end;
  // PreVisitCDS.FieldByName('ckup_service_type_id').AsInteger := 1;

  if not(xServiceT = '') then
    PreVisitCDS.FieldByName('ckup_service_type_id').AsInteger :=
      StrToInt(xServiceT);

  if not(xProgid = 0) then
    PreVisitCDS.FieldByName('ckup_pre_visit_prog_list').AsString :=
      IntToStr(xProgid);

  if not(xProgid = 0) then
    PreVisitCDS.FieldByName('ckup_pre_visit_prog_id').AsString :=
      IntToStr(xProgid);

  if not(xProJID = 0) then
    PreVisitCDS.FieldByName('ckup_proj_id').AsInteger := xProJID;

  // if checkOutComp.Checked then
  // begin
  // compID := cxLookupComboBox9.EditValue;
  // PreVisitCDS.FieldByName('ckup_other_comp_pttype').Asstring := 'Y';
  // PreVisitCDS.FieldByName('ckup_comp_id').AsInteger := xCompID;
  // end;

  PreVisitCDS.FieldByName('staff').AsString := username;
  PreVisitCDS.FieldByName('last_update').AsDateTime := DB_datetime;
  PreVisitCDS.FieldByName('ckup_pre_visit_doctor').AsString := xDoctor;
  PreVisitCDS.FieldByName('ckup_pre_visit_add_date').AsDateTime :=
    Trunc(DB_datetime);
  PreVisitCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;

  PreVisitCDS.FieldByName('ckup_pre_lab_order_number').AsInteger := orderNumber;
  PreVisitCDS.FieldByName('ckup_pre_lab_order_num_list').AsString :=
    OrderNumList.CommaText;
  PreVisitCDS.Post;

  if PreVisitCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(PreVisitCDS, 'select * from ckup_pre_visit ' +
      ' where ckup_pre_visit_id = ' + PreVisitCDS.FieldByName
      ('ckup_pre_visit_id').AsString, '', '', '');
    PreVisitCDS.MergeChangeLog;
  end;

  result := PreVisitCDS.FieldByName('ckup_pre_visit_id').AsInteger;
  simain.LogWarning('Checkup Previsit :' + PreVisitCDS.FieldByName
    ('ckup_pre_visit_id').AsString);
  // ProgramPreLabOrder(orderNumber,PatientCompCDS.FieldByName(
  // 'patient_hn').AsString,ProgIcode,true);
  try

    if GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + IntToStr(xProgid) + ''' ') = 'Y' then
    begin
      tc.First;
      while not tc.Eof do
      begin
        ExecuteRTTIFunction('HOSxPCheckupThreadUnit.TConfirmOpenVisit',
          'ClassProgramPreLabOrderThread',
          [StrToInt(OrderNumList[tc.RecNo - 1]), xHN, xProgIcode,
          'CHECKUP-' + ReplaceSTR(tc.FieldByName('depname').AsString,
          'CHECKUP-', '')]);
        tc.Next;
      end;

    end
    else
    begin
      ExecuteRTTIFunction('HOSxPCheckupThreadUnit.TConfirmOpenVisit',
        'ClassProgramPreLabOrderThread', [orderNumber, xHN, xProgIcode,
        'CHECKUP']);
    end;
    tc.Free;
  except

  end;
end;

procedure setPaidstOPI(hosGuid, xPttype: string);
var
  tc: TClientDataSet;
begin
  tc := TClientDataSet.Create(nil);
  tc.Data := hosxp_getdataset('select * from opitemrece where hos_guid = ''' +
    hosGuid + ''' ');
  if tc.RecordCount > 0 then
  begin
    tc.Edit;
    tc.FieldByName('paidst').AsString :=
      vartostr(GetSQLData('select paidst from pttype where pttype = ''' +
      xPttype + ''' '));
    tc.Post;
  end;
  if tc.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(tc, 'select * from opitemrece where hos_guid = ''' +
      hosGuid + ''' ', '', '', '');
    tc.MergeChangeLog;
  end;
  tc.Free;
end;

function GetPriceOPD(AVN, AICode: String): Currency;
begin
  try

    result := StrToCurrDef
      (vartostr(GetSQLData('select get_price_opd(' + QuotedStr(AVN) + ',' +
      QuotedStr(AICode) + ')')), 0);

  except
    on E: Exception do
    begin
      result := 0;
      simain.LogDebug('Error THOSxPPsychiatricOperationEntryForm GetPriceOPD>>'
        + E.Message);
    end;
  end;
end;

function AgeSQL(xField: string): string;
var
  sql: string;
begin
  if sys_db = 'PostgreSQL' then
    sql := FormatDateTime('yyyy', GetServerDate) + '-to_number(to_char(' +
      xField + ',''yyyy''),''9999'') '
  else
    sql := FormatDateTime('yyyy', GetServerDate) + '-substr(' + xField
      + ',1,4) ';
  simain.LogDebug(' AgeSQL := ' + sql);
  result := sql;
end;

function DateFieldSQL(xField: string): string;
var
  sql: string;
begin

  if sys_db = 'PostgreSQL' then
    sql := ' to_char(' + xField + ',''yyyy-mm-dd'')  '
  else if sys_db = 'Oracle' then
    sql := ' to_char(' + xField + ', ''yyyy-mm-dd'') '
  else if sys_db = 'MySQL' then
    sql := ' ' + xField + ' ';

  result := sql;
end;

function GetBPLVersion(BPLName: string): string;
var
  PackageVersion: integer;
begin

  try
    BPLName := StringReplace(BPLName, '.bpl', '', [rfReplaceAll]);
    PackageVersion := FileAge(BPLName + '.bpl');
    result := ' v.' + FormatDateTime('YYYYMMDD',
      FileDateToDateTime(PackageVersion));
  except
    BPLName := StringReplace(BPLName, '.bpl', '', [rfReplaceAll]);
    result := ' v.' + FormatDateTime('yyyymmdd',
      GetFileDateTimeModified(BPLName));

  end;
end;

procedure NewLabOrder(vn, HN: string; LabFormName: string;
  ProgramICode: string);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm: boolean;
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: Tdatetime;
  labExitCDS: TClientDataSet;
  xcode, trackList: string;
  xGuid, servIDList: string;
  xPrice: double;
  ckup_prog_use_paidst, paidst: string;
  procedure setPaidst(hosGuid, paidst: string);
  var
    tc: TClientDataSet;
  begin
    simain.LogDebug('setPaidst:' + hosGuid);

    tc := TClientDataSet.Create(nil);
    tc.Data := hosxp_getdataset('select * from opitemrece where hos_guid = ''' +
      hosGuid + ''' ');
    if tc.RecordCount > 0 then
    begin
      tc.Edit;
      tc.FieldByName('paidst').AsString := paidst;
      tc.Post;

      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc, 'select * from opitemrece where hos_guid = '''
          + hosGuid + ''' ', '', '', '');
        tc.MergeChangeLog;
      end;
    end;

    tc.Free;
  end;

begin
  simain.LogWarning('CHECKUP : LAB ORDER NEW Algorithm >>> ');
  DetailProgCDS := TClientDataSet.Create(nil);

  LabHeadCDS := TClientDataSet.Create(nil);
  LaborderCDS := TClientDataSet.Create(nil);
  LabOrderServiceCDS := TClientDataSet.Create(nil);
  LabSubGroupListCDS := TClientDataSet.Create(nil);
  LabLISTrackCDS := TClientDataSet.Create(nil);
  LabLISCompCDS := TClientDataSet.Create(nil);
  LabItemsCDS := TClientDataSet.Create(nil);
  LabSubGroupCDS := TClientDataSet.Create(nil);

  servIDList := GetSQLSubQueryData
    ('select s.ckup_service_id from ckup_prog_service s ' +
    ' inner join ckup_prog p on s.ckup_prog_id = p.ckup_prog_id ' +
    ' where p.ckup_prog_icode = ''' + ProgramICode + ''' ');

  LabLISCompCDS.Data := hosxp_getdataset('select * from lab_lis_company');

  DetailProgCDS.Data := hosxp_getdataset('select d.* from ckup_prog p ' +
    ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
    ' where trim(p.ckup_prog_icode) = ''' + ProgramICode + ''' ' +
    ' and d.ckup_prog_detail_type_id in (2,3) ' + ' and d.ckup_service_id in ('
    + servIDList + ') ' +
    ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

  splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
    ' where ckup_prog_id = ''' + VarToStrDef(DetailProgCDS.FieldByName
    ('ckup_prog_id').AsString, '0') + ''' ') = 'Y';

  ckup_prog_use_paidst := GetSQLStringData
    ('select ckup_prog_use_paidst from ckup_prog where ckup_prog_id=' +
    DetailProgCDS.FieldByName('ckup_prog_id').AsString);
  simain.LogDebug('ckup_prog_use_paidst:' + ckup_prog_use_paidst);

  paidst := GetSQLStringData('select paidst from ckup_prog ' +
    ' where ckup_prog_id = ' + DetailProgCDS.FieldByName('ckup_prog_id')
    .AsString);

  simain.LogDebug('ckup_prog>> paidst:' + paidst);

  simain.LogWarning('CHECKUP : Add lab order : ' + vn);
  if DetailProgCDS.RecordCount > 0 then
  begin

    orderDate := GetServerDate;
    OrderTime := GetServerTime;

    doctorCode := fdoctor_code;

    LabHeadCDS.Data := hosxp_getdataset('select * from lab_head ' +
      ' where vn = ''' + vn + ''' and form_name = ''' + LabFormName + ''' ');

    labForm := 'CHECKUP';
    if LabHeadCDS.RecordCount = 0 then
    begin
      LabHeadCDS.Append;
      orderNumber := 0;
      try
        orderNumber :=
          GetSQLData
          ('select case when v.ckup_pre_lab_order_number is null then ' +
          '  0 else v.ckup_pre_lab_order_number end ' + ' from ckup_ovst o ' +
          ' inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id ' +
          ' where o.vn = ''' + vn + ''' ' +
          ' and v.ckup_pre_lab_order_number not in (' +
          '   select lab_order_number from lab_head ' + '   where vn = ''' + vn
          + ''' )');
      except
        orderNumber := 0;
      end;

      if orderNumber = 0 then
      begin
        repeat
          orderNumber := GetSerialNumber('lab_order_number');
        until GetSQLData('select count(*) from lab_head ' +
          ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ') = 0;
      end;

      LabHeadCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
      LabHeadCDS.FieldByName('doctor_code').AsString := fdoctor_code;
      LabHeadCDS.FieldByName('vn').AsString := vn;
      LabHeadCDS.FieldByName('hn').AsString := HN;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
      LabHeadCDS.FieldByName('form_name').AsString := LabFormName;
      LabHeadCDS.FieldByName('order_staff').AsString :=
        vartostr(GetSQLData
        ('select loginname from opduser where doctorcode = ''' + fdoctor_code
        + ''' '));
      LabHeadCDS.FieldByName('department').AsString := 'OPD';
      LabHeadCDS.FieldByName('order_computer_name').AsString := FcomputerName;
      LabHeadCDS.FieldByName('order_department').AsString := fcomputerdepcode;

      LabLISTrackCDS.Data := hosxp_getdataset
        ('select * from lab_lis_track where 1<0 ');

      trackList := '';
      LabLISCompCDS.First;
      while not LabLISCompCDS.Eof do
      begin

        LabLISTrackCDS.Append;
        repeat
          trackID := GetSerialNumber('lab_lis_track_id');
        until GetSQLData('select count(*) from lab_lis_track ' +
          ' where lab_lis_track_id =' + IntToStr(trackID)) = 0;

        if LabLISCompCDS.RecNo = 1 then
          trackList := IntToStr(trackID)
        else
          trackList := trackList + ',' + IntToStr(trackID);

        LabLISTrackCDS.FieldByName('lab_lis_track_id').AsInteger := trackID;
        LabLISTrackCDS.FieldByName('lab_lis_track_datetime').AsDateTime :=
          (orderDate + Time);
        LabLISTrackCDS.FieldByName('lab_order_number').AsString :=
          EncryptTextWithKey(IntToStr(orderNumber), IntToStr(trackID) + ':' +
          Fhospitalcode);
        LabLISTrackCDS.FieldByName('lab_lis_track_type').AsString :=
          EncryptTextWithKey('ORDER-ENTRY', IntToStr(trackID) + ':' +
          Fhospitalcode);
        LabLISTrackCDS.FieldByName('gateway_flag').AsInteger := 0;
        LabLISTrackCDS.FieldByName('lab_lis_company_id').AsInteger :=
          LabLISCompCDS.FieldByName('lab_lis_company_id').AsInteger;
        LabLISTrackCDS.Post;

        LabLISCompCDS.Next;
      end;

      if LabLISTrackCDS.ChangeCount > 0 then
        HOSxP_UpdateDelta_log(LabLISTrackCDS,
          'select * from lab_lis_track where lab_lis_track_id in (' + trackList
          + ') ', '', '', '');
    end
    else
    begin
      LabHeadCDS.Edit;
      orderNumber := LabHeadCDS.FieldByName('lab_order_number').AsInteger;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
    end;

    LabHeadCDS.FieldByName('hospital_department_id').AsString :=
      IntToStr(fhospDepID);

    LabOrderServiceCDS.Data :=
      hosxp_getdataset('select * from lab_order_service ' +
      ' where lab_order_number =''' + IntToStr(orderNumber) + ''' ');

    LaborderCDS.Data := hosxp_getdataset('select * from lab_order ' +
      ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ');

    labSubGroupList := '';
    DetailProgCDS.First;
    while not DetailProgCDS.Eof do
    begin

      if DetailProgCDS.FieldByName('ckup_prog_detail_items_code').isnull then
      begin
        DetailProgCDS.Next;
        Continue;
      end;

      if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
        .AsInteger = 2 then
      begin
        if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
          ' where ckup_lab_exit_hn = ''' + HN + ''' ' +
          ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
          DB_datetime) + ''' ' + ' and ckup_lab_exit_lab = ' +
          DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
          .AsString) > 0 then
        begin
          DetailProgCDS.Next;
          Continue;
        end;
      end;

      /// lab order service
      repeat
        orderServiceID := GetSerialNumber('lab_order_service_id');
      until GetSQLData('select count(*) from lab_order_service ' +
        ' where lab_order_service_id = ''' + IntToStr(orderServiceID) +
        ''' ') = 0;

      LabOrderServiceCDS.Append;
      LabOrderServiceCDS.FieldByName('lab_order_service_id').AsInteger :=
        orderServiceID;
      LabOrderServiceCDS.FieldByName('lab_order_number').AsInteger :=
        orderNumber;

      if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
        .AsInteger = 3 then
      begin
        LabSubGroupCDS.Data :=
          hosxp_getdataset('select * from lab_items_sub_group ' +
          ' where lab_items_sub_group_code =' + DetailProgCDS.FieldByName
          ('ckup_prog_detail_items_code').AsString);

        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'PROFILE';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabSubGroupCDS.FieldByName('group_price').AsFloat;
        except
        end;

        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_name').AsString;
        LabOrderServiceCDS.FieldByName('icode').AsString :=
          LabSubGroupCDS.FieldByName('group_icode').AsString;

        if labSubGroupList = '' then
          labSubGroupList := LabSubGroupCDS.FieldByName
            ('lab_items_sub_group_code').AsString
        else
          labSubGroupList := labSubGroupList + ',' + LabSubGroupCDS.FieldByName
            ('lab_items_sub_group_code').AsString;
      end
      else
      begin
        LabItemsCDS.Data := hosxp_getdataset
          ('select *  from lab_items where lab_items_code =' +
          DetailProgCDS.FieldByName('ckup_prog_detail_items_code').AsString);

        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'ITEM';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabItemsCDS.FieldByName('service_price').AsFloat;
        except
        end;
        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
        LabOrderServiceCDS.FieldByName('icode').AsString :=
          LabItemsCDS.FieldByName('icode').AsString;
      end;

      LabOrderServiceCDS.FieldByName('vn').AsString := vn;

      LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

      LabOrderServiceCDS.Post;

      if GetSQLData('select count(vn) from opitemrece ' + ' where vn = ''' + vn
        + ''' and icode = ''' + DetailProgCDS.FieldByName('nondrug_icode')
        .AsString + ''' ') = 0 then
      begin
        xGuid := GetNewGuid;
        xPrice := getPriceByDoctorType(vn,
          DetailProgCDS.FieldByName('nondrug_icode').AsString);
        CheckServiceOPDGuid(xGuid, vn,
          DetailProgCDS.FieldByName('nondrug_icode').AsString, 1, xPrice, '');

        if ckup_prog_use_paidst = 'Y' then
          setPaidst(xGuid, paidst)
      end;

      if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
        .AsInteger = 3 then
      begin
        xcode := '';

        if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
          ' where ckup_lab_exit_hn = ''' + HN + ''' ' +
          ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
          DB_datetime) + ''' ') > 0 then
          xcode := GetSQLSubQueryData
            ('select ckup_lab_exit_lab from ckup_lab_exit ' +
            ' where ckup_lab_exit_hn = ''' + HN + ''' ' +
            ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
            DB_datetime) + ''' ');

        if xcode <> '' then
          LabSubGroupListCDS.Data :=
            hosxp_getdataset
            ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
            ' from lab_items_sub_group_list g ' +
            ' left outer join lab_items i on g.lab_items_code = i.lab_items_code '
            + ' where g.lab_items_sub_group_code = ''' +
            LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
            ''' ' + ' and g.lab_items_code not in (' + xcode +
            ') order by g.lab_items_code ')
        else
          LabSubGroupListCDS.Data :=
            hosxp_getdataset
            ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
            ' from lab_items_sub_group_list g ' +
            ' left outer join lab_items i on g.lab_items_code = i.lab_items_code '
            + ' where g.lab_items_sub_group_code = ''' +
            LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
            ''' ' + ' order by g.lab_items_code ');

        LabSubGroupListCDS.First;
        while not LabSubGroupListCDS.Eof do
        begin

          LaborderCDS.Append;
          LaborderCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
          LaborderCDS.FieldByName('lab_items_code').AsInteger :=
            LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
          LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
          LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_normal_value').AsString;
          LaborderCDS.FieldByName('confirm').AsString := 'N';
          LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger :=
            LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
          LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
          LaborderCDS.FieldByName('order_type').AsString := 'A';
          LaborderCDS.Post;

          LabSubGroupListCDS.Next;
        end;

      end
      else
      begin

        LaborderCDS.Append;
        LaborderCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
        LaborderCDS.FieldByName('lab_items_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
        LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_normal_value').AsString;
        LaborderCDS.FieldByName('confirm').AsString := 'N';
        LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
        LaborderCDS.FieldByName('order_type').AsString := 'A';
        LaborderCDS.FieldByName('specimen_code').AsInteger := 0;
        LaborderCDS.Post;

      end;

      DetailProgCDS.Next;
    end;

    LabHeadCDS.FieldByName('sub_group_list').AsString := labSubGroupList;

    if LabHeadCDS.State in [dsedit, dsinsert] then
      LabHeadCDS.Post;

    if LabOrderServiceCDS.State in [dsedit, dsinsert] then
      LabOrderServiceCDS.Post;

    if LaborderCDS.State in [dsedit, dsinsert] then
      LaborderCDS.Post;

    if LaborderCDS.RecordCount = 0 then
      Exit;

    if LabHeadCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from lab_head ' +
        ' where lab_order_number = ' + IntToStr(orderNumber), '', '',
        orderNumber);
    end;

    if LabOrderServiceCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabOrderServiceCDS,
        'select * from lab_order_service ' + ' where lab_order_number =' +
        IntToStr(orderNumber), '', '', orderNumber);

    end;

    if LaborderCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LaborderCDS, 'select * from lab_order ' +
        ' where lab_order_number = ' + IntToStr(orderNumber), '', '',
        orderNumber);

    end;

  end;

  LabHeadCDS.Free;
  LaborderCDS.Free;
  LabOrderServiceCDS.Free;
  LabSubGroupListCDS.Free;
  LabLISTrackCDS.Free;
  LabLISCompCDS.Free;
  LabItemsCDS.Free;
  LabSubGroupCDS.Free;
  DetailProgCDS.Free;

end;

function getPriceByDoctorType(xVN, xIcode: string): Currency;
var
  xPrice: Currency;
  VisitPttypeCDS: TClientDataSet;
  FDoctorTypeID: integer;
  FVisitType: string;
begin
  result := 0;
  VisitPttypeCDS := TClientDataSet.Create(nil);
  VisitPttypeCDS.Data := hosxp_getdataset
    (' select v.pttype,p.name,p.paidst,p.pttype_price_policy_type_id ' +
    ' from visit_pttype v,pttype p where v.vn = ''' + xVN + '''  ' +
    ' and v.pttype = p.pttype order by v.pttype_number ');

  try
    FDoctorTypeID :=
      GetSQLData('select doctor_type_id from doctor where code=''' +
      fdoctor_code + '''');
  except
    FDoctorTypeID := 1;
  end;

  FVisitType := vartostr(GetSQLData('select visit_type from ovst where vn = '''
    + xVN + ''''));

  try

    simain.LogDebug('.....xprice....');

    xPrice := ApplicationDM.GetPttypeItemsPriceWithDoctorVisitType('drugitems',
      xIcode, VisitPttypeCDS.FieldByName('pttype_price_policy_type_id')
      .AsInteger, 1, VisitPttypeCDS.FieldByName('pttype').AsString,
      FDoctorTypeID, FVisitType);

    simain.LogDebug
      ('.....after GetPttypeItemsPriceWithDoctorVisitType xprice....' +
      vartostr(xPrice));

    if xPrice = -1 then
      // xprice := GetPriceOPD(xvn,xicode);
      xPrice := CheckAndGetPriceForOPD(xVN, xIcode);

    simain.LogDebug('.....after2 CheckAndGetPriceForOPD xprice....' +
      vartostr(xPrice));

    if xPrice = 0 then
      xPrice := StrToIntDef(GetSQLData('select price from nondrugitems ' +
        ' where icode = ''' + xIcode + ''' '), 0);

    result := xPrice;

    simain.LogDebug('.....after3 StrToIntDef xprice....' + vartostr(xPrice));

  except
    on E: Exception do
    begin
      xPrice := StrToIntDef(GetSQLData('select price from nondrugitems ' +
        ' where icode = ''' + xIcode + ''' '), 0);

      result := xPrice;
      simain.LogWarning('CHECKUP : Error get price doctor ' + E.Message);
    end;

  end;

  VisitPttypeCDS.Free;

end;

procedure CancelPackage(xCkupovstID: integer; xVN: string;
  const ChkAlert: boolean; aClearVisit: boolean);
var
  ckovstCDS, preCDS, xCDS, xTC, xDICDS, xSTCDS, OvstCancelCDS, drugitems_incCDS
    : TClientDataSet;
  delConfirm: integer;
  fxDel, fact, factst: boolean;
  mss, xGuid, xSql, xQry, xQst: string;

  procedure DeleteDeltaLog(sql: string);
  var
    delCDS: TClientDataSet;
  begin
    delCDS := TClientDataSet.Create(nil);
    try
      delCDS.Data := hosxp_getdataset(sql);
      while not delCDS.Eof do
      begin
        delCDS.Delete;
      end;

      if delCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(delCDS, sql, '', '', '');
        delCDS.MergeChangeLog;
      end;
    finally
      delCDS.Free;
    end;

  end;

  procedure DelServiceOPItem(aSql, AVN, aFieldOPIGuid: string);
  var
    delOpi: TClientDataSet;
  begin
    delOpi := TClientDataSet.Create(nil);
    try
      delOpi.Data := hosxp_getdataset(aSql);
      delOpi.First;
      while not delOpi.Eof do
      begin
        CheckRemoveServiceOPDGuid(AVN, delOpi.FieldByName(aFieldOPIGuid)
          .AsString);
        delOpi.Next;
      end;
    finally
      delOpi.Free;
    end;

  end;

begin

  try
    delConfirm := 0;
    mss := 'มีการรับบริการแล้ว';
    if ChkAlert then
    begin
      xSTCDS := TClientDataSet.Create(nil); // * 8.9.2017

      xSTCDS.Data := hosxp_getdataset('select * from stock_opitemrece_request' +
        ' where vn = ''' + xVN + '''');
      factst := false;
      if xSTCDS.RecordCount > 0 then
      begin
        xSTCDS.First;
        while not xSTCDS.Eof do
        begin
          // xQst := '';
          // xQst := xSTCDS.FieldByName('request_ok').AsString;

          if trim(xSTCDS.FieldByName('request_ok').AsString) = 'Y' then
          begin
            simain.LogWarning
              ('cancel Visit : In check request_ok for stock_opitemrece_request ');
            factst := true;
            Break;
          end;

          // xQst := '';
          xSTCDS.Next;
        end;

        xSTCDS.Free;
      end;

      if factst then
      begin
        MessageDlg('ตรวจพบรายการสั่งจ่ายยาออกจากคลัง(Stock) ! ' + #13 +
          'กรุณายกเลิกรายการสั่งจ่ายยาออกก่อน!!', mtWarning, [mbOK], 0);
        Exit;
      end;

      xDICDS := TClientDataSet.Create(nil); // * 7.9.2017

      xDICDS.Data := hosxp_getdataset('select * from opitemrece' +
        ' where vn = ''' + xVN + '''');
      fact := false;
      if xDICDS.RecordCount > 0 then
      begin
        xDICDS.First;
        while not xDICDS.Eof do
        begin
          xQry := '';
          xQry := xDICDS.FieldByName('icode').AsString;

          if GetSQLData('select count(*) as cc from drugitems where icode = '''
            + xQry + ''' ') > 0 then
          begin
            simain.LogWarning('cancel Visit : In check icode for drugitems ');
            fact := true;
            Break;
          end;

          xQry := '';
          xDICDS.Next;
        end;

        xDICDS.Free;
      end;

      if fact then
      begin
        MessageDlg('ตรวจพบรายการสั่งจ่ายยา ! ' + #13 +
          'กรุณาลบรายการสั่งจ่ายยาออกก่อน!!', mtWarning, [mbOK], 0);
        Exit;
      end;

    end;

    ckovstCDS := TClientDataSet.Create(nil);

    ckovstCDS.Data := hosxp_getdataset(' select * from ckup_ovst ' +
      ' where ckup_ovst_id = ''0' + IntToStr(xCkupovstID) + ''' ');

    simain.LogDebug('xCkupovstID:' + IntToStr(xCkupovstID));

    if GetSQLData('select count(*) from lab_head ' +
      ' where lab_order_number = ''0' + ckovstCDS.FieldByName
      ('lab_order_number').AsString + ''' ' + ' and vn = ''' + xVN +
      '''  and lab_receive =''Y'' ') > 0 then
    begin
      MessageDlg('Lab ใน Package นี้ ถูกรับรายการ จาก ห้อง Lab แล้ว ! ' + #13 +
        'ไม่สามารถยกเลิกได้ หากต้องการยกเลิก ต้อง ยกเลิก รับ Lab ก่อน !!',
        mtWarning, [mbOK], 0);
      Exit;

    end;

    if (ckovstCDS.FieldByName('lab_order_number').AsString = '') or
      ckovstCDS.FieldByName('lab_order_number').isnull then
      inc(delConfirm)
    else if (GetSQLData('select count(*) from lab_head ' +
      ' where lab_order_number = ''0' + ckovstCDS.FieldByName
      ('lab_order_number').AsString + ''' ' + ' and vn = ''' + xVN + '''      '
      + ' and lab_receive_number > 0') = 0) then
      inc(delConfirm)
    else if GetSQLData('select count(*) from lab_head ' +
      ' where lab_order_number = ''0' + ckovstCDS.FieldByName
      ('lab_order_number').AsString + ''' ' + ' and vn = ''' + xVN +
      '''  ') = 0 then
      inc(delConfirm);

    if delConfirm > 0 then
      simain.LogFatal('check lab del true');

    if GetSQLData('select count(*) from lab_head ' +
      ' where upper(form_name) like ''CHECKUP%'' and vn = ''' + xVN + '''  ' +
      ' and (lab_receive_number > 0 or lab_receive_number is not null) ')
      = 0 then
      inc(delConfirm);

    if delConfirm > 1 then
      simain.LogFatal('check lab2 del true');

    if (ckovstCDS.FieldByName('xray_order_number').AsString = '') or
      (ckovstCDS.FieldByName('xray_order_number').isnull) then
    begin
      inc(delConfirm);
    end
    else if (GetSQLData('select count(*) from xray_head       ' +
      ' where xray_order_number = ''0' + ckovstCDS.FieldByName
      ('xray_order_number').AsString + ''' ' + ' and vn = ''' + xVN + '''     '
      + ' and confirm_all = ''Y''  ') = 0) then
      inc(delConfirm)
    else if (GetSQLData('select count(*) from xray_head       ' +
      ' where xray_order_number = ''0' + ckovstCDS.FieldByName
      ('xray_order_number').AsString + ''' ' + ' and vn = ''' + xVN + '''  ')
      = 0) and aClearVisit then
      inc(delConfirm);

    if delConfirm > 2 then
      simain.LogFatal('check xray del true');

    if GetSQLData('select count(*) from xray_report ' + ' where vn = ''' + xVN +
      ''' and (confirm = ''Y'' or confirm_radiology = ''Y'' or confirm_read_film = ''Y'')  '
      + ' ') = 0 then
    begin
      inc(delConfirm);
    end;

    if delConfirm > 3 then
      simain.LogFatal('check xray2 del true');

    if GetSQLData('select count(vn) from opitemrece' + ' where vn = ''' + xVN +
      ''' and (finance_number is not null or finance_number <> "" ) ') = 0 then
    begin
      inc(delConfirm);
    end
    else if (GetSQLData('select count(vn) from opitemrece' + ' where vn = ''' +
      xVN + ''' ') = 0) and aClearVisit then
    begin
      inc(delConfirm);
    end
    else
      mss := 'มีรายการค่าใช้จ่าย ';

    if delConfirm > 4 then
      simain.LogFatal('check opitem del true');

    simain.LogFatal('check del ' + IntToStr(delConfirm));
    // if getsqldata('select count(o.vn) from ckup_scr s '+
    // ' inner join ckup_ovst o on s.vn = o.vn  '+
    // ' where s.vn = '''+xVN+''' '+
    // ' and o.ckup_ovst_id = '''+IntToStr(xCkupovstID)+''' ') = 0 then
    // inc(delConfirm);

    if ChkAlert then
      fxDel := delConfirm = 5
    else
      fxDel := true;

    simain.LogFatal('fxDel := delConfirm = 5');
    if fxDel then
    begin
      simain.LogFatal('6');
      if GetSQLData('select count(vn) from opitemrece' + ' where vn = ''' + xVN
        + ''' and (finance_number is not null or finance_number <> "" ) ')
        > 0 then
      begin
        MessageDlg('มีการออกใบเสร็จแล้ว ' + #13 + 'ไม่สามารถลบได้!!', mtWarning,
          [mbOK], 0);
        Exit;
      end;

      // ลบค่าใช้จ่าย อัตโนมัติที่ผู้กกับ icode
      xDICDS := TClientDataSet.Create(nil); // * 7.9.2017
      drugitems_incCDS := TClientDataSet.Create(nil);
      xDICDS.Data := hosxp_getdataset('select * from opitemrece' +
        ' where vn = ''' + xVN + '''');

      if xDICDS.RecordCount > 0 then
      begin
        xDICDS.First;
        while not xDICDS.Eof do
        begin

          if GetSQLData
            ('select count(*) as cc from drugitems_inc where icode = ''' +
            xDICDS.FieldByName('icode').AsString + ''' ') > 0 then
          begin
            drugitems_incCDS.Data :=
              hosxp_getdataset(' select opi_guid_charge from   ' +
              ' drugitems_inc d  ' +
              ' inner join drugitems_inc_charge dc on d.add_icode = dc.icode  '
              + ' where opi_guid_charge <> '''' and d.icode=''' +
              xDICDS.FieldByName('icode').AsString + ''''
              +' and dc.opi_guid_src='''+xDICDS.FieldByName('hos_guid').AsString+'''');
            if drugitems_incCDS.RecordCount > 0 then
            begin
              drugitems_incCDS.First;
              while not drugitems_incCDS.Eof do
              begin

                CheckRemoveServiceOPDGuid(xVN,
                  drugitems_incCDS.FieldByName('opi_guid_charge').AsString);

                drugitems_incCDS.Next;
              end;

            end;

          end;

          xDICDS.Next;
        end;

        xDICDS.Free;
        drugitems_incCDS.Free;
      end;

      simain.LogFatal('7');
      xGuid := '';
      xGuid := vartostr(GetSQLData('select ckup_prog_icode from ckup_prog ' +
        ' where ckup_prog_id = ''' + ckovstCDS.FieldByName('ckup_prog_id')
        .AsString + ''' '));

      simain.LogFatal('8');
      if not(xGuid = '') then
      begin
        xGuid := vartostr
          (GetSQLData('select hos_guid from opitemrece where vn =''' + xVN +
          ''' ' + ' and icode = ''' + xGuid + ''' '));
        if not(xGuid = '') then
          CheckRemoveServiceOPDGuid(xVN, xGuid);
      end;

      simain.LogFatal('9');
      xCDS := TClientDataSet.Create(nil);
      xCDS.Data := hosxp_getdataset('select hos_guid from opitemrece ' +
        ' where vn = ''' + xVN + ''' ' + ' and icode in ( ' +
        '   select nondrug_icode from ckup_prog_detail ' +
        '   where ckup_prog_id = ' + ckovstCDS.FieldByName('ckup_prog_id')
        .AsString + '   and ckup_prog_detail_type_id = 1 ' + '   ) ' +
        ' and hos_guid is not null ');
      simain.LogFatal('10');
      xCDS.First;
      while not xCDS.Eof do
      begin
        CheckRemoveServiceOPDGuid(xVN, xCDS.FieldByName('hos_guid').AsString);
        xCDS.Next;
      end;
      simain.LogFatal('11');
      if length(trim(ckovstCDS.FieldByName('lab_order_number_list')
        .AsString)) > 0 then
      begin

        simain.LogFatal(trim(ckovstCDS.FieldByName('lab_order_number_list')
          .AsString));
        DelServiceOPItem('select * from lab_order_service ' +
          ' where lab_order_number in (' +
          trim(ckovstCDS.FieldByName('lab_order_number_list').AsString) + ') ',
          xVN, 'opi_guid');
        simain.LogFatal('111');
        DeleteDeltaLog('select * from lab_order_service ' +
          ' where lab_order_number in  (' +
          trim(ckovstCDS.FieldByName('lab_order_number_list').AsString) + ') ');
        simain.LogFatal('112');
        DeleteDeltaLog('select * from lab_order ' +
          ' where lab_order_number in (' +
          trim(ckovstCDS.FieldByName('lab_order_number_list').AsString) + ') ');
        simain.LogFatal('113');
        DeleteDeltaLog('select * from lab_head ' + ' where lab_order_number in '
          + ' (' + trim(ckovstCDS.FieldByName('lab_order_number_list')
          .AsString) + ') ');
        simain.LogFatal('113');

      end
      else
      begin
        simain.LogFatal('114');
        DelServiceOPItem('select * from lab_order_service ' +
          ' where lab_order_number = 0' +
          trim(ckovstCDS.FieldByName('lab_order_number').AsString) + ' ', xVN,
          'opi_guid');
        simain.LogFatal('115');
        DeleteDeltaLog('select * from lab_order_service ' +
          ' where lab_order_number = ''0' +
          trim(ckovstCDS.FieldByName('lab_order_number').AsString) + ''' ');
        simain.LogFatal('116');
        DeleteDeltaLog('select * from lab_order ' +
          ' where lab_order_number = ''0' +
          trim(ckovstCDS.FieldByName('lab_order_number').AsString) + ''' ');
        simain.LogFatal('117');
        DeleteDeltaLog('select * from lab_head ' +
          ' where lab_order_number = ''0' +
          trim(ckovstCDS.FieldByName('lab_order_number').AsString) + ''' ');
      end;
      simain.LogFatal('12');
      if not ckovstCDS.FieldByName('xray_xn_list').isnull then
        xSql := ' and xn in (' + ckovstCDS.FieldByName('xray_xn_list')
          .AsString + ') '

      else
        xSql := ' ';

      if GetSQLData('select count(*) from xray_report ' + ' where vn = ''' + xVN
        + ''' and (confirm = ''Y'' or confirm_radiology = ''Y'' or confirm_read_film = ''Y'')  '
        + ' ' + xSql) > 0 then
      begin

        MessageDlg('X-Ray ใน Package นี้ ถูกรับรายการ จาก ห้อง X-Ray แล้ว ! ' +
          #13 + 'ไม่สามารถยกเลิกได้ หากต้องการยกเลิก ต้อง ยกเลิก รับ X-Ray ก่อน !!',
          mtWarning, [mbOK], 0);
        Exit;

      end;

      if GetSQLData('select count(*) from xray_report ' + ' where vn = ''' + xVN
        + ''' and (confirm = ''Y'' or confirm_radiology = ''Y'' or confirm_read_film = ''Y'')  '
        + ' ' + xSql) = 0 then
      begin

        simain.LogDebug('Delete xray_report vn ' + xVN);
        simain.LogDebug('Delete xray_report xray_xn_list ' +
          ckovstCDS.FieldByName('xray_xn_list').AsString);

        if sys_db = 'Oracle' then
        begin
          DelServiceOPItem('select * from xray_report ' + ' where vn = ''' + xVN
            + ''' ' + ' and trim(cast(request_note as nvarchar2(250))) = ''CheckUp'' '
            + xSql, xVN, 'opitemrece_guid');
        end
        else
          DelServiceOPItem('select * from xray_report ' + ' where vn = ''' + xVN
            + ''' ' + ' and request_note = ''CheckUp'' ' + xSql, xVN,
            'opitemrece_guid');
        simain.LogFatal('121');

        xTC := TClientDataSet.Create(nil);

        if sys_db = 'Oracle' then
        begin
          simain.LogDebug('Oracle Delete xray items');
          xCDS.Data := hosxp_getdataset('select * from xray_report ' +
            ' where vn = ''' + xVN + ''' ' +
            ' and trim(cast(request_note as nvarchar2(250))) = ''CheckUp'' '
            + xSql);
          xTC.Data := hosxp_getdataset
            ('select * from xray_report_cancel where 0>1 ');
          xTC.Append;
          AssignRecordx(xCDS, xTC, true);
          xTC.FieldByName('xray_cancel_type_id').AsInteger := 6;
          xTC.FieldByName('cancel_reason').AsString :=
            vartostr(GetSQLData
            ('select xray_cancel_type_name from xray_cancel_type ' +
            ' where xray_cancel_type_id = 6 '));
          xTC.FieldByName('xray_cancel_datetime').AsDateTime :=
            GetServerDateTime;
          xTC.Post;
          if xTC.ChangeCount > 0 then
          begin
            HOSxP_UpdateDelta_log(xTC,
              'select * from xray_report_cancel where 0>1 ', '', '', '');
            xTC.MergeChangeLog;
            simain.LogDebug('Add xray_report_cancel');
          end;

          DeleteDeltaLog('select * from xray_report ' + ' where vn = ''' + xVN +
            ''' ' + ' and trim(cast(request_note as nvarchar2(250))) = ''CheckUp'' '
            + xSql);

          simain.LogDebug('Delete xray_report done.');
        end
        else
        begin
          simain.LogFatal('122');
          xCDS.Data := hosxp_getdataset('select * from xray_report ' +
            ' where vn = ''' + xVN + ''' ' +
            ' and request_note = ''CheckUp'' ' + xSql);
          xCDS.First;
          while not xCDS.Eof do
          begin
            xTC.Data := hosxp_getdataset
              ('select * from xray_report_cancel where 0>1 ');
            xTC.Append;
            AssignRecordx(xCDS, xTC, true);
            xTC.FieldByName('xray_cancel_type_id').AsInteger := 6;
            xTC.FieldByName('cancel_reason').AsString :=
              vartostr(GetSQLData
              ('select xray_cancel_type_name from xray_cancel_type ' +
              ' where xray_cancel_type_id = 6 '));
            xTC.FieldByName('xray_cancel_datetime').AsDateTime :=
              GetServerDateTime;
            xTC.Post;
            if xTC.ChangeCount > 0 then
            begin
              HOSxP_UpdateDelta_log(xTC,
                'select * from xray_report_cancel where 0>1 ', '', '', '');
              xTC.MergeChangeLog;
            end;
            xCDS.Next;
          end;
          DeleteDeltaLog('select * from xray_report ' + ' where vn = ''' + xVN +
            ''' ' + ' and request_note = ''CheckUp'' ' + xSql);
        end;
        simain.LogFatal('123');
        if GetSQLData('select count(*) from xray_report ' + ' where vn = ''' +
          xVN + '''  ' + xSql) = 0 then
          DeleteDeltaLog('select * from xray_head ' + ' where vn = ''' +
            ckovstCDS.FieldByName('vn').AsString + '''');

      end;
      xCDS.Free;
      xTC.Free;

      DeleteDeltaLog('select * from ckup_medical_stamp ' + ' where vn = ''' +
        xVN + ''' ');
      simain.LogFatal('13');
      if aClearVisit then
      begin

        DeleteDeltaLog('select * from ovst ' + ' where vn = ''' + xVN + ''' ');

        DeleteDeltaLog('select * from visit_pttype ' + ' where vn = ''' +
          xVN + ''' ');

        DeleteDeltaLog('select * from ovst_seq ' + ' where vn = ''' +
          xVN + ''' ');

        DeleteDeltaLog('select * from opitemrece ' + ' where vn = ''' +
          xVN + ''' ');
      end;
      simain.LogFatal('14');
      DeleteDeltaLog('select * from ckup_ovst ' + ' where ckup_ovst_id = ''' +
        VarToStrDef(xCkupovstID, '0') + ''' ' + ' and vn = ''' + xVN + ''' ');
      simain.LogFatal('141');
      preCDS := TClientDataSet.Create(nil);
      preCDS.Data := hosxp_getdataset('select * from ckup_pre_visit ' +
        ' where ckup_ovst_id = ''' + VarToStrDef(xCkupovstID, '0') + ''' ');
      if preCDS.RecordCount > 0 then
      begin
        preCDS.Edit;
        preCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;
        preCDS.FieldByName('ckup_ovst_id').AsVariant := null;
        preCDS.Post;
      end;
      simain.LogFatal('142');
      if preCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(preCDS, 'select * from ckup_pre_visit ' +
          ' where ckup_ovst_id = ''0' + IntToStr(xCkupovstID) + ''' ',
          '', '', '');
        preCDS.MergeChangeLog;
      end;

      if aClearVisit then
      begin

        try
          OvstCancelCDS := TClientDataSet.Create(nil);
          OvstCancelCDS.Data :=
            hosxp_getdataset('select * from ovst_cancel where vn=''' +
            xVN + '''');
          if OvstCancelCDS.RecordCount = 0 then
          begin
            OvstCancelCDS.Append;
            repeat
              OvstCancelCDS.FieldByName('ovst_cancel_id').AsInteger :=
                GetSerialNumber('ovst_cancel_id');
            until (GetSQLData('select count(*) as cc' +
              ' from ovst_cancel where ovst_cancel_id=' +
              OvstCancelCDS.FieldByName('ovst_cancel_id').AsString) = 0);
            OvstCancelCDS.FieldByName('vn').AsString := xVN;
            OvstCancelCDS.FieldByName('hn').AsString :=
              vartostr(GetSQLData('select hn from ovst where vn=''' +
              xVN + ''''));
            OvstCancelCDS.FieldByName('cancel_date').AsDateTime :=
              GetServerDate;
            OvstCancelCDS.FieldByName('cancel_time').AsDateTime :=
              GetServerTime;
            OvstCancelCDS.FieldByName('cancel_staff').AsString := flgn;
            OvstCancelCDS.FieldByName('cancel_reason').AsString :=
              'Checkup ยกเลิก';
            OvstCancelCDS.Post;

            if OvstCancelCDS.ChangeCount > 0 then
            begin
              HOSxP_UpdateDelta_log(OvstCancelCDS, 'select * from ovst_cancel '
                + ' where vn = ''' + xVN + '''', '', '', '');
              OvstCancelCDS.MergeChangeLog;
              simain.LogDebug('cancel visit vn:' + xVN + ' ok.');
            end;
          end;

        finally
          OvstCancelCDS.Free;
        end;

      end;

      if Assigned(preCDS) then
        preCDS.Free;
      simain.LogFatal('143');
    end
    else
    begin
      MessageDlg(mss + #13 + 'ไม่สามารถยกเลิกได้!!', mtWarning, [mbOK], 0);
      Exit;
    end;
    simain.LogFatal('150');
  except
    on E: Exception do
      simain.LogError('DelServiceOPItem:Error>>' + E.Message);
  end;
end;

function CheckCutNoInt(xStr: string): string;
var
  x: string;
  i: integer;

begin
  for i := 0 to length(xStr) do
  begin
    if (ord(xStr[i]) > 47) and (ord(xStr[i]) < 58) then
      x := x + xStr[i];
  end;

  result := x;
end;

function GetDoctorPosSTDDataset(xFormName: string): Variant;
var
  d: integer;
  xStr: TStringList;
  i: integer;
begin

  xStr := TStringList.Create;
  xStr.Text := GetHOSVariable('checkup_form_doctor_position_std');

  d := 0;
  for i := 0 to xStr.Count - 1 do
  begin
    if xStr[i] = xFormName then
    begin
      try
        d := StrToInt(GetHOSVariable('checkup_doctor_position_str_id'));
      except
        d := 0;
      end;
      Break;
    end;
  end;

  if d > 0 then
  begin
    result := hosxp_getdataset('select d.code,d.name, ' +
      ' s.doctor_position_std_name from doctor d  ' +
      ' left outer join doctor_position_list l on d.code = l.doctor  ' +
      ' left outer join doctor_position_std s on l.position_id = s.doctor_position_std_id   '
      + ' where s.doctor_position_std_id =''' + IntToStr(d) +
      ''' and d.active = ''Y'' ');
  end
  else
  begin
    result := hosxp_getdataset('select * from doctor where active = ''Y'' ')
  end;

end;

function CheckInputData(cds: TClientDataSet): boolean;
var
  i: integer;
begin
  result := false;
  if cds.RecordCount = 0 then
  begin
    Exit;
  end;

  for i := 0 to cds.FieldCount - 1 do
  begin
    if (cds.Fields.Fields[i].FieldName <> 'last_update') or
      (cds.Fields.Fields[i].FieldName <> 'staff') or
      (pos('_id', cds.Fields.Fields[i].FieldName) = 0) or
      (pos('_code', cds.Fields.Fields[i].FieldName) = 0) or
      (cds.Fields.Fields[i].DataType = ftFixedChar) then
      if (not cds.Fields.Fields[i].isnull) or
        (not(cds.Fields.Fields[i].AsString = 'N')) then
      begin
        result := true;
        Exit;
      end
      else
        result := false;
  end;

end;

procedure MedicalStamp(vn, FirstVN: string; ProgramID: integer;
  const SysName: string);
var
  tc, tc2: TClientDataSet;

  serviceID: integer;
begin
  if ProgramID = 0 then
    Exit;
  tc := TClientDataSet.Create(nil);

  if UpperCase(SysName) = 'ACTIVE' then
  begin
    simain.LogDebug('MedicalStamp:1');

    tc2 := TClientDataSet.Create(nil);
    tc2.Data := hosxp_getdataset('select ps.* from ckup_prog_service ps ' +
      ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '
      + ' where ps.ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ');

    tc2.First;
    while not tc2.Eof do
    begin
      tc.Data := hosxp_getdataset('select * from ckup_medical_stamp ' +
        ' where vn = ''' + vn + ''' ' + ' and ckup_service_id = ''' +
        tc2.FieldByName('ckup_service_id').AsString + ''' ' +
        ' and ckup_prog_id = ''' + IntToStr(ProgramID) + '''');
      if tc.RecordCount > 0 then
        tc.Edit
      else
      begin
        tc.Append;
        repeat
          tc.FieldByName('ckup_medical_stamp_id').AsInteger :=
            GetSerialNumber('ckup_medical_stamp_id');
        until GetSQLData('select count(*) from ckup_medical_stamp ' +
          ' where ckup_medical_stamp_id = ''' +
          tc.FieldByName('ckup_medical_stamp_id').AsString + ''' ') = 0;
      end;

      tc.FieldByName('ckup_prog_id').AsInteger := ProgramID;
      tc.FieldByName('ckup_service_id').AsInteger :=
        tc2.FieldByName('ckup_service_id').AsInteger;
      tc.FieldByName('ckup_medical_stamp_first_vn').AsString := vn;
      tc.FieldByName('vn').AsString := vn;
      tc.FieldByName('depcode').AsString := fcomputerdepcode;
      tc.FieldByName('staff').AsString := username;
      tc.FieldByName('last_update').AsDateTime := DB_datetime;
      tc.FieldByName('ckup_medical_stamp_check').AsString := 'N';

      if tc.State in [dsinsert, dsedit] then
        tc.Post;
      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc, 'select * from ckup_medical_stamp ' +
          ' where vn = ''' + vn + ''' ', '', '', '');
        tc.MergeChangeLog;
      end;
      tc2.Next;
    end;
    tc2.Free;

    tc.Free;
    Exit;
  end;
  simain.LogDebug('MedicalStamp:2');
  if UpperCase(SysName) = 'LAB' then
  begin
    try
      serviceID := GetSQLData('select ckup_service_id from ckup_prog_detail ' +
        ' where ckup_prog_id = ''' + IntToStr(ProgramID) + '''' +
        ' and ckup_prog_detail_type_id = 2 ' +
        ' or ckup_prog_detail_type_id = 3 ');

      simain.LogDebug('MedicalStamp:2');
    except
      serviceID := 0;
    end;
  end
  else if UpperCase(SysName) = 'XRAY' then
  begin
    try
      serviceID := GetSQLData('select ckup_service_id from ckup_prog_detail ' +
        ' where ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
        ' and ckup_prog_detail_type_id = 4 ');
      simain.LogDebug('MedicalStamp:3');

    except
      serviceID := 0;
    end;
  end
  else
  begin
    try
      serviceID := StrToInt(GetHOSVariable(SysName));
    except
      serviceID := 0;
    end;
  end;

  if serviceID > 0 then
  begin
    simain.LogDebug('MedicalStamp:2');
    tc.Data := hosxp_getdataset('select * from ckup_medical_stamp ' +
      ' where ckup_medical_stamp_first_vn = ''' + FirstVN + '''  ' +
      ' and ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
      ' and ckup_service_id = ''' + IntToStr(serviceID) + '''  ');
    simain.LogDebug('MedicalStamp:3');

    if tc.RecordCount > 0 then
    begin

      tc.First;
      while not tc.Eof do
      begin
        tc.Edit;
        tc.FieldByName('vn').AsString := vn;
        tc.FieldByName('ckup_medical_stamp_first_vn').AsString := FirstVN;
        tc.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
        tc.FieldByName('ckup_medical_stamp_date').AsDateTime :=
          Trunc(DB_datetime);
        tc.FieldByName('ckup_medical_stamp_time').AsDateTime := DB_datetime;
        tc.Post;
        tc.Next;
      end;
    end
    else
    begin
      tc2 := TClientDataSet.Create(nil);
      tc2.Data := hosxp_getdataset('select ps.* from ckup_prog_service ps ' +
        ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '
        + ' where ps.ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
        ' and ps.ckup_service_id = ''' + IntToStr(serviceID) + ''' ');

      simain.LogDebug('MedicalStamp:4');

      tc2.First;
      while not tc2.Eof do
      begin
        tc.Append;
        repeat
          tc.FieldByName('ckup_medical_stamp_id').AsInteger :=
            GetSerialNumber('ckup_medical_stamp_id');
        until GetSQLData('select count(*) from ckup_medical_stamp ' +
          ' where ckup_medical_stamp_id = ''' +
          tc.FieldByName('ckup_medical_stamp_id').AsString + ''' ') = 0;

        tc.FieldByName('ckup_prog_id').AsInteger := ProgramID;
        tc.FieldByName('ckup_service_id').AsInteger :=
          tc2.FieldByName('ckup_service_id').AsInteger;
        tc.FieldByName('vn').AsString := vn;
        tc.FieldByName('ckup_medical_stamp_first_vn').AsString := FirstVN;
        tc.FieldByName('depcode').AsString := fcomputerdepcode;
        tc.FieldByName('staff').AsString := FUserLogin;
        tc.FieldByName('last_update').AsDateTime := DB_datetime;
        tc.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
        tc.FieldByName('ckup_medical_stamp_date').AsDateTime :=
          Trunc(DB_datetime);
        tc.FieldByName('ckup_medical_stamp_time').AsDateTime := DB_datetime;
        tc.Post;
        tc2.Next;
      end;
      tc2.Free;
    end;
    simain.LogDebug('MedicalStamp:6');
    if tc.State in [dsinsert, dsedit] then
      tc.Post;
    if tc.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(tc, 'select * from ckup_medical_stamp ' +
        ' where ckup_medical_stamp_first_vn = ''' + FirstVN + ''' ',
        '', '', '');
      tc.MergeChangeLog;
    end;
  end;
  simain.LogDebug('MedicalStamp:7');
  tc.Free;
end;

function SearchPatientShowActive(mouse_x, mouse_y: integer): string;
var
  s: string;
begin
  SafeLoadPackage('ApplicationDialogPackage.bpl');
  s := vartostr(ExecuteRTTIFunction('PatientSearchFormUnit.TPatientSearchForm',
    'GetPatientSearchHNResultDialog', []).AsVariant);
  if s <> '' then
    result := s
  else
    result := '';
end;

function checkProgDetailType(icode: string): TCheckDetailType;

begin
  icode := trim(icode);
  result := TCheckDetailType.Create;

  if vartostr(GetSQLData('select count(g.lab_items_group_code) ' +
    ' from lab_items_sub_group g ' +
    ' inner join nondrugitems n on g.group_icode = n.icode ' +
    ' where trim(g.group_icode) = ''' + icode + ''' ' +
    ' and n.istatus = ''Y'' ')) > '0' then
  begin
    result.DetailTypeID := 3;

    result.ItemsCode := GetSQLData('select g.lab_items_sub_group_code ' +
      ' from lab_items_sub_group g ' +
      ' inner join nondrugitems n on g.group_icode = n.icode ' +
      ' where trim(g.group_icode) = ''' + icode + ''' ' +
      ' and n.istatus = ''Y'' ');
    simain.LogDebug('check ecode [3]');
    if GetSQLData('select count(ecode) from lab_items_sub_group  ' +
      // *16.1.2018
      ' where lab_items_sub_group_code = ''' + vartostr(result.ItemsCode) +
      ''' ') > 0 then
    begin
      result.LinkCode :=
        vartostr(GetSQLData('select ecode from lab_items_sub_group  ' +
        ' where lab_items_sub_group_code = ''' + vartostr(result.ItemsCode)
        + ''' '));
    end
    else
    begin
      result.LinkCode := '';
    end;
  end
  else if vartostr(GetSQLData('select count(*) ' +
    ' from lab_items where trim(icode) = ''' + icode + ''' ' +
    ' and active_status = ''Y'' ')) > '0' then
  begin
    result.DetailTypeID := 2;
    result.ItemsCode := GetSQLData('select lab_items_code ' +
      ' from lab_items where trim(icode) = ''' + icode + ''' ' +
      ' and active_status = ''Y'' ');
    simain.LogDebug('check ecode [2]'); // *16.1.2018
    if GetSQLData
      ('select count(ecode)  from lab_items where lab_items_code = ''' +
      vartostr(result.ItemsCode) + ''' ' +
      ' and active_status = ''Y'' ') > 0 then
    begin
      result.LinkCode :=
        GetSQLData('select ecode ' + ' from lab_items where lab_items_code = '''
        + vartostr(result.ItemsCode) + ''' ' + ' and active_status = ''Y'' ');;
    end
    else
    begin
      result.LinkCode := '';
    end;

  end
  else if vartostr(GetSQLData('select count(*) ' +
    ' from xray_items where trim(icode) = ''' + icode + ''' ' +
    ' and active_status = ''Y'' ')) > '0' then
  begin
    result.DetailTypeID := 4;
    result.ItemsCode := GetSQLData('select xray_items_code ' +
      ' from xray_items where trim(icode) = ''' + icode + ''' ' +
      ' and active_status = ''Y'' ');
    result.LinkCode := '';
  end
  else
  begin
    result.DetailTypeID := 1;
    result.ItemsCode := null;
    result.LinkCode := '';
  end;

end;

function checkProgDetailTypeCode(icode, DetailType,
  labItemname: string): string;
begin
  icode := trim(icode);

  if labItemname = '' then
    result := '';

  if DetailType = '3' then
  begin
    result := GetSQLData('select g.lab_items_sub_group_code ' +
      ' from lab_items_sub_group g ' +
      ' inner join nondrugitems n on g.group_icode = n.icode ' +
      ' where trim(g.group_icode) = ''' + icode + ''' ' +
      ' and n.istatus = ''Y'' and g.lab_items_sub_group_name = ''' +
      labItemname + ''' ');
    simain.LogDebug('New check  [3]');

  end
  else if DetailType = '2' then
  begin

    result := GetSQLData('select lab_items_code ' +
      ' from lab_items where trim(icode) = ''' + icode + ''' ' +
      ' and active_status = ''Y'' and lab_items_name = ''' +
      labItemname + ''' ');
    simain.LogDebug('New check  [2]');

  end
  else if DetailType = '4' then
  begin
    result := GetSQLData('select xray_items_code ' +
      ' from xray_items where trim(icode) = ''' + icode + ''' ' +
      ' and active_status = ''Y'' and xray_items_name = ''' +
      labItemname + ''' ');
    simain.LogDebug('New check  [4]');

  end
  else
    result := '';

  // result := '';

end;

function checkProgDetailTypeEcode(icode, DetailType,
  labItemcode: string): string;
begin
  icode := trim(icode);

  if labItemcode = '' then
    result := '';

  if DetailType = '3' then
  begin
    if GetSQLData('select count(ecode) from lab_items_sub_group  ' +
      ' where lab_items_sub_group_code = ''' + labItemcode + ''' ') > 0 then
    begin
      result := vartostr(GetSQLData('select ecode from lab_items_sub_group  ' +
        ' where lab_items_sub_group_code = ''' + labItemcode + ''' '));
    end

  end
  else if DetailType = '2' then
  begin

    if GetSQLData
      ('select count(ecode)  from lab_items where lab_items_code = ''' +
      labItemcode + ''' ' + ' and active_status = ''Y'' ') > 0 then
    begin
      result := GetSQLData('select ecode ' +
        ' from lab_items where lab_items_code = ''' + labItemcode + ''' ' +
        ' and active_status = ''Y'' ');;
    end

  end
  else
    result := '';

end;

procedure SearchDialogShow(Fcxedittext: TcxTextEdit; fleft, ftop: integer;
  fFieldCode, fFieldName, fTable: string);
var
  p: TPoint;
  fHOSxPCheckupSearchDiaglogForm: THOSxPCheckupSearchDiaglogForm;
begin

  try
    fHOSxPCheckupSearchDiaglogForm :=
      THOSxPCheckupSearchDiaglogForm.Create(nil);
    p := fHOSxPCheckupSearchDiaglogForm.ScreenToClient
      (fHOSxPCheckupSearchDiaglogForm.ClientToScreen(Fcxedittext.ClientOrigin));
    fHOSxPCheckupSearchDiaglogForm.left := p.x;
    fHOSxPCheckupSearchDiaglogForm.top := p.y;

    fHOSxPCheckupSearchDiaglogForm.fieldcode := fFieldCode;
    fHOSxPCheckupSearchDiaglogForm.FieldName := fFieldName;
    fHOSxPCheckupSearchDiaglogForm.tablesearch := fTable;
    fHOSxPCheckupSearchDiaglogForm.codesearch := Fcxedittext.Text;
    fHOSxPCheckupSearchDiaglogForm.ShowModal;

    if fHOSxPCheckupSearchDiaglogForm.ModalResult = mrok then
    begin

      Fcxedittext.Text := fHOSxPCheckupSearchDiaglogForm.codesearch;
      simain.LogDebug('SearchDialogShow codesearch =[' + Fcxedittext.Text);
      Fcxedittext.TextHint := (fHOSxPCheckupSearchDiaglogForm.xfItemName);
      simain.LogDebug('SearchDialogShow xfItemName =[' + Fcxedittext.TextHint);

    end
    else
    begin
      Fcxedittext.Text := '';
      Fcxedittext.TextHint := '';
    end;

  finally
    fHOSxPCheckupSearchDiaglogForm.Free;
  end;

end;

procedure CheckSave(Validator: TJvValidators);
var
  i, j: integer;
begin
  i := 0;

  BMSCheckupDM.JvValidationSummary1.Summaries.Clear;
  BMSCheckupDM.JvErrorIndicator1.ClearErrors;
  repeat

    if TCustomedit(Validator.Items[i].ControlToValidate).Text <> '' then
    begin

      Validator.Remove(Validator.Items[i]);

    end
    else
    begin
      Validator.Items[i].PropertyToValidate := 'Hint';
      inc(i);
    end;

  until (Validator.Count = i) or (Validator.Count = 0);

end;

procedure addTabMenu;
begin

  { MainForm := TForm(ExecuteRTTIFunction('MainFormUnit.TMainForm',
    'GetMainForm',[]).AsObject);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'CheckupRegister', 'Checkup Register','HOSxPCheckupRegisterFormUnit.THOSxPCheckupRegisterForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'RegisterVisitCheckup', 'RegisterVisit','CheckupRegistryVisitFormUnit.TCheckupRegistryVisitForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'RegisterVisitCheckup', 'RegisterVisit With Company',
    'CheckupRegistryVisitCompanyFormUnit.TCheckupRegistryVisitCompanyForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'RegisterVisitCheckup', 'VisitList','CheckUpMedicalListFormUnit.TCheckUpMedicalListForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);


    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'PackageCheckup', 'Package Checkup','CheckUpProgramListFormUnit.TCheckUpProgramListForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'CheckupCompany', 'Checkup Company','CheckupCompanyListFormUnit.TCheckupCompanyListForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'CheckupProject', 'Checkup Project','HOSxPCheckupProjectListFormUnit.THOSxPCheckupProjectListForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);
    loadpackage('ApplicationSQLQueryPackage.bpl');

    ExecuteRTTIObjectMethod(Mainform, 'AddLargeMenuButton',
    ['Checkup', 'SettingCheckup', 'Setting Checkup','CheckupConnectionFormUnit.TCheckupConnectionForm',
    false, // showmodal or show
    true  // reuse old form case mdichild
    ,-1]);
  }

end;

function GetDatabaseBrand: string;
begin

  FBrandDatabase := LowerCase(sys_db);
  result := LowerCase(sys_db);
end;

function NextEditText(Sender: TObject; Key: Char): TCustomControl;
var
  tabT, j, i: integer;
  cMain: TWinControl;
  leftthis, topthis: integer;
  nextFocusT, xFocus: TControl;
  xstate: boolean;
begin
  result := nil;
  if (Key = #13) or (Key = #9) then
  begin

    cMain := TControl(Sender).Parent;
    nextFocusT := TControl(Sender);
    xFocus := TControl(Sender);
    leftthis := TControl(Sender).left;
    topthis := TControl(Sender).top;
    j := 0;
    i := 0;

    for tabT := 0 to cMain.ControlCount - 1 do
    begin

      if (pos('TcxDB', cMain.Controls[tabT].ClassName) > 0) or
        (pos('TcxText', cMain.Controls[tabT].ClassName) > 0) or
        (pos('TcxCurren', cMain.Controls[tabT].ClassName) > 0) then
      begin

        if (cMain.Controls[tabT].left > leftthis) and
          (cMain.Controls[tabT].top = topthis) then
        begin

          inc(j);
          if j = 1 then
            nextFocusT := cMain.Controls[tabT]
          else
            xFocus := cMain.Controls[tabT];

          if nextFocusT.left > xFocus.left then
            nextFocusT := cMain.Controls[tabT];
        end
        else if (cMain.Controls[tabT].top > topthis) and
          (cMain.Controls[tabT].left < leftthis) and (j = 0) then
        begin
          inc(i);

          if i = 1 then
            nextFocusT := cMain.Controls[tabT]
          else
            xFocus := cMain.Controls[tabT];

          if (nextFocusT.top >= xFocus.top) then
            if (nextFocusT.left > xFocus.left) then
              nextFocusT := cMain.Controls[tabT]
            else
        end;
      end;

    end;

    if (pos('TcxDB', nextFocusT.ClassName) > 0) or
      (pos('TcxText', nextFocusT.ClassName) > 0) or
      (pos('TcxCurren', nextFocusT.ClassName) > 0) then
      nextFocusT := TCustomControl(nextFocusT)
    else
      nextFocusT := TCustomControl(Sender);

    xstate := TCustomControl(nextFocusT).Enabled;
    if Key = #9 then
      TCustomControl(nextFocusT).Enabled := not xstate;
    // if TCustomControl(nextFocusT).Enabled = true then
    // begin
    //
    // TCustomControl(nextFocusT).Enabled := false;
    // end
    // else
    // TCustomControl(nextFocusT).Enabled := true;

    if TCustomControl(nextFocusT).Enabled then
      TCustomControl(nextFocusT).SetFocus;

    result := TCustomControl(nextFocusT);
  end;
end;

function ConcatToOracle(fieldAll: string; fieldNum: integer): string;
var
  str, resultx: string;
  fdx, i: integer;
begin
  result := '';
  fieldAll := fieldAll + ',';
  fdx := 1;
  for i := 1 to 2 do
  begin
    if i = 1 then
    begin

      str := copy(fieldAll, fdx, pos(',', fieldAll));
      str := StringReplace(str, ',', '', [rfReplaceAll]);
      fieldAll := copy(fieldAll, pos(',', fieldAll) + 1, length(fieldAll));
      resultx := str + ',';

    end
    else if i = 2 then
    begin
      str := copy(fieldAll, fdx, pos(',', fieldAll));
      str := StringReplace(str, ',', '', [rfReplaceAll]);
      fieldAll := copy(fieldAll, pos(',', fieldAll) + 1, length(fieldAll));
      resultx := resultx + str + ')';

    end;

    fdx := pos(fieldAll, ',') + 1;
  end;

  fieldAll := StringReplace(fieldAll, ',', '),', [rfReplaceAll]);
  resultx := resultx + fieldAll;
  resultx := copy(resultx, 1, length(resultx) - 1);
  fieldAll := '';
  for i := 1 to fieldNum - 1 do
  begin
    fieldAll := 'concat(' + fieldAll;
  end;
  result := fieldAll + resultx;

end;

procedure SetOpitemrece(xGuid, vn, HN, icode, depCode: string; qty: integer);
var
  tcOpitemrece, tcNondrugs, tcOvst, tcOpiSum: TClientDataSet;

begin
  // CheckServiceOPDGuid();
  icode := trim(icode);
  try
    tcOpitemrece := TClientDataSet.Create(nil);
    tcNondrugs := TClientDataSet.Create(nil);
    tcOvst := TClientDataSet.Create(nil);
    tcOpiSum := TClientDataSet.Create(nil);

    tcNondrugs.Data := hosxp_getdataset
      ('select * from nondrugitems where trim(icode) =''' + icode + '''');
    tcOpitemrece.Data := hosxp_getdataset('select * from opitemrece ' +
      ' where vn =''' + vn + ''' and hn=''' + HN + ''' and trim(icode) =''' +
      icode + ''' ' + ' and hos_guid = ''' + xGuid + ''' ');

    tcOvst.Data := hosxp_getdataset('select * from ovst where vn =''' +
      vn + ''' ');

    if tcOvst.RecordCount = 0 then
      Exit;

    if tcOpitemrece.RecordCount = 0 then
    begin
      tcOpitemrece.Append;
      tcOpitemrece.FieldByName('hos_guid').AsString := xGuid;
      tcOpitemrece.FieldByName('vn').AsString := vn;
      tcOpitemrece.FieldByName('hn').AsString := HN;

    end
    else
    begin
      Exit;
      tcOpitemrece.Edit;

    end;
    tcOpitemrece.FieldByName('icode').AsString := icode;
    tcOpitemrece.FieldByName('qty').AsInteger := qty;
    tcOpitemrece.FieldByName('drugusage').AsString := '';
    tcOpitemrece.FieldByName('idr').AsString := 'N/A';
    tcOpitemrece.FieldByName('iperday').AsInteger := 0;
    tcOpitemrece.FieldByName('iperdose').AsInteger := 0;
    tcOpitemrece.FieldByName('unitprice').AsFloat :=
      tcNondrugs.FieldByName('price').AsFloat;
    tcOpitemrece.FieldByName('vstdate').AsDateTime :=
      tcOvst.FieldByName('vstdate').AsDateTime;
    tcOpitemrece.FieldByName('vsttime').AsDateTime :=
      tcOvst.FieldByName('vsttime').AsDateTime;
    tcOpitemrece.FieldByName('rxdate').AsDateTime := GetServerDate;
    tcOpitemrece.FieldByName('rxtime').AsDateTime := GetServerTime;
    tcOpitemrece.FieldByName('dep_code').AsString := depCode;
    tcOpitemrece.FieldByName('sub_type').AsString :=
      tcNondrugs.FieldByName('item_subtype_id').AsString;
    tcOpitemrece.FieldByName('income').AsString :=
      tcNondrugs.FieldByName('income').AsString;
    simain.LogDebug('income:' + tcNondrugs.FieldByName('income').AsString);

    tcOpitemrece.FieldByName('paidst').AsString :=
      tcNondrugs.FieldByName('paidst').AsString;
    tcOpitemrece.FieldByName('pttype').AsString :=
      tcOvst.FieldByName('pttype').AsString;
    tcOpitemrece.FieldByName('node_id').AsString := '';
    tcOpitemrece.FieldByName('last_modified').AsDateTime := DB_datetime;
    tcOpitemrece.FieldByName('staff').AsString := FUserLogin;
    tcOpitemrece.FieldByName('sum_price').AsFloat :=
      qty * tcNondrugs.FieldByName('price').AsFloat;

    if tcOpitemrece.State in [dsinsert, dsedit] then
      tcOpitemrece.Post;

    { tcOpiSum.Data := Hosxp_getdataset('select * from opitemrece_summary  '+
      ' where vn ='''+vn+''' and icode ='''+icode+''' ');
      if tcOpiSum.RecordCount = 0 then
      begin
      tcOpiSum.Append;
      tcOpiSum.FieldByName('hos_guid').AsString := GetNewGuid;
      tcOpiSum.FieldByName('opitemrece_id').AsInteger := GetSerialNumber('opitemrece_id');
      tcOpiSum.FieldByName('vn').AsString := vn;
      end else
      begin
      tcOpiSum.Edit;
      end;
      tcOpiSum.FieldByName('icode').AsString := icode;
      tcOpiSum.FieldByName('income').AsString := tcNondrugs.FieldByName(
      'income').AsString;
      tcOpiSum.FieldByName('qty').AsInteger := qty;
      tcOpiSum.FieldByName('sum_price').AsFloat := qty*tcNondrugs.FieldByName(
      'price').AsFloat;
      tcOpiSum.FieldByName('department').AsString := 'OPD';
      tcOpiSum.FieldByName('rxdate').AsDateTime := db_datetime;

      if tcOpiSum.State in [dsedit,dsinsert] then
      tcOpiSum.Post; }

    if tcOpitemrece.ChangeCount > 0 then
      hosxp_updatedelta(tcOpitemrece.Delta, 'select * from opitemrece ' +
        ' where vn =''' + vn + ''' and hn=''' + HN + ''' and icode =''' +
        icode + ''' ');

    { if tcOpiSum.ChangeCount > 0 then
      HOSxP_UpdateDelta(tcOpiSum.Delta,'select * from opitemrece_summary  '+
      ' where vn ='''+vn+''' and icode ='''+icode+''' ');

      tcOpiSum.Data := Hosxp_getdataset('select * from visit_pttype '+
      ' where vn ='''+vn+''' and pttype ='''+tcOvst.FieldByName('pttype').AsString+'''');

      if tcOpiSum.RecordCount = 0 then
      begin
      tcOpiSum.Append;
      tcOpiSum.FieldByName('vn').AsString := vn;
      tcOpiSum.FieldByName('pttype').AsString := tcOvst.FieldByName(
      'pttype').AsString;
      tcOpiSum.FieldByName('pttype_number').AsInteger := 1;
      tcOpiSum.Post;

      if tcOpiSum.ChangeCount > 0 then
      HOSxP_UpdateDelta(tcOpiSum.Delta,'select * from visit_pttype '+
      ' where vn ='''+vn+''' and pttype ='''+tcOvst.FieldByName('pttype').AsString+'''');
      end; }

    try
      DoResyncVN(vn);
    except

    end;

  finally
    tcOpitemrece.Free;
    tcNondrugs.Free;
    tcOvst.Free;
    tcOpiSum.Free;
  end;

end;

function CheckPID(pid: string): boolean;
var
  i: integer;
  nMod, nValue, cv: integer;
  snmod: string;
begin
  pid := StringReplace(pid, '-', '', [rfReplaceAll]);
  result := false;
  if length(StringReplace(pid, '-', '', [rfReplaceAll])) <> 13 then
    Exit;

  try

    cv := StrToInt(copy(pid, 1, 1));
    nValue := cv * 13;

    for i := 2 to 12 do
    begin
      cv := StrToInt(copy(pid, i, 1));
      nValue := nValue + (cv * (14 - i));

    end;

    nMod := 11 - (nValue mod 11);
    snmod := IntToStr(nMod);
    snmod := copy(snmod, length(snmod), 1);
    result := copy(pid, 13, 1) = snmod;

  except
    result := false;

  end;

end;

function GetHOSVariable(sn: string): string;
var
  tc: TClientDataSet;
begin
  tc := TClientDataSet.Create(nil);
  try
    with tc do
    begin
      application.processmessages;
      result := '';
      close;

      Data := hosxp_getdataset
        ('select count(*) as cc from sys_var where sys_name=''' + sn + '''');

      if FieldByName('cc').AsInteger > 0 then
      begin
        close;

        Data := hosxp_getdataset
          ('select sys_value from sys_var where sys_name=''' + sn + '''');

        // application.processmessages;
        result := FieldByName('sys_value').AsString;

        close;
      end
      else
      begin
        close;

        Data := hosxp_getdataset('select * from sys_var where sys_name=''' +
          sn + '''');

        application.processmessages;
        insert;
        FieldByName('sys_name').AsString := sn;
        Post;

        if ChangeCount > 0 then
          hosxp_updatedelta(Delta, 'select * from sys_var where sys_name=''' +
            sn + '''');

      end;
      close;
    end;

  finally

    tc.Free;
  end;

end;

procedure VisitToHOSxP(vn, HN, pttype: string; vnDateTime: Tdatetime;
  serviceT, preVisitID: integer);
var
  hosVnStCDS, hosVnInsertCDS, hosVisitNameCDS, hosOVSTCDS, hosOvstSeq,
    hosPatientCDS, VNpttypeCDS, tc: TClientDataSet;
  empID, seqID, xServiceT, pttype_company_contact_id: integer;
  xVisitDate: Tdatetime;
begin

  try

    hosOVSTCDS := TClientDataSet.Create(nil);

    simain.LogWarning('CHECKUP : insert ovst : ' + vn);
    if length(IntToStr(serviceT)) > 0 then
      xServiceT := serviceT; //

    hosOVSTCDS := TClientDataSet.Create(nil);
    hosOVSTCDS.Data := hosxp_getdataset('select * from ovst where vn = ''' +
      vn + '''');

    if hosOVSTCDS.RecordCount = 0 then
    begin
      hosOVSTCDS.Append;
      hosOVSTCDS.FieldByName('hos_guid').AsString := GetNewGuid;
      hosOVSTCDS.FieldByName('ovst_key').AsString :=
        GetOvstKeyMD5(Fhospitalcode, vn);
      hosOVSTCDS.FieldByName('hn').AsString := HN;
      hosOVSTCDS.FieldByName('vn').AsString := vn;
      hosOVSTCDS.FieldByName('vstdate').AsDateTime := Trunc(vnDateTime);
      xVisitDate := hosOVSTCDS.FieldByName('vstdate').AsDateTime;
      hosOVSTCDS.FieldByName('vsttime').AsDateTime := GetServerTime;
      hosOVSTCDS.FieldByName('doctor').AsString := fdoctor_code;
      hosOVSTCDS.FieldByName('pttype').AsString := pttype;
      hosOVSTCDS.FieldByName('cur_dep').AsString := fcomputerdepcode;
      // hosOVSTCDS.FieldByName('ovstist').AsString := Format('%.2d',getsqldata('select ckup_service_type_id from ckup_ovst'));
      hosOVSTCDS.FieldByName('ovstist').AsString := Format('%.2d', [xServiceT]);
      hosOVSTCDS.FieldByName('hcode').AsString := Fhospitalcode;

      // hosOVSTCDS.FieldByName('oqueue').AsInteger :=
      // GetSerialNumber('ovst-q-'+FormatThaiDate('yymmdd', GetServerDate));

      // repeat
      // hosOVSTCDS.FieldByName('oqueue').AsInteger :=
      // GetSerialNumber('ovst-q-'+FormatThaiDate('yymmdd', GetServerDate));
      // until GetSQLData('select count(*) as cc from ovst where vstdate = "'+
      // FormatDateTime('yyyy-mm-dd',GetServerDate)+ '" and oqueue = '+
      // IntToStr(hosOVSTCDS.FieldByName('oqueue').AsInteger)) =0;

      repeat
        hosOVSTCDS.FieldByName('oqueue').AsInteger :=
          GetSerialNumber('ovst-q-' + FormatThaiDate('eemmdd', xVisitDate));
      until GetSQLData('select count(*) as cc from ovst where vstdate = "' +
        FormatDateTime('yyyy-mm-dd', xVisitDate) + '" and oqueue = ' +
        hosOVSTCDS.FieldByName('oqueue').AsString) = 0;

      hosOVSTCDS.FieldByName('visit_type').AsString := 'I';
      hosOVSTCDS.FieldByName('cur_dep_busy').AsString := 'N';
      hosOVSTCDS.FieldByName('staff').AsString := username;
      hosOVSTCDS.FieldByName('cur_dep_time').AsDateTime := GetServerTime;
      hosOVSTCDS.FieldByName('main_dep').AsString := fcomputerdepcode;
      hosOVSTCDS.FieldByName('spclty').AsString :=
        vartostr(GetSQLData('select spclty from kskdepartment  ' +
        ' where depcode =''' + fcomputerdepcode + ''' '));
      hosOVSTCDS.Post;
    end;

    if hosOVSTCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(hosOVSTCDS, 'select * from ovst ' + ' where vn ='''
        + vn + '''', '', '', vn);
      hosOVSTCDS.MergeChangeLog;
    end;

    hosOvstSeq := TClientDataSet.Create(nil);
    if (not(GetHOSVariable('checkup_use_old_visit') = 'Y')) or
      (GetSQLData('select count(vn) from ovst_seq where vn = ''' + vn +
      ''' ') = 0) then
    begin
      repeat
        seqID := GetSerialNumber('seq_id');
      until (GetSQLData('select count(*) from ovst_seq ' + ' where seq_id = '''
        + IntToStr(seqID) + ''' ') = 0);

      hosOvstSeq.Data := hosxp_getdataset('select * from ovst_seq ' +
        ' where vn = ''' + vn + ''' and seq_id = ''' + IntToStr(seqID) + ''' ');

      if hosOvstSeq.RecordCount = 0 then
      begin
        hosOvstSeq.Append;
        hosOvstSeq.FieldByName('seq_id').AsInteger := seqID;
        hosOvstSeq.FieldByName('vn').AsString := vn;
        hosOvstSeq.FieldByName('finance_status_flag').AsInteger := 1;
        hosOvstSeq.FieldByName('update_datetime').AsDateTime :=
          GetServerDateTime;
        hosOvstSeq.FieldByName('last_check_datetime').AsDateTime :=
          GetServerDateTime;
        hosOvstSeq.FieldByName('hospital_department_id').AsInteger :=
          StrToInt(fhospitaldepartmentID);
        hosOvstSeq.FieldByName('register_depcode').AsString := fcomputerdepcode;
        hosOvstSeq.FieldByName('register_computer').AsString := FcomputerName;
        hosOvstSeq.FieldByName('has_arrear').AsString := 'N';

        hosOvstSeq.Post;
      end;

      if hosOvstSeq.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(hosOvstSeq, 'select * from ovst_seq ' +
          ' where vn = ''' + vn + ''' and seq_id = ''' + IntToStr(seqID) +
          ''' ', '', '', '');
        hosOvstSeq.MergeChangeLog;
      end;
    end;

    hosPatientCDS := TClientDataSet.Create(nil);
    VNpttypeCDS := TClientDataSet.Create(nil);
    hosVnStCDS := TClientDataSet.Create(nil);
    hosVnInsertCDS := TClientDataSet.Create(nil);
    hosVisitNameCDS := TClientDataSet.Create(nil);

    hosPatientCDS.Data := hosxp_getdataset
      ('select concat(pt.pname,pt.fname,'' '',pt.lname)as ptname,pt.* ' +
      ' from patient pt ' + ' where pt.hn =''' + HN + ''' ');

    VNpttypeCDS.Data := hosxp_getdataset('select * from visit_pttype ' +
      ' where vn = ''' + vn + ''' and pttype = ''' + pttype + ''' ');

    if VNpttypeCDS.RecordCount = 0 then
    begin
      VNpttypeCDS.Append;
      VNpttypeCDS.FieldByName('vn').AsString := vn;
      VNpttypeCDS.FieldByName('pttype').AsString := pttype;
      VNpttypeCDS.FieldByName('pttype_number').AsInteger := 1;

      try
        empID := GetSQLData('select emp_id from emp ' + ' where emp_cid = ''' +
          hosPatientCDS.FieldByName('cid').AsString + '''');
      except
        empID := 0;
      end;

      if preVisitID > 0 then
      begin
        pttype_company_contact_id := 0;
        pttype_company_contact_id :=
          GetSQLData('select pttype_company_contact_id from ckup_pre_visit ' +
          ' where ckup_pre_visit_id=' + IntToStr(preVisitID));
        if pttype_company_contact_id > 0 then
        begin
          tc := TClientDataSet.Create(nil);
          try

            tc.Data := hosxp_getdataset
              (' 	SELECT  ' + ' 		p1.pttype_company_contact_id,  ' +
              ' 		p1.company_id  ' + ' 	FROM  ' +
              ' 		pttype_company_contact p1,  ' + ' 		company_contact c1   '
              + ' 	WHERE  ' +
              ' 		c1.company_id = p1.company_id  and  p1.pttype_company_contact_id='
              + IntToStr(pttype_company_contact_id));

            if tc.RecordCount > 0 then
            begin

              VNpttypeCDS.FieldByName('company_id').AsInteger :=
                tc.FieldByName('company_id').AsInteger;
              VNpttypeCDS.FieldByName('contract_id').AsInteger :=
                tc.FieldByName('pttype_company_contact_id').AsInteger;

            end;

          finally
            tc.Free;
          end;
        end;

      end;

      if empID > 0 then
        VNpttypeCDS.FieldByName('emp_id').AsInteger := empID;

      VNpttypeCDS.FieldByName('update_datetime').AsDateTime :=
        GetServerDateTime;
      VNpttypeCDS.FieldByName('staff').AsString := username;
      VNpttypeCDS.Post;
    end;

    if VNpttypeCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(VNpttypeCDS, 'select * from visit_pttype ' +
        ' where vn = ''' + vn + ''' and pttype = ''' + pttype + ''' ',
        '', '', vn);
      VNpttypeCDS.MergeChangeLog;
    end;

  finally
    hosVnStCDS.Free;
    hosVnInsertCDS.Free;
    hosVisitNameCDS.Free;
    hosOVSTCDS.Free;
    hosOvstSeq.Free;
    VNpttypeCDS.Free;
  end;
end;

procedure LabOrder(vn, HN, LabIcode: string; LabFormName: string);
var
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: Tdatetime;
  labExitCDS: TClientDataSet;
  xcode: string;
  trackList: string;
  caltime: TTime;
begin
  try
    caltime := Time;
    LabIcode := trim(LabIcode);

    LabSubGroupCDS := TClientDataSet.Create(nil);
    LabItemsCDS := TClientDataSet.Create(nil);

    LabSubGroupCDS.Data := hosxp_getdataset
      ('select * from lab_items_sub_group where trim(group_icode) = ''' +
      LabIcode + '''   ');
    LabItemsCDS.Data := hosxp_getdataset
      ('select * from lab_items where trim(icode) = ''' + LabIcode + ''' ');

    xcode := '0' + LabItemsCDS.FieldByName('lab_items_code').AsString;

    labExitCDS := TClientDataSet.Create(nil);
    labExitCDS.Data := hosxp_getdataset('select * from ckup_lab_exit ' +
      ' where ckup_lab_exit_hn = ''' + HN + ''' ' + ' and ckup_lab_exit_lab ='''
      + xcode + ''' ' + ' and ckup_lab_exit_order_year = ''' +
      FormatDateTime('yyyy', GetServerDate) + ''' ');

    if labExitCDS.RecordCount > 0 then
      Exit
    else
    begin
      // labExitCDS.Append;
      // repeat
      // labExitCDS.FieldByName('ckup_lab_exit_id').AsInteger :=
      // GetSerialNumber('ckup_lab_exit_id');
      // until getsqldata('select count(*) from ckup_lab_exit '+
      // ' where ckup_lab_exit_id = '''+
      // labExitCDS.FieldByName('ckup_lab_exit_id').asstring+''' ') = 0;
      //
      // labExitCDS.FieldByName('ckup_lab_exit_hn').AsString := HN;
      // labExitCDS.FieldByName('ckup_lab_exit_lab').AsInteger :=
      // LabItemsCDS.FieldByName('lab_items_code').AsInteger;
      // labExitCDS.FieldByName('ckup_lab_exit_order_year').AsString :=
      // FormatDateTime('yyyy',GetServerDate);
      // labExitCDS.FieldByName('update_data').AsDateTime := GetServerDate;
      // labExitCDS.Post;
      //
      // if labExitCDS.ChangeCount > 0 then
      // HOSxP_UpdateDelta(labExitCDS.Delta,'select * from ckup_lab_exit '+
      // ' where ckup_lab_exit_id = '''+labExitCDS.FieldByName('ckup_lab_exit_id').AsString+''' ');

    end;
    labExitCDS.Free;

    if LabFormName = '' then
      LabFormName := 'CHECKUP';

    if LabSubGroupCDS.RecordCount > 0 then
      LabGroup := true
    else if LabItemsCDS.RecordCount > 0 then
      LabGroup := false
    else
      Exit;

    LabHeadCDS := TClientDataSet.Create(nil);
    LaborderCDS := TClientDataSet.Create(nil);
    LabOrderServiceCDS := TClientDataSet.Create(nil);
    LabSubGroupListCDS := TClientDataSet.Create(nil);
    LabLISTrackCDS := TClientDataSet.Create(nil);
    LabLISCompCDS := TClientDataSet.Create(nil);

    LabLISCompCDS.Data := hosxp_getdataset('select * from lab_lis_company');

    // try
    // orderDate := GetSQLData('select vstdate from ovst where vn = ''' +
    // vn + '''');
    //
    // except
    // end;
    // try
    // OrderTime := GetSQLData('select vsttime from ovst where vn = ''' +
    // vn + '''');
    //
    // except
    // end;

    orderDate := GetServerDate;
    OrderTime := GetServerTime;

    doctorCode :=
      vartostr(GetSQLData('select doctorcode from opduser where loginname =' +
      ' ''' + FUserLogin + ''''));

    LabHeadCDS.Data := hosxp_getdataset('select * from lab_head ' +
      ' where vn = ''' + vn + ''' and form_name = ''' + LabFormName + ''' ');

    if LabHeadCDS.RecordCount = 0 then
    begin
      LabHeadCDS.Append;
      orderNumber := 0;
      try
        orderNumber :=
          GetSQLData
          ('select case when v.ckup_pre_lab_order_number is null then ' +
          '  0 else v.ckup_pre_lab_order_number end ' + ' from ckup_ovst o ' +
          ' inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id ' +
          ' where o.vn = ''' + vn + ''' ' +
          ' and v.ckup_pre_lab_order_number not in (' +
          '   select lab_order_number from lab_head ' + '   where vn = ''' + vn
          + ''' )');
      except
        orderNumber := 0;
      end;

      if orderNumber = 0 then
      begin
        repeat
          orderNumber := GetSerialNumber('lab_order_number');
        until GetSQLData('select count(*) from lab_head ' +
          ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ') = 0;
      end;

      LabHeadCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
      LabHeadCDS.FieldByName('doctor_code').AsString := doctorCode;
      LabHeadCDS.FieldByName('vn').AsString := vn;
      LabHeadCDS.FieldByName('hn').AsString := HN;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
      LabHeadCDS.FieldByName('form_name').AsString := LabFormName;
      LabHeadCDS.FieldByName('department').AsString := 'OPD';
      LabHeadCDS.FieldByName('order_staff').AsString :=
        vartostr(GetSQLData
        ('select loginname from opduser where doctorcode = ''' + fdoctor_code
        + ''' '));
      LabHeadCDS.FieldByName('order_computer_name').AsString := ComputerName;
      LabHeadCDS.FieldByName('order_department').AsString := fcomputerdepcode;

      LabLISTrackCDS.Data := hosxp_getdataset
        ('select * from lab_lis_track where 1<0 ');

      trackList := '';
      LabLISCompCDS.First;
      while not LabLISCompCDS.Eof do
      begin

        LabLISTrackCDS.Append;
        repeat
          trackID := GetSerialNumber('lab_lis_track_id');
        until GetSQLData('select count(*) from lab_lis_track ' +
          ' where lab_lis_track_id = ' + IntToStr(trackID)) = 0;

        if LabLISCompCDS.RecNo = 1 then
          trackList := IntToStr(trackID)
        else
          trackList := trackList + ',' + IntToStr(trackID);

        LabLISTrackCDS.FieldByName('lab_lis_track_id').AsInteger := trackID;
        LabLISTrackCDS.FieldByName('lab_lis_track_datetime').AsDateTime :=
          orderDate + Time;
        LabLISTrackCDS.FieldByName('lab_order_number').AsString :=
          EncryptTextWithKey(IntToStr(orderNumber), IntToStr(trackID) + ':' +
          Fhospitalcode);
        LabLISTrackCDS.FieldByName('lab_lis_track_type').AsString :=
          EncryptTextWithKey('ORDER-ENTRY', IntToStr(trackID) + ':' +
          Fhospitalcode);
        LabLISTrackCDS.FieldByName('gateway_flag').AsInteger := 0;
        LabLISTrackCDS.FieldByName('lab_lis_company_id').AsInteger :=
          LabLISCompCDS.FieldByName('lab_lis_company_id').AsInteger;
        LabLISTrackCDS.Post;

        LabLISCompCDS.Next;
      end;

      if LabLISTrackCDS.ChangeCount > 0 then
        hosxp_updatedelta(LabLISTrackCDS.Delta,
          'select * from lab_lis_track where lab_lis_track_id in (' +
          trackList + ') ');

    end
    else
    begin
      LabHeadCDS.Edit;
      orderNumber := LabHeadCDS.FieldByName('lab_order_number').AsInteger;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
    end;
    LabHeadCDS.FieldByName('hospital_department_id').AsString :=
      fhospitaldepartmentID;

    LabOrderServiceCDS.Data :=
      hosxp_getdataset('select * from lab_order_service ' +
      ' where lab_order_number = ' + VarToStrDef(IntToStr(orderNumber), '0') +
      ' and trim(icode) = ''' + LabIcode + ''' ');

    if LabOrderServiceCDS.RecordCount = 0 then
    begin

      repeat
        orderServiceID := GetSerialNumber('lab_order_service_id');
      until GetSQLData('select count(*) from lab_order_service ' +
        ' where lab_order_service_id = ''' + IntToStr(orderServiceID) +
        ''' ') = 0;

      LabOrderServiceCDS.Append;
      LabOrderServiceCDS.FieldByName('lab_order_service_id').AsInteger :=
        orderServiceID;
      LabOrderServiceCDS.FieldByName('lab_order_number').AsInteger :=
        orderNumber;

      if LabGroup then
      begin
        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'PROFILE';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabSubGroupCDS.FieldByName('group_price').AsFloat;
        except
        end;

        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_name').AsString;
      end
      else
      begin
        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'ITEM';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabItemsCDS.FieldByName('service_price').AsFloat;
        except
        end;
        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
      end;

      LabOrderServiceCDS.FieldByName('vn').AsString := vn;
      LabOrderServiceCDS.FieldByName('icode').AsString := LabIcode;
      LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';
      LabOrderServiceCDS.Post;

      if LabOrderServiceCDS.ChangeCount > 0 then
      begin

        HOSxP_UpdateDelta_log(LabOrderServiceCDS,
          'select * from lab_order_service  where lab_order_service_id =''' +
          IntToStr(orderServiceID) + '''', '', '', orderNumber);
        LabOrderServiceCDS.MergeChangeLog;
      end;

    end;

    if LabGroup then
    begin
      xcode := '';
      xcode := GetSQLSubQueryData('select ckup_lab_exit_lab from ckup_lab_exit '
        + ' where ckup_lab_exit_hn = ''' + HN + ''' ' +
        ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
        GetServerDate) + ''' ');

      LabSubGroupListCDS.Data :=
        hosxp_getdataset
        ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
        ' from lab_items_sub_group_list g ' +
        ' inner join lab_items i on g.lab_items_code = i.lab_items_code ' +
        ' where g.lab_items_sub_group_code = ''' + '0' +
        LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString + ''' '
        + ' and g.lab_items_code not in (' + xcode +
        ') order by g.lab_items_code ');

      LaborderCDS.Data := hosxp_getdataset('select * from lab_order ' +
        ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ' +
        ' and lab_items_sub_group_code = ''' + '0' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString + ''' ');

      if LaborderCDS.RecordCount = 0 then
      begin

        LabSubGroupListCDS.First;
        while not LabSubGroupListCDS.Eof do
        begin

          LaborderCDS.Append;
          LaborderCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
          LaborderCDS.FieldByName('lab_items_code').AsInteger :=
            LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
          LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
          LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_normal_value').AsString;
          LaborderCDS.FieldByName('confirm').AsString := 'N';
          LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger :=
            LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
          LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
          LaborderCDS.FieldByName('order_type').AsString := 'A';
          LaborderCDS.Post;

          LabSubGroupListCDS.Next;
        end;

      end;

      if LaborderCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(LaborderCDS, 'select * from lab_order ' +
          ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ' +
          ' and lab_items_sub_group_code = ''' + '0' +
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
          ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;

    end
    else
    begin
      LaborderCDS.Data := hosxp_getdataset('select * from lab_order ' +
        ' where lab_order_number = ''' + IntToStr(orderNumber) +
        ''' and lab_items_code = ''' + '0' + LabItemsCDS.FieldByName
        ('lab_items_code').AsString + ''' ');
      if LaborderCDS.RecordCount = 0 then
      begin
        LaborderCDS.Append;
        LaborderCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
        LaborderCDS.FieldByName('lab_items_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
        LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_normal_value').AsString;
        LaborderCDS.FieldByName('confirm').AsString := 'N';
        LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
        LaborderCDS.FieldByName('order_type').AsString := 'A';
        LaborderCDS.FieldByName('specimen_code').AsInteger := 0;
        LaborderCDS.Post;

      end;

      if LaborderCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(LaborderCDS, 'select * from lab_order ' +
          ' where lab_order_number = ''' + IntToStr(orderNumber) +
          ''' and lab_items_code = ''0' + LabItemsCDS.FieldByName
          ('lab_items_code').AsString + ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;
    end;

    if LabGroup then
    begin
      labSubGroupList := '';
      labSubGroupList :=
        StringReplace
        (GetSQLSubQueryData('select distinct lab_items_sub_group_code ' +
        ' from  lab_order  ' + ' where lab_order_number =''' +
        IntToStr(orderNumber) + ''''), #39, '', [rfReplaceAll]);
      labSubGroupList := StringReplace(labSubGroupList, ',', ' ',
        [rfReplaceAll]);
      labSubGroupList := StringReplace(trim(labSubGroupList), ' ', ',',
        [rfReplaceAll]);
      labSubGroupList := StringReplace(trim(labSubGroupList), '-1,', '',
        [rfReplaceAll]);

      LabHeadCDS.FieldByName('sub_group_list').AsString := labSubGroupList;
    end;

    if LabHeadCDS.State in [dsedit, dsinsert] then
      LabHeadCDS.Post;

    if LabHeadCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from lab_head ' +
        ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ', '', '',
        orderNumber);
      LabHeadCDS.MergeChangeLog;
    end;

  finally
    LabSubGroupCDS.Free;
    LabItemsCDS.Free;
    if Assigned(LabHeadCDS) then
      LabHeadCDS.Free;
    if Assigned(LaborderCDS) then
      LaborderCDS.Free;
    if Assigned(LabSubGroupListCDS) then
      LabSubGroupListCDS.Free;
  end;
  caltime := Time - caltime;
  simain.LogWarning('Lab order time >> ' + FormatDateTime('hh:nn:ss zzz',
    caltime));
end;

procedure PreLabOrder(preOrderNumber: integer; HN, LabIcode: string;
  LabFormName: string);
var
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: Tdatetime;

begin
  try
    LabIcode := trim(LabIcode);
    LabSubGroupCDS := TClientDataSet.Create(nil);
    LabItemsCDS := TClientDataSet.Create(nil);

    LabSubGroupCDS.Data := hosxp_getdataset
      ('select *  from lab_items_sub_group where trim(group_icode) = ''' +
      LabIcode + ''' ');
    LabItemsCDS.Data := hosxp_getdataset
      ('select *  from lab_items where trim(icode) = ''' + LabIcode + ''' ');

    if LabFormName = '' then
      LabFormName := 'CHECKUP';

    if LabSubGroupCDS.RecordCount > 0 then
      LabGroup := true
    else if LabItemsCDS.RecordCount > 0 then
      LabGroup := false
    else
      Exit;

    LabHeadCDS := TClientDataSet.Create(nil);
    LaborderCDS := TClientDataSet.Create(nil);
    LabOrderServiceCDS := TClientDataSet.Create(nil);
    LabSubGroupListCDS := TClientDataSet.Create(nil);
    LabLISTrackCDS := TClientDataSet.Create(nil);
    LabLISCompCDS := TClientDataSet.Create(nil);

    LabLISCompCDS.Data := hosxp_getdataset('select * from lab_lis_company');

    try
      orderDate := GetSQLData
        ('select ckup_pre_visit_vstdate from ckup_pre_visit ' +
        ' where ckup_pre_lab_order_number = ''' +
        IntToStr(preOrderNumber) + '''');
    except
    end;

    try
      OrderTime := GetSQLData
        ('select ckup_pre_visit_vsttime from ckup_pre_visit ' +
        ' where ckup_pre_lab_order_number = ''' +
        IntToStr(preOrderNumber) + '''');
    except
    end;

    doctorCode := fdoctor_code;
    orderNumber := preOrderNumber;

    LabHeadCDS.Data := hosxp_getdataset('select * from ckup_pre_lab_head ' +
      ' where ckup_pre_lab_order_number = ''' + IntToStr(preOrderNumber) + ''' '
      + ' and form_name = ''' + LabFormName + ''' ');

    if LabHeadCDS.RecordCount = 0 then
    begin
      LabHeadCDS.Append;

      // repeat
      // orderNumber := GetSerialNumber('lab_order_number');
      // until GetSQLData('select count(*) from lab_head ' +
      // ' where lab_order_number = ''' + inttostr(orderNumber) + ''' ') = 0;

      LabHeadCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
        orderNumber;
      LabHeadCDS.FieldByName('doctor_code').AsString := doctorCode;
      // LabHeadCDS.FieldByName('vn').AsString := vn;
      LabHeadCDS.FieldByName('hn').AsString := HN;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
      LabHeadCDS.FieldByName('form_name').AsString := LabFormName;
      LabHeadCDS.FieldByName('department').AsString := 'OPD';
      LabHeadCDS.FieldByName('order_computer_name').AsString := FcomputerName;
      LabHeadCDS.FieldByName('order_department').AsString := fcomputerdepcode;

    end
    else
    begin
      LabHeadCDS.Edit;
      orderNumber := LabHeadCDS.FieldByName('ckup_pre_lab_order_number')
        .AsInteger;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
    end;

    LabHeadCDS.FieldByName('hospital_department_id').AsString :=
      fhospitaldepartmentID;
    LabOrderServiceCDS.Data :=
      hosxp_getdataset('select * from ckup_pre_lab_order_service ' +
      ' where ckup_pre_lab_order_number =''' +
      VarToStrDef(IntToStr(orderNumber), '0') + ''' ' + ' and trim(icode) = '''
      + LabIcode + ''' ');

    if LabOrderServiceCDS.RecordCount = 0 then
    begin
      repeat
        orderServiceID := GetSerialNumber('ckup_pre_lab_order_service_id');
      until GetSQLData('select count(*) from ckup_pre_lab_order_service ' +
        ' where ckup_pre_lab_order_service_id = ''' + IntToStr(orderServiceID) +
        ''' ') = 0;

      LabOrderServiceCDS.Append;
      LabOrderServiceCDS.FieldByName('ckup_pre_lab_order_service_id').AsInteger
        := orderServiceID;
      LabOrderServiceCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
        orderNumber;

      if LabGroup then
      begin
        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'PROFILE';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabSubGroupCDS.FieldByName('group_price').AsFloat;
        except
        end;

        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabSubGroupCDS.FieldByName('lab_items_sub_group_name').AsString;
      end
      else
      begin
        LabOrderServiceCDS.FieldByName('lab_order_type').AsString := 'ITEM';
        try
          LabOrderServiceCDS.FieldByName('price').AsFloat :=
            LabItemsCDS.FieldByName('service_price').AsFloat;
        except
        end;
        LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LabOrderServiceCDS.FieldByName('lab_name').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
      end;

      // LabOrderServiceCDS.FieldByName('vn').AsString := vn;
      LabOrderServiceCDS.FieldByName('icode').AsString := LabIcode;
      LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

      LabOrderServiceCDS.Post;

      if LabOrderServiceCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(LabOrderServiceCDS,
          ' select * from ckup_pre_lab_order_service ' +
          ' where ckup_pre_lab_order_service_id =''' + IntToStr(orderServiceID)
          + '''', '', '', orderNumber);
        LabOrderServiceCDS.MergeChangeLog;
      end;

    end;

    if LabGroup then
    begin

      LabSubGroupListCDS.Data :=
        hosxp_getdataset
        ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
        ' from lab_items_sub_group_list g ' +
        ' left outer join lab_items i on g.lab_items_code = i.lab_items_code ' +
        ' where g.lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString +
        ''' order by g.lab_items_code ');

      LaborderCDS.Data := hosxp_getdataset('select * from ckup_pre_lab_order ' +
        ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) + ''' '
        + ' and lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString + ''' ');

      if LaborderCDS.RecordCount = 0 then
      begin
        LabSubGroupListCDS.First;
        while not LabSubGroupListCDS.Eof do
        begin

          LaborderCDS.Append;
          LaborderCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
            orderNumber;
          LaborderCDS.FieldByName('lab_items_code').AsInteger :=
            LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
          LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
          LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
            LabSubGroupListCDS.FieldByName('lab_items_normal_value').AsString;
          LaborderCDS.FieldByName('confirm').AsString := 'N';
          LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger :=
            LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
          LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
          LaborderCDS.FieldByName('order_type').AsString := 'A';
          LaborderCDS.Post;

          LabSubGroupListCDS.Next;
        end;

      end;

      if LaborderCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(LaborderCDS, 'select * from ckup_pre_lab_order ' +
          ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) +
          ''' ' + ' and lab_items_sub_group_code = ''' +
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
          ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;

    end
    else
    begin
      LaborderCDS.Data := hosxp_getdataset('select * from ckup_pre_lab_order ' +
        ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) + ''' '
        + ' and lab_items_code = ''' + LabItemsCDS.FieldByName('lab_items_code')
        .AsString + ''' ');

      if LaborderCDS.RecordCount = 0 then
      begin
        LaborderCDS.Append;
        LaborderCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
          orderNumber;
        LaborderCDS.FieldByName('lab_items_code').AsInteger :=
          LabItemsCDS.FieldByName('lab_items_code').AsInteger;
        LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_name').AsString;
        LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
          LabItemsCDS.FieldByName('lab_items_normal_value').AsString;
        LaborderCDS.FieldByName('confirm').AsString := 'N';

        LaborderCDS.FieldByName('order_type').AsString := 'A';
        LaborderCDS.FieldByName('specimen_code').AsInteger :=
          LabItemsCDS.FieldByName('specimen_code').AsInteger;
        LaborderCDS.Post;

      end;

      if LaborderCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(LaborderCDS, 'select * from ckup_pre_lab_order ' +
          ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) +
          ''' and lab_items_code = ''' + LabItemsCDS.FieldByName
          ('lab_items_code').AsString + ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;
    end;

    if LabGroup then
    begin
      labSubGroupList := '';
      labSubGroupList :=
        StringReplace
        (GetSQLSubQueryData('select distinct lab_items_sub_group_code ' +
        ' from  ckup_pre_lab_order  where ckup_pre_lab_order_number =''' +
        IntToStr(orderNumber) + ''''), #39, '', [rfReplaceAll]);
      labSubGroupList := StringReplace(labSubGroupList, ',', ' ',
        [rfReplaceAll]);
      labSubGroupList := StringReplace(trim(labSubGroupList), ' ', ',',
        [rfReplaceAll]);

      LabHeadCDS.FieldByName('sub_group_list').AsString := labSubGroupList;
    end;

    if LabHeadCDS.State in [dsedit, dsinsert] then
      LabHeadCDS.Post;

    if LabHeadCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from ckup_pre_lab_head ' +
        ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) + ''' ',
        '', '', orderNumber);
      LabHeadCDS.MergeChangeLog;
    end;

  finally
    LabSubGroupCDS.Free;
    LabItemsCDS.Free;
    if Assigned(LabHeadCDS) then
      LabHeadCDS.Free;
    if Assigned(LaborderCDS) then
      LaborderCDS.Free;
    if Assigned(LabSubGroupListCDS) then
      LabSubGroupListCDS.Free;
  end;

end;

function XrayRequest(vn, HN, XrayIcode: string; xGuidProg: string = '';
  xrayItemsID: integer = 0): string;
var
  XrayHeadCDS, XrayReportCDS, XrayPac, XrayItemsCDS: TClientDataSet;
  XrayItemsCode, xn, pacsID: integer;
  doctorCode, SICODE: string;
  orderDatetime: Tdatetime;
  xrayOrderNo: integer;
  caltime: TTime;
  xPrice: double;
  xGuid: string;
begin

  caltime := Time;
  XrayIcode := trim(XrayIcode);
  simain.LogColored(clRed, 'XrayRequest ==>1'); //
  XrayItemsCDS := TClientDataSet.Create(nil);
  if xrayItemsID > 0 then
    XrayItemsCDS.Data := hosxp_getdataset('select * from xray_items ' +
      ' where xray_items_code = ''' + IntToStr(xrayItemsID) + ''' ')
  else
    XrayItemsCDS.Data := hosxp_getdataset('select * from xray_items ' +
      ' where trim(icode) = ''' + XrayIcode + ''' ');

  if XrayItemsCDS.RecordCount = 0 then
    Exit;

  simain.LogColored(clRed, 'XrayRequest ==>2'); //

  XrayItemsCode := XrayItemsCDS.FieldByName('xray_items_code').AsInteger;
  try
    if XrayItemsCDS.RecordCount > 0 then
    begin
      doctorCode := fdoctor_code;
      if LowerCase(sys_db) = 'mysql' then
      begin

        try
          orderDatetime := GetSQLData('select timestamp(vstdate,vsttime)as tt '
            + '  from ovst where vn = ''' + vn + '''');
        except
          orderDatetime := GetServerDateTime;
        end;
      end
      else if LowerCase(sys_db) = 'oracle' then
      begin
        try
          orderDatetime := GetServerDateTime;
          // GetSQLData
          // ('select to_date((to_char(vstdate,''YYYY-MON-DD'')||'' ''||' +
          // 'to_char(VSTTIME,''HH24:MI:SS'')),''YYYY-MON-DD HH24:MI:SS'') as tt '
          // + '  from ovst where vn = ''' + vn + '''');
        except
          orderDatetime := GetServerDateTime;
        end;
      end
      else
        orderDatetime := GetSQLData('select vstdate ' +
          '  from ovst where vn = ''' + vn + '''') +
          GetSQLData('select vsttime ' + '  from ovst where vn = ''' +
          vn + '''');

      XrayHeadCDS := TClientDataSet.Create(nil);
      XrayHeadCDS.Data := hosxp_getdataset('select * from xray_head ' +
        ' where vn =''' + vn + ''' ');
      xn := 0;
      if (XrayHeadCDS.RecordCount > 0) then
      begin
        XrayHeadCDS.Edit;

        XrayHeadCDS.FieldByName('xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString + ',' +
          XrayItemsCDS.FieldByName('xray_items_name').AsString;

        XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString;

        XrayHeadCDS.FieldByName('department_code').AsString := FDepartmentCode;

        try
          XrayHeadCDS.FieldByName('total_request').AsInteger :=
            GetSQLData('select count(*)+1 from xray_report ' + ' where vn = "' +
            vn + '" ');
        except

        end;

        try
          XrayHeadCDS.FieldByName('department_list').AsString :=
            XrayHeadCDS.FieldByName('department_list').AsString + ',' +
            GetSQLData('select department from kskdepartment where depcode = '''
            + FDepartmentCode + ''' ');
        except

        end;

        try
          XrayHeadCDS.FieldByName('department_name').AsString :=
            GetSQLData('select s.name from spclty s, kskdepartment k ' +
            ' where trim(s.spclty) = trim(k.spclty) ' +
            ' and trim(k.depcode) =''' + FDepartmentCode + ''' ');
        except

        end;

        try
          XrayHeadCDS.FieldByName('service_type_name_list').AsString :=
            GetSQLData
            ('select xray_items_service_type_name from xray_items_service_type '
            + ' where xray_items_service_type_id = 1');
        except

        end;
      end
      else
      begin
        // ShowMessage(XrayIcode+' : '+formatdatetime('yyyy-mm-dd',orderDatetime));
        XrayHeadCDS.Append;
        XrayHeadCDS.FieldByName('vn').AsString := vn;
        XrayHeadCDS.FieldByName('hn').AsString := HN;
        XrayHeadCDS.FieldByName('xray_list').AsString :=
          XrayItemsCDS.FieldByName('xray_items_name').AsString;

        XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString;
        // if vartostr(getsqldata('select doctor_list from xray_head where vn = '''+VN+''' '+
        // ' ')) <> '' then
        // XrayHeadCDS.FieldByName('doctor_list').AsString := ReplaceStr(
        // GetSQLSubQueryData('select doctor_list from xray_head where vn = '''+VN+''' '+
        // ' ')+','+doctorCode,'"','' )
        // else
        // XrayHeadCDS.FieldByName('doctor_list').AsString := doctorCode;
        // XrayHeadCDS.FieldByName('doctor_code').AsString := doctorCode;

        XrayHeadCDS.FieldByName('confirm_all').AsString := 'N';
        XrayHeadCDS.FieldByName('order_date_time').AsDateTime := trunc(orderDatetime);
        XrayHeadCDS.FieldByName('department').AsString := 'OPD';
        XrayHeadCDS.FieldByName('order_date').AsDateTime :=
         trunc(XrayHeadCDS.FieldByName('order_date_time').AsDateTime);
        XrayHeadCDS.FieldByName('order_time').AsDateTime := Frac(orderDatetime);

        if LowerCase(sys_db) = 'mysql' then
        begin
          try
            XrayHeadCDS.FieldByName('age_y').AsInteger :=
              GetSQLData('select year(now())-year(birthday)as age from ' +
              'patient where hn = ''' + HN + '''');
          except
          end;
        end
        else if LowerCase(sys_db) = 'oracle' then
        begin
          try
            XrayHeadCDS.FieldByName('age_y').AsInteger :=
              GetSQLData
              ('select to_char(sysdate,''YYYY'')-to_char(birthday,''YYYY'') as age from '
              + 'patient where hn = ''' + HN + '''');
          except
          end;
        end
        else
        begin
          try
            XrayHeadCDS.FieldByName('age_y').AsInteger :=
              StrToInt(FormatDateTime('yyyy', orderDatetime)) -
              StrToInt(FormatDateTime('yyyy',
              GetSQLData('select birthday as age from ' +
              'patient where hn = ''' + HN + '''')));
          except
          end;
        end;

        XrayHeadCDS.FieldByName('confirm_read_film').AsString := 'N';

        repeat
          xrayOrderNo := GetSerialNumber('xray_order_number');
        until GetSQLData('select count(*) from xray_head ' +
          ' where xray_order_number =' + IntToStr(xrayOrderNo) + ' ') = 0;

        XrayHeadCDS.FieldByName('xray_order_number').AsInteger := xrayOrderNo;

        XrayHeadCDS.FieldByName('department_list').AsString :=
          vartostr(GetSQLData
          ('select department from kskdepartment where depcode = ''' +
          fcomputerdepcode + ''' '));

        try

          XrayHeadCDS.FieldByName('department_name').AsString :=
            GetSQLData('select s.name from spclty s, kskdepartment k ' +
            ' where trim(s.spclty) = trim(k.spclty) ' +
            ' and trim(k.depcode) =''' + fcomputerdepcode + ''' ');
        except
        end;

        try

          XrayHeadCDS.FieldByName('service_type_name_list').AsString :=
            GetSQLData
            ('select xray_items_service_type_name from xray_items_service_type '
            + ' where xray_items_service_type_id = 1');
        except
        end;

        XrayHeadCDS.FieldByName('department_code').AsString := fcomputerdepcode;
        XrayHeadCDS.FieldByName('pttype').AsString :=
          vartostr(GetSQLData('select pttype from ovst ' + ' where vn = ''' + vn
          + ''' '));
        XrayHeadCDS.FieldByName('xray_priority_id').AsInteger := 1;
        try
          simain.LogWarning
            ('..........................IN XrayRequest (total_price).........................................');
          XrayHeadCDS.FieldByName('total_price').AsFloat :=
            GetSQLData('select p.ckup_prog_price ' + ' from ckup_ovst o ' +
            ' inner join ckup_prog p on o.ckup_prog_id = p.ckup_prog_id ' +
            ' where o.vn = ''' + vn + ''' order by o.last_update');
        except
          XrayHeadCDS.FieldByName('total_price').AsFloat := 0
        end;

        XrayHeadCDS.FieldByName('xray_head_flag').AsInteger := 2;
        XrayHeadCDS.FieldByName('xray_film_flag').AsInteger := 2;
        XrayHeadCDS.FieldByName('xray_confirm_flag').AsInteger := 2;
        XrayHeadCDS.FieldByName('confirm_radiology_all').AsString := 'N';
        try
          XrayHeadCDS.FieldByName('total_request').AsInteger :=
            GetSQLData('select count(*)+1 from xray_report ' + ' where vn = "' +
            vn + '" ');
        except

        end;
        try
          XrayHeadCDS.FieldByName('pt_xn').AsInteger :=
            GetSQLData('select xn from xrayxn where hn = ''' + HN + ''' ');
        except
          XrayHeadCDS.FieldByName('pt_xn').AsInteger := 0;
        end;

      end;

      if XrayHeadCDS.State in [dsinsert, dsedit] then
        XrayHeadCDS.Post;

      simain.LogWarning('xray request ' + fcomputerdepcode);

      if XrayHeadCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(XrayHeadCDS, 'select * from xray_head ' +
          ' where vn =''' + vn + ''' ', '', '', vn);
        XrayHeadCDS.MergeChangeLog;

      end;

      repeat
        xn := GetSerialNumber('xn');
      until GetSQLData('select count(*) from xray_report  where xn = ''' +
        IntToStr(xn) + ''' ') = 0;

      XrayReportCDS := TClientDataSet.Create(nil);
      XrayReportCDS.Data := hosxp_getdataset('select * from xray_report ' +
        ' where xn = ''' + IntToStr(xn) + '''');

      if XrayReportCDS.RecordCount = 0 then
      begin
        XrayReportCDS.Append;
        XrayReportCDS.FieldByName('xn').AsInteger := xn;
        XrayReportCDS.FieldByName('hn').AsString := HN;
        XrayReportCDS.FieldByName('vn').AsString := vn;
        XrayReportCDS.FieldByName('request_doctor').AsString := doctorCode;
        XrayReportCDS.FieldByName('request_date').AsDateTime :=
          Trunc(orderDatetime);
        XrayReportCDS.FieldByName('request_time').AsDateTime := orderDatetime;
        XrayReportCDS.FieldByName('confirm').AsString := 'N';
        XrayReportCDS.FieldByName('xray_items_code').AsInteger := XrayItemsCode;
        XrayReportCDS.FieldByName('request_staff').AsString := FUserLogin;
        XrayReportCDS.FieldByName('confirm_read_film').AsString := 'N';
        XrayReportCDS.FieldByName('xray_priority_id').AsInteger := 1;
        if FDMUxrayroom <> '' then
          XrayReportCDS.FieldByName('xray_room_id').AsString := FDMUxrayroom;
        // ; room_id
        XrayReportCDS.FieldByName('request_depcode').AsString :=
          fcomputerdepcode;
        XrayReportCDS.FieldByName('xray_items_service_type_id').AsInteger := 1;
        XrayReportCDS.FieldByName('request_note').AsString := 'CheckUp';
        XrayReportCDS.FieldByName('clinical_information').AsString := 'CheckUp';

        if xGuidProg = '' then
          xGuid := GetNewGuid
        else
          xGuid := xGuidProg;

        if vartostr(GetSQLData('select ckup_receive_charge from ckup_prog ' +
          ' where ckup_prog_id = ' +
          vartostr(GetSQLData('select ckup_prog_id from ckup_ovst ' +
          ' where vn = ''' + vn + ''' ')))) <> 'Y' then
        begin
          simain.LogColored(clRed, 'คิดเงินเมื่อสั่ง'); //
          XrayReportCDS.FieldByName('opitemrece_guid').AsString := xGuid;

          // if vartostr(getsqldata('select ckup_split_detail from ckup_prog '+
          // ' where ckup_prog_id = '+vartostr(getsqldata('select ckup_prog_id from ckup_ovst '+
          // ' where vn = '''+vn+''' ')))) <> 'Y' then
          // begin
          //
          //
          // SICODE :=   vartostr(getsqldata('select ckup_prog_icode from ckup_prog '+
          // ' where ckup_prog_id = '+vartostr(getsqldata('select ckup_prog_id from ckup_ovst '+
          // ' where vn = '''+vn+''' ')))) ;
          //
          // XrayReportCDS.FieldByName('opitemrece_guid').AsString :=  vartostr(getsqldata('select hos_guid from opitemrece '+
          // ' where icode  = '''+SICODE+''' and vn = '''+vn+''' '));
          //
          // SiMain.LogColored(clRed,'opitemrece_'+vartostr(XrayReportCDS.FieldByName('opitemrece_guid').AsString)); //
          // end;

        end;

        XrayReportCDS.Post;
        simain.LogColored(clRed, 'funtion Retrun ==> ' + xGuid); //

        if not XrayReportCDS.FieldByName('opitemrece_guid').isnull then
        begin
          result := xGuid;
        end
        else
        begin
          result := IntToStr(xn);
        end;

        // result := inttostr(xn);
        if XrayReportCDS.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(XrayReportCDS,
            'select * from xray_report where xn = ''' + IntToStr(xn) + '''',
            '', '', vn);
          XrayReportCDS.MergeChangeLog;
        end;

        repeat
          pacsID := GetSerialNumber('xray_pacs_transaction_id');
        until GetSQLData('select count(*) from xray_pacs_transaction ' +
          ' where xray_pacs_transaction_id = ''' + IntToStr(pacsID) + '''') = 0;

        XrayPac := TClientDataSet.Create(nil);
        XrayPac.Data := hosxp_getdataset('select * from xray_pacs_transaction '
          + ' where xray_pacs_transaction_id = ''' + IntToStr(pacsID) + '''');

        if XrayPac.RecordCount = 0 then
        begin
          XrayPac.Append;
          XrayPac.FieldByName('xray_pacs_transaction_id').AsInteger := pacsID;
          XrayPac.FieldByName('transaction_datetime').AsDateTime :=
            orderDatetime;

          XrayPac.FieldByName('xn').AsInteger := 99999;
          XrayPac.FieldByName('transaction_type_id').AsInteger := 1;
          XrayPac.FieldByName('gateway_process').AsString := 'N';
          XrayPac.FieldByName('pacs_lock').AsString := 'N';
          XrayPac.FieldByName('xn_encrypt').AsString :=
            EnCryptPACsTransactionXN(xn);
          XrayPac.Post;
        end;

        if XrayPac.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(XrayPac, 'select * from xray_pacs_transaction '
            + ' where xray_pacs_transaction_id = ''' + IntToStr(pacsID) + '''',
            '', '', xn);
          XrayPac.MergeChangeLog;
        end;

      end;

    end;

  Except
    on E: Exception do
    begin
      MessageDlg('Xray :' + E.Message, mtError, [mbOK], 0);
    end;
  end;
  try
  finally
    if Assigned(XrayHeadCDS) then
      XrayHeadCDS.Free;
    if Assigned(XrayReportCDS) then
      XrayReportCDS.Free;
    if Assigned(XrayPac) then
      XrayPac.Free;
    if Assigned(XrayItemsCDS) then
      XrayItemsCDS.Free;
  end;
  caltime := Time - caltime;
  simain.LogWarning('Xray order time >>> ' + FormatDateTime('hh:nn:ss zzz',
    caltime));
end;

procedure ProgramLabXrayOrder(vn, HN, ProgramICode: string; const lab: boolean;
  const xray: boolean; const SaleLab: boolean; const SaleXray: boolean);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm, splitDetail: boolean;
  tc: TClientDataSet;
  gguid, pttypeCode: string;
  price: Currency;

  VisitPttypeCDS: TClientDataSet;
  FDoctorTypeID: integer;
  FVisitType, servIDList: string;
  fTime, fTime2: TTime;
  progid: integer;
  ckup_prog_use_paidst, paidst: string;
  procedure setPaidst(hosGuid, paidst: string);
  var
    tc: TClientDataSet;
  begin
    simain.LogDebug('setPaidst:' + hosGuid);

    tc := TClientDataSet.Create(nil);
    tc.Data := hosxp_getdataset('select * from opitemrece where hos_guid = ''' +
      hosGuid + ''' ');
    if tc.RecordCount > 0 then
    begin
      tc.Edit;
      tc.FieldByName('paidst').AsString := paidst;
      tc.Post;

      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc, 'select * from opitemrece where hos_guid = '''
          + hosGuid + ''' ', '', '', '');
        tc.MergeChangeLog;
      end;
    end;

    tc.Free;
  end;

begin
  try

    if ProgramICode = '' then
      Exit;

    fTime := Time;

    ProgramICode := trim(ProgramICode);
    DetailProgCDS := TClientDataSet.Create(nil);

    progid := GetSQLData('select ckup_prog_id from ckup_prog ' +
      ' where ckup_prog_icode = ''' + ProgramICode + ''' ');

    ckup_prog_use_paidst := GetSQLStringData
      ('select ckup_prog_use_paidst from ckup_prog where ckup_prog_id='
      + inttostr(progid));
    simain.LogDebug('ckup_prog_use_paidst:' + ckup_prog_use_paidst);

    paidst := GetSQLStringData('select paidst from ckup_prog ' +
      ' where ckup_prog_id = ' +  inttostr(progid));

    simain.LogDebug('ckup_prog>> paidst:' + paidst);

    servIDList := GetSQLSubQueryData
      ('select ckup_service_id from ckup_prog_service ' +
      ' where ckup_prog_id =''' + IntToStr(progid) + ''' ');

    DetailProgCDS := TClientDataSet.Create(nil);
    DetailProgCDS.Data := hosxp_getdataset('select d.*,p.ckup_prog_icode ' +
      ' from ckup_prog p ' +
      ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
      ' where trim(p.ckup_prog_icode) = ''' + ProgramICode + ''' ' +
      ' and d.ckup_service_id in (' + servIDList + ') ' +
      ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

    splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' +
      VarToStrDef(DetailProgCDS.FieldByName('ckup_prog_id').AsString, '0') +
      ''' ') = 'Y';

    splitDetail := GetSQLData('select ckup_split_detail from ckup_prog ' +
      ' where ckup_prog_icode = ''' + ProgramICode + ''' ') = 'Y';

    tc := TClientDataSet.Create(nil);

    if DetailProgCDS.RecordCount > 0 then
    begin
      simain.LogWarning('add opitemrece vn : ' + vn);
      if lab then
      begin
        if not splitLabForm then
          NewLabOrder(vn, HN, 'CHECKUP', ProgramICode);
      end;

      DetailProgCDS.First;
      while not DetailProgCDS.Eof do
      begin
        if splitLabForm then
        begin
          labForm := 'CHECKUP-' +
            vartostr(GetSQLData('select kd.department from ' +
            ' ckup_room_service rs ' +
            ' left outer join ckup_prog_service ps on rs.ckup_service_id = ps.ckup_service_id '
            + ' left outer join kskdepartment kd on trim(rs.depcode) = trim(kd.depcode) '
            + ' where ps.ckup_service_id = ''' +
            IntToStr(DetailProgCDS.FieldByName('ckup_service_id').AsInteger) +
            ''' ' + ' and ps.ckup_prog_id = ''' +
            IntToStr(DetailProgCDS.FieldByName('ckup_prog_id').AsInteger) +
            ''' ')); { แยกตามห้อง }

          { labForm := 'CHECKUP-'+VarToStr(getsqldata('select ckup_service_name  from ' +
            ' checkup_service where ckup_service_id = '''+
            DetailProgCDS.FieldByName('ckup_service_id').AsString+''' '));
            แยกตามบริการ }
          // Application.ProcessMessages;

        end
        else
          labForm := 'CHECKUP';

        if splitLabForm then
        begin
          if lab then
          begin
            LabOrder(vn, HN, DetailProgCDS.FieldByName('nondrug_icode')
              .AsString, labForm);
          end;
        end;

        if xray then
          XrayRequest(vn, HN, DetailProgCDS.FieldByName('nondrug_icode')
            .AsString);

        fTime2 := Time;
        if splitDetail then
        begin

          gguid := GetNewGuid;
          if not SaleLab and
            (DetailProgCDS.FieldByName('ckup_prog_detail_type_id').AsInteger
            in [2, 3]) then
          begin
            price := getPriceByDoctorType(vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString);
            CheckServiceOPDGuid(gguid, vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString, 1,
              price, '');

            if ckup_prog_use_paidst = 'Y' then
              setPaidst(gguid, paidst)
          end;

          if not SaleXray and
            (DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
            .AsInteger = 4) then
          begin
            price := getPriceByDoctorType(vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString);
            CheckServiceOPDGuid(gguid, vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString, 1,
              price, '');

            if ckup_prog_use_paidst = 'Y' then
              setPaidst(gguid, paidst)
          end;

          if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
            .AsInteger = 1 then
          begin
            price := getPriceByDoctorType(vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString);
            CheckServiceOPDGuid(gguid, vn,
              DetailProgCDS.FieldByName('nondrug_icode').AsString, 1,
              price, '');

            if ckup_prog_use_paidst = 'Y' then
              setPaidst(gguid, paidst)
          end;

          tc.Data := hosxp_getdataset('select * from opitemrece ' +
            ' where hos_guid = ''' + gguid + ''' ' + ' and vn = ''' +
            vn + ''' ');

          pttypeCode := vartostr(GetSQLData('select pttype from visit_pttype ' +
            ' where vn = ''' + vn + ''' '));
          if tc.RecordCount > 0 then
          begin
            tc.Edit;
            tc.FieldByName('paidst').AsString :=
              vartostr(GetSQLData('select paidst from pttype where pttype = '''
              + pttypeCode + ''' '));
            tc.Post;
          end;
          if tc.ChangeCount > 0 then
          begin
            HOSxP_UpdateDelta_log(tc, 'select * from opitemrece ' +
              ' where hos_guid = ''' + gguid + ''' ', '', '', vn);
            tc.MergeChangeLog;
          end;

          if (not SaleLab) and (not SaleXray) then
          begin
            case DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger of
              2, 3:
                begin
                  tc.Data := hosxp_getdataset('select * from lab_order_service '
                    + ' where icode = ''' + DetailProgCDS.FieldByName
                    ('nondrug_icode').AsString + ''' ' + ' and vn = ''' +
                    vn + ''' ');
                  if tc.RecordCount > 0 then
                  begin
                    tc.Edit;
                    tc.FieldByName('opi_guid').AsString := gguid;
                    tc.Post;
                  end;
                  if tc.ChangeCount > 0 then
                  begin
                    HOSxP_UpdateDelta_log(tc, 'select * from lab_order_service '
                      + ' where icode = ''' + DetailProgCDS.FieldByName
                      ('nondrug_icode').AsString + ''' ' + ' and vn = ''' + vn +
                      ''' ', '', '', '');
                    tc.MergeChangeLog;
                  end;
                end;
              4:
                begin

                end;
            end;
          end;

        end;

        DetailProgCDS.Next;
      end;

      if not splitDetail then
      begin
        gguid := GetNewGuid;
        price := 0;
        if SaleLab then
        begin

          price := GetSQLData
            ('select case when sum(l.price) is null then 0 else sum(l.price) end nd_price '
            + ' from ckup_prog p ' +
            ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '
            + ' inner join nondrugitems l on trim(d.nondrug_icode) = trim(l.icode)  '
            + ' where p.ckup_prog_id = ''' + DetailProgCDS.FieldByName
            ('ckup_prog_id').AsString + ''' ' +
            ' and ckup_prog_detail_type_id in (2,3) ');

        end;

        if SaleXray then
        begin

          price := price + GetSQLData
            ('select case when sum(l.price) is null then 0 else sum(l.price) end nd_price '
            + ' from ckup_prog p ' +
            ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '
            + ' inner join nondrugitems l on trim(d.nondrug_icode) = trim(l.icode)  '
            + ' where p.ckup_prog_id = ''' + DetailProgCDS.FieldByName
            ('ckup_prog_id').AsString + ''' ' +
            ' and ckup_prog_detail_type_id = 4 ');

        end;

        price := getPriceByDoctorType(vn,
          DetailProgCDS.FieldByName('ckup_prog_icode').AsString) - price;

        if price < 0 then
          price := 0;

        CheckServiceOPDGuid(gguid, vn,
          DetailProgCDS.FieldByName('ckup_prog_icode').AsString, 1, price, '');

        if ckup_prog_use_paidst = 'Y' then
          setPaidst(gguid, paidst);

        tc.Data := hosxp_getdataset('select * from opitemrece ' +
          ' where hos_guid = ''' + gguid + ''' ' + ' and vn = ''' + vn + ''' ');

        pttypeCode := vartostr(GetSQLData('select pttype from visit_pttype ' +
          ' where vn = ''' + vn + ''' '));
        if tc.RecordCount > 0 then
        begin
          tc.Edit;
          tc.FieldByName('paidst').AsString :=
            vartostr(GetSQLData('select paidst from pttype where pttype = ''' +
            pttypeCode + ''' '));
          tc.Post;
        end;
        if tc.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(tc, 'select * from opitemrece ' +
            ' where hos_guid = ''' + gguid + ''' ', '', '', vn);
          tc.MergeChangeLog;
        end;

      end;

      tc.Data := hosxp_getdataset('select * from ckup_ovst ' + ' where vn = '''
        + vn + ''' ' + ' and ckup_prog_id = ''' + DetailProgCDS.FieldByName
        ('ckup_prog_id').AsString + ''' ');
      if tc.RecordCount > 0 then
      begin
        tc.Edit;
        tc.FieldByName('lab_order_number').AsVariant :=
          GetSQLData('select lab_order_number from lab_head ' + ' where vn = '''
          + vn + ''' and form_name like ''CHECKUP%'' ' +
          ' order by order_date,order_time ');
        tc.FieldByName('xray_order_number').AsVariant :=
          GetSQLData('select xray_order_number from xray_head ' +
          ' where vn = ''' + vn + ''' order by order_date_time ');
        tc.Post;
      end;

      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc, 'select * from ckup_ovst ' + ' where vn = '''
          + vn + ''' ', '', '', '');
        tc.MergeChangeLog;
      end;

      fTime2 := Time - fTime2;
      simain.LogWarning('Set opitemrece >>> ' +
        FormatDateTime('hh:nn:ss zzz', fTime2));
      simain.LogWarning('Done opitemrece opi_guid :' + gguid);
      tc.Free;
    end
    else
    begin
      if lab then
        LabOrder(vn, HN, ProgramICode, 'CHECKUP');
      if xray then
        XrayRequest(vn, HN, ProgramICode);
    end;

  finally

    DetailProgCDS.Free;
  end;
  fTime := Time - fTime;
  simain.LogWarning('Finish order lab xray >>> ' +
    FormatDateTime('hh:nn:ss zzz', fTime));
end;

procedure ProgramPreLabOrder(preOrderNumber: integer; HN, ProgramICode: string;
  const lab: boolean);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm: boolean;

begin
  try
    if ProgramICode = '' then
      Exit;

    ProgramICode := trim(ProgramICode);
    DetailProgCDS := TClientDataSet.Create(nil);

    DetailProgCDS.Data := hosxp_getdataset('select d.* from ckup_prog p ' +
      ' left outer join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '
      + ' where trim(p.ckup_prog_icode) = ''' + ProgramICode + ''' ' +
      ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

    splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + DetailProgCDS.FieldByName('ckup_prog_id')
      .AsString + ''' ') = 'Y';

    if DetailProgCDS.RecordCount > 0 then
    begin

      DetailProgCDS.First;
      while not DetailProgCDS.Eof do
      begin
        if splitLabForm then
        begin
          labForm := 'CHECKUP-' +
            vartostr(GetSQLData('select kd.department from ' +
            ' ckup_room_service rs ' +
            ' left outer join ckup_prog_service ps on rs.ckup_service_id = ps.ckup_service_id '
            + ' left outer join kskdepartment kd on trim(rs.depcode) = trim(kd.depcode) '
            + ' where ps.ckup_service_id = ''' +
            IntToStr(DetailProgCDS.FieldByName('ckup_service_id').AsInteger) +
            ''' ' + ' and ps.ckup_prog_id = ''' +
            IntToStr(DetailProgCDS.FieldByName('ckup_prog_id').AsInteger) +
            ''' ')); { แยกตามห้อง }

          { labForm := 'CHECKUP-'+VarToStr(getsqldata('select ckup_service_name  from ' +
            ' checkup_service where ckup_service_id = '''+
            DetailProgCDS.FieldByName('ckup_service_id').AsString+''' '));
            แยกตามบริการ }
        end
        else
          labForm := 'CHECKUP';

        if lab then
          PreLabOrder(preOrderNumber, HN,
            DetailProgCDS.FieldByName('nondrug_icode').AsString, labForm);

        DetailProgCDS.Next;
      end;
    end
    else
    begin
      if lab then
        PreLabOrder(preOrderNumber, HN,
          DetailProgCDS.FieldByName('nondrug_icode').AsString, labForm);

    end;

  finally
    DetailProgCDS.Free;
  end;

end;

function FindForm(FormClass: TFormClass): TForm;
var
  i: integer;
begin
  result := nil;
  for i := 0 to Screen.FormCount - 1 do
  begin
    if Screen.Forms[i] is FormClass then
    begin
      result := Screen.Forms[i];
      Break;
    end;
  end;
end;

function ComputerName: string;
var
  ComputerName: Array [0 .. 256] of Char;
  Size: DWORD;
begin
  Size := 256;
  GetComputerName(ComputerName, Size);
  result := ComputerName;

end;

procedure vnUnLock(vn: string);
var
  tc: TClientDataSet;
begin
  // if vn = '' then
  // Exit;
  // try
  // tc := TClientDataSet.create(nil);
  // tc.Data := Hosxp_getdataset('select * from vn_lock where vn = ''' +
  // vn + '''');
  // if tc.RecordCount > 0 then
  // begin
  // tc.cancel;
  // tc.delete;
  // if tc.ChangeCount > 0 then
  // hosxp_updatedelta(tc.Delta, 'select * from vn_lock where vn = ''' +
  // vn + '''');
  // end;
  // finally
  // tc.Free;
  // end;
end;

function vnLock(vn: string): boolean;
var
  tc: TClientDataSet;
begin
  result := false;
  // if vn = '' then
  // begin
  // result := false;
  // Exit;
  // end;
  // try
  // result := false;
  // tc := TClientDataSet.create(nil);
  // tc.Data := Hosxp_getdataset('select * from vn_lock where vn = ''' +
  // vn + '''');
  // if tc.RecordCount = 0 then
  // begin
  // tc.Append;
  // tc.FieldByName('vn').AsString := vn;
  // tc.FieldByName('lock_date_time').AsDateTime := DB_datetime;
  // tc.FieldByName('lock_computer').AsString := FcomputerName;
  // tc.Post;
  // if tc.ChangeCount > 0 then
  // hosxp_updatedelta(tc.Delta, 'select * from vn_lock where vn = ''' + vn
  // + ''' ');
  // application.processmessages;
  //
  // result := true;
  //
  // end
  // else
  // begin
  // result := false;
  //
  // end;
  //
  // finally
  // tc.Free;
  // end;

end;

function getNewVn(DateVn: Tdatetime; fHN: string): string;
var
  vn: string;
  isec: integer;
  d: Tdatetime;
begin

  result := '';

  if GetHOSVariable('checkup_use_old_visit') = 'Y' then
    vn := vartostr(GetSQLData('select vn from ovst  ' + ' where ' +
      DateFieldSQL('vstdate') + ' = ''' + FormatDateTime('yyyy-mm-dd', DateVn) +
      ''' ' + ' and hn = ''' + fHN + ''' '));

  if vn = '' then
  begin
    repeat
      isec := 0;
      d := DateVn;
      repeat
        d := IncSecond(d, isec);
        vn := FormatThaiDate('eemmddhhnnss', d);
        inc(isec);
      until ((GetSQLData('select count(*) as cc from vn_lock where vn = "' + vn
        + '"') = 0) and
        (GetSQLData('select count(*) as cc from ovst where vn = "' + vn + '"')
        = 0)) and RequestLockVN(FormatThaiDate('eemmdd', d) +
        FormatDateTime('hhnnss', d));

    until GetSQLData('select count(*) from ovst_seq where vn = "' + vn
      + '"') = 0;
  end;

  result := vn;

end;

function DB_datetime: Tdatetime;
begin
  result := GetServerDateTime;
end;

function add_0(xx: string; add_0: integer): string;
begin
  while length(xx) < add_0 do
  begin
    xx := '0' + xx;
  end;
  result := xx;
end;

function GetNewGuid: string;
var
  g: TGUID;
begin
  CreateGUID(g);
  result := GUIDToString(g);
end;

procedure TBMSCheckupDM.ApplicationEvents1Exception(Sender: TObject;
  E: Exception);
begin
  simain.LogFatal('TBMSCheckupDM.ApplicationEvents1Exception');
end;

procedure TBMSCheckupDM.CheckConnection;
begin

  { controlstore1 := TIniFile.create(ExtractFilePath(ParamStr(0))+app_ini_file);

    HOSxPDBConnection.connected := false;
    HOSxPDBConnection.Server := controlstore1.ReadString('SECURITY',
    'DB_SERVER',
    '127.0.0.1');
    HOSxPDBConnection.Database := controlstore1.ReadString('SECURITY', 'DB_NAME',
    'localhost');
    HOSxPDBConnection.Username := controlstore1.ReadString('SECURITY', 'USERNAME',
    'sa');
    HOSxPDBConnection.Password := (controlstore1.ReadString('SECURITY',
    'PASSWORD', ''));

    HOSxPDBConnection.Port := (controlstore1.ReadInteger('SECURITY', 'PORT', 3306));

    HOSxPDBConnection.connected := true;
    MyConnection1 := HOSxPDBConnection;
    { HOSxPDBConnection.Protocol := controlstore1.ReadString('SECURITY', 'PROTOCOL',
    'mysql-4.1');
    HOSxPDBConnection.Properties.Add('mysql_codepage=tis620');
    HOSxPDBConnection.Properties.Add('oidasblob=true');


    controlstore1.free; }

end;

procedure CheckSerialNumberFunction;
var
  i: integer;
begin

end;

class procedure TBMSCheckupDM.CheckServiceOPDFormThread(xGuid, xVN,
  xIcode: string; xQty: integer; xPrice: Currency; xItemType: string);
var
  tc: TClientDataSet;
  pttypeCode: string;
  fprice: Currency;
begin

  tc := TClientDataSet.Create(nil);

  // ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoShowForm',[]);

  if not(xItemType = 'sale') then
    fprice := getPriceByDoctorType(xVN, xIcode)
  else
    fprice := getPriceByDoctorType(xVN, xIcode) - xPrice;

  repeat
    CheckServiceOPDGuid(xGuid, xVN, xIcode, xQty, fprice, xItemType);
  until GetSQLData('select count(hos_guid) from opitemrece where hos_guid = '''
    + xGuid + ''' ') > 0;

  simain.LogFatal('CHECKUP Thread Add OPI_GUID : ' + xGuid);

  tc.Data := hosxp_getdataset('select * from opitemrece ' +
    ' where hos_guid = ''' + xGuid + ''' ');

  pttypeCode := vartostr(GetSQLData('select pttype from visit_pttype ' +
    ' where vn = ''' + xVN + ''' '));
  if tc.RecordCount > 0 then
  begin
    tc.Edit;
    tc.FieldByName('paidst').AsString :=
      vartostr(GetSQLData('select paidst from pttype where pttype = ''' +
      pttypeCode + ''' '));
    tc.Post;
  end;
  if tc.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(tc, 'select * from opitemrece ' +
      ' where hos_guid = ''' + xGuid + ''' ', '', '', xVN);

    // ExecuteRTTIFunction('HOSxPDMU.THOSxPDMUHelper',
    // 'HOSxP_UpdateDelta', [tc,'select * from opitemrece '+
    // ' where hos_guid = '''+xguid+''' ']) ;
    tc.MergeChangeLog;
  end;
  application.processmessages;

  tc.Free;
  // ExecuteRTTIFunction('ApplicationWaitingDialogFormUnit.TApplicationWaitingDialogForm','DoHideForm',[]);
end;

procedure TBMSCheckupDM.DataModuleCreate(Sender: TObject);
begin

  FileINI_Name := ExtractFilePath(application.ExeName) +
    'BMSHOSxPXE40_CHECKUP.INI';
  JvAppIniFileStorage1.Flush;
  // BMSRBMessageProcList.Add('Checkup_HL7=HOSxPCheckupHL7GatewayMainFormUnit.THOSxPCheckupHL7GatewayMainForm');
  LoadOption;
  StartCDS;

end;

class function TBMSCheckupDM.DMGetDoctorPosSTDDataset
  (xFormName: string): Variant;
begin

  result := GetDoctorPosSTDDataset(xFormName);
end;

class procedure TBMSCheckupDM.HOSxP_UpdateDelta_fromThread(xDelta: Variant;
  xSql: string);
begin
  hosxp_updatedelta(xDelta, xSql);
end;

procedure TBMSCheckupDM.LoadOption;
begin


  // if not Assigned(fFileINI) then
  // fFileINI := TIniFile.Create(JvAppIniFileStorage1.FileName);

  FDepartmentCode := fcomputerdepcode;
  fDepName := fcomputerdepname;
  FUserLogin := username;
  fckupDoctorCode := fdoctor_code;
  fhospDepID := StrToInt(fhospitaldepartmentID);
  FcomputerName := FcomputerName;
  GetDatabaseBrand;

  FServiceAllDepcode := GetHOSVariable('checkup_all_depcode') = 'Y';
  try
    FDoctorSTDID := StrToInt(GetHOSVariable('checkup_doctor_position_std_id'));
  except
    FDoctorSTDID := 0;
  end;

  FCheckLab := GetHOSVariable('checkup_check_lab_order') = 'Y';
  FCheckXRay := GetHOSVariable('checkup_check_xray_order') = 'Y';

  FCutPricePackage := GetHOSVariable('checkup_cut_price_package') = 'Y';

  SafeLoadPackage('HOSxPLabOrderPackage.bpl');
end;

class procedure TBMSCheckupDM.MobileLinkHL7Done(Sender: TObject);
begin

  AddBroadCastMessage('Checkup_HL7:Send:' + TClientDataSet(Sender)
    .FieldByName('ckup_mobile_link_id').AsString);

end;

procedure TBMSCheckupDM.SaveOption;
var
  config: Tinifile;
begin

end;

procedure TBMSCheckupDM.StartCDS;
begin

  chwCDS.Data := HOSxP_GetDataSet_cache
    ('select * from thaiaddress where codetype = ''1'' ', chwCDS);
  ampCDS.Data := HOSxP_GetDataSet_cache
    ('select * from thaiaddress where codetype = ''2'' ', ampCDS);
  tmbCDS.Data := HOSxP_GetDataSet_cache
    ('select * from thaiaddress where codetype = ''3'' ', tmbCDS);

  incomeCDS.Data := HOSxP_GetDataSet_cache('select * from income', incomeCDS);
  NondrugItemsCDS.Data := HOSxP_GetDataSet_cache
    ('select * from nondrugitems where istatus = ''Y'' ', NondrugItemsCDS);
  LabItemsCDS.Data := HOSxP_GetDataSet_cache('select * from lab_items',
    LabItemsCDS);
  PttypeCDS.Data := HOSxP_GetDataSet_cache('select * from pttype', PttypeCDS);
  Fhospitalcode := vartostr(GetSQLData('select hospitalcode from opdconfig'));
  // _Fhcode := Fhospitalcode;
  // FDM_Clinic_Code := vartostr(GetSQLData('select sys_value from sys_var where ' +
  // ' sys_name =  ''dm_clinic_code'' '));
  KSKDepCDS.Data := HOSxP_GetDataSet_cache('select * from kskdepartment ' +
    ' order by department', KSKDepCDS);

  serviceTypeCDS.Data := HOSxP_GetDataSet_cache('select * from ovstist ',
    serviceTypeCDS);
  CkServiceTypeCDS.Data := HOSxP_GetDataSet_cache // *10.1.2018
    ('select * from ckup_service_type ', CkServiceTypeCDS);
  visitStatusCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ' + 'ckup_visit_status_type', visitStatusCDS);
  ProgDetailTypeCDS.Data := HOSxP_GetDataSet_cache
    ('select * from  ckup_prog_detail_type', ProgDetailTypeCDS);
  ProgramCDS.Data := HOSxP_GetDataSet_cache('select * from ckup_prog ' +
    ' where ckup_prog_active = ''Y'' or ckup_prog_active is null', ProgramCDS);
  CheckupPositionCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ckup_comp_position', CheckupPositionCDS);
  checkupPatientTypeCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ' + 'ckup_patient_comp_type', checkupPatientTypeCDS);
  ChkProjectCDS.Data := HOSxP_GetDataSet_cache('select * from ckup_proj',
    ChkProjectCDS);
  ChkCompanyCDS.Data := HOSxP_GetDataSet_cache('select * from ckup_comp ',
    ChkCompanyCDS);
  ResonNoMensesCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ckup_reason_menses_type', ResonNoMensesCDS);
  VATypeCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ckup_eye_va_level_type', VATypeCDS);

  LeadLabTypeCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ckup_lead_lab_type', LeadLabTypeCDS);
  EarAbnormalTypeCDS.Data := HOSxP_GetDataSet_cache
    ('select * from ckup_ear_abnormal_type', EarAbnormalTypeCDS);

  PosSTDCDS.Data := HOSxP_GetDataSet_cache('select * from doctor_position_std',
    PosSTDCDS, 'doctor_position_std');
  EmpPositionCDS.Data := HOSxP_GetDataSet_cache('select * from emp_position',
    EmpPositionCDS);
  DoctorCDS.Data := HOSxP_GetDataSet_cache
    ('select code,concat(name,":",licenseno) as name from doctor where active = ''Y'' ',
    DoctorCDS);
end;

procedure OPenVisitComp;
var
  PatientCompanyCDS, ovstCDS: TClientDataSet;
  fHN, FVN, progid, pttypeCode: String;
  visitSt, serviceT: integer;
begin
  application.processmessages;

  // try
  (* if strtoint(FcompID) = 0 then
    begin
    MessageDlg('กรุณาเลือกหน่วยงาน !! ',mtError,[mbOK],MB_OK);
    Exit;
    end;

    PatientCompanyCDS := TClientDataSet.Create(nil);
    ovstCDS := TClientDataSet.Create(nil);

    PatientCompanyCDS.Data := HOSxP_GetDataSet('select * from checkup_patient_company '+
    ' where checkup_patient_company_active = ''Y'' '+
    ' and checkup_company_id = '''+FcompID+''' ');


    {    progID := vartostr(GetSQLData('select chkup_prog_id from checkup_program ' +
    ' where chkup_prog_name ='''+cxLookupComboBox4.Text+''''));}
    visitSt := GetSQLData('select checkup_visit_status_type_id from checkup_visit_status_type '+
    ' where checkup_visit_status_type_name = '''+cxLookupComboBox3.Text+''' ');
    serviceT := GetSQLData('select checkup_service_type_id from checkup_service_type '+
    ' where checkup_service_type_name ='''+cxLookupComboBox2.Text+''' ');
    pttypeCode := vartostr(
    GetSQLData('select pttype from pttype '+
    ' where name = '''+cxLookupComboBox5.Text+''' '));

    if progID = '' then
    progID := '0';


    PatientCompanyCDS.First;
    while not PatientCompanyCDS.eof do
    begin
    FHN := PatientCompanyCDS.FieldByName('patient_hn').AsString;

    ovstCDS.Data := HOSxP_GetDataSet('select * from checkup_ovst where ' +
    'vn = '''+FVN+'''');
    if ovstCDS.RecordCount = 0 then
    begin
    ovstCDS.Append;
    ovstCDS.FieldByName('checkup_ovst_id').AsInteger := GetSerialNumber(
    'checkup_ovst_id');
    ovstCDS.FieldByName('vn').AsString := FVN;
    ovstCDS.FieldByName('patient_hn').AsString := FHN;
    ovstCDS.FieldByName('vstdate').AsDateTime := cxDateEdit1.Date;
    ovstCDS.FieldByName('checkup_service_type_id').AsInteger := serviceT;
    ovstCDS.FieldByName('checkup_visit_status_type_id').AsInteger := visitSt;
    ovstCDS.FieldByName('last_update').AsDateTime := DB_datetime;
    ovstCDS.FieldByName('user_update').AsString := FUserLogin;
    ovstCDS.FieldByName('checkup_program_id').AsString := progID;
    ovstCDS.FieldByName('pttype').AsString  := pttypeCode;

    ovstCDS.Post;
    if ovstCDS.ChangeCount > 0 then
    HOSxP_UpdateDelta(ovstCDS.Delta,'select * from checkup_ovst where ' +
    'vn = '''+FVN+'''');
    {
    VisitToHOSxP(FVN,FHN, cxDateEdit1.Date);
    ProgramLabXrayOrder(FVN,FHN,vartostr(GetSQLData('select chkup_prog_icode '+
    '                    from checkup_program where chkup_prog_id ='''+
    progid+'''')));  }
    vnUnLock(FVN);
    end;




    VisitListCDS.Data := HOSxP_GetDataSet('select p.hn,concat(pname,p.fname,''  '',p.lname)as ptname '+
    ' ,p.cid, st.checkup_visit_status_type_name as vn_status, vt.vstdate '+
    ' ,ov.patient_hn, cc.checkup_company_name, ov.vn '+
    ' from checkup_ovst ov '+
    ' left outer join checkup_vn_stat vt on ov.vn = vt.vn '+
    ' left outer join patient p on ov.patient_hn = p.hn  '+
    ' left outer join checkup_patient_company pc on ov.patient_hn = pc.patient_hn '+
    ' left outer join checkup_company cc on pc.checkup_company_id = ' +
    ' cc.checkup_company_id '+
    ' left outer join checkup_visit_status_type st on ' +
    'ov.checkup_visit_status_type_id = st.checkup_visit_status_type_id '+
    ' where vt.vstdate = '''+formatdatetime('yyyy-mm-dd',cxDateEdit1.date)+'''') ;

    end;


    PatientCompanyCDS.Next;
    end;


    // finally
    ovstCDS.Free;
    PatientCompanyCDS.Free;
    // end;
    Application.ProcessMessages; *)

end;

initialization

if Assigned(BMSCheckupDM) then
  BMSCheckupDM := TBMSCheckupDM.Create(application);

end.
