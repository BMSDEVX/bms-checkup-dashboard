unit HOSxPCheckupThreadUnit;

interface

uses
  Windows, SysUtils, Forms, Classes, Variants, DB, MemDS, DBAccess, MyAccess,
  Provider, DBClient, Dialogs, BMSEncryptionUtil,
  HOSxPBaseThreadUnit, Rtti, BMSApplicationutil,
  ApplicationDMUnit, siauto, BMSApplicationLicenseKeyUtil, cxCalendar,
  Graphics, SqlTimSt;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}

type
  TThreadStatus = (tsLabXray, tsLab, tsXray, tsMedStamp, tsVisitCkup,
    tsAllInOne, tsPreLab, tsLabSplit);

  TEndOpentVisit = procedure(xEnd: boolean = false; xHN: string = '') of object;

  TEndLab = procedure(rVN, rHN, rLabFormName, rProgICode: string) of object;

  TUpdateDataByMain = procedure(delta: Variant; sql: string) of object;

  TCheckServiceOPDThread = procedure(xGuid, xVN, xIcode: string; xQty: integer;
    xPrice: Currency; xItemType: string) of object;

  TConfirmOpenVisit = class(THOSxPBaseThread)
  private
    FThreadStatus: TThreadStatus;
    FVN: string;
    FPreVisitID: integer;
    FProjID: integer;
    FHN: string;
    FProgICode: string;
    FPTType: string;
    FProgID: integer;
    FServiceID: integer;
    FXrayIcode: string;
    FLabIcode: string;
    FLabFormName: string;
    FOrderLab: boolean;
    FOrderXray: boolean;
    FPrinterName: string;
    fApplicationDM: TApplicationDM;
    FLabOrderNumber: integer;
    FsaleLab: boolean;
    FsaleXray: boolean;
    FselectItemsCode: string;
    FckupOvstID: integer;
    fOPIGuid: string;
    xXN: string;
    xSTATUSxn: string;
    xXNx: string;
    xSTATUSxnx: string;
    FselectDetailId: string;
    function db_datetime: TDatetime;
    procedure ProgramLabXrayOrder(xVN, xHN, xProgramICode: string;
      const lab: boolean = true; const xray: boolean = true;
      const SaleLab: boolean = false; const SaleXray: boolean = false);
    procedure LabOrder(xVN, xHN, xLabIcode: string; xLabFormName: string);
    procedure XrayRequest(xVN, xHN, XrayIcode, xGuid: string;
      xRayItemsID: integer = 0);
    procedure ConfirmVisitCheckup(xHN, xVN, pttypeCode, xProgIcode: String;
      xServiceID, xProjectID, xProgID, xPreVisitID: integer);
    procedure MedicalStamp(xVN, FirstVN: string; ProgramID: integer;
      SysName: string);
    procedure HOSxP_UpdateDelta_log(cds: TClientDataSet;
      sql, xTable, xKeyfield: string; xParentKey: Variant);
    procedure ProgramPreLabOrder(xpreOrderNumber: integer;
      xHN, xProgramICode: string; const lab: boolean);
    procedure PreLabOrder(xpreOrderNumber: integer; xHN, xLabIcode: string;
      xLabFormName: string);
    procedure NewPreLabOrder(xpreOrderNumber: integer;
      xHN, xLabIcode, xLabFormName: string);
    procedure LabSplitOrder(const xProgID, xCkupOvstID: integer;
      xSelectItemCodeList: String = ''; xSelectDetailIdList: String = '');

    procedure SetLabOrderNumber(const Value: integer);
    procedure SetsaleLab(const Value: boolean);
    procedure SetsaleXray(const Value: boolean);
    procedure NewLabOrder(xVN, xHN: string; xLabFormName: string;
      xProgramICode: string; const xSelectItemCodeList: String = '';
      const xSelectDetailIdList: String = ''); // *
    procedure LogMessage(xMess: string);
    procedure SetselectItemsCode(const Value: string);
    procedure SetselectDetailId(const Value: string); //

  published
    LogMessageTxt: TStringList;
    // TLABORDERNUMBER : string;
  protected
    procedure Execute; override;

    property VN: string read FVN write FVN;
    property HN: string read FHN write FHN;
    property ProgICode: string read FProgICode Write FProgICode;
    property PTType: string read FPTType write FPTType;
    property ServiceID: integer read FServiceID write FServiceID;
    property ProjID: integer read FProjID write FProjID;
    property ProgID: integer read FProgID write FProgID;
    property PreVisitID: integer read FPreVisitID write FPreVisitID;
    property LabIcode: string read FLabIcode write FLabIcode;
    property XrayIcode: string read FXrayIcode write FXrayIcode;
    property LabFormName: string read FLabFormName write FLabFormName;
    property ThreadStatus: TThreadStatus read FThreadStatus write FThreadStatus
      default tsAllInOne;
    property PrinterName: string read FPrinterName write FPrinterName;
    property OrderLab: boolean read FOrderLab write FOrderLab default true;
    property OrderXray: boolean read FOrderXray write FOrderXray default true;
    property LabOrderNumber: integer read FLabOrderNumber
      write SetLabOrderNumber;
    property SaleLab: boolean read FsaleLab write SetsaleLab;
    property SaleXray: boolean read FsaleXray write SetsaleXray;
    property selectItemsCode: string read FselectItemsCode
      write SetselectItemsCode;
    property selectDetailId: string read FselectDetailId
      write SetselectDetailId; //
    property ckupOvstID: integer read FckupOvstID write FckupOvstID;
    property OPIGuid: string read fOPIGuid write fOPIGuid;

    class procedure ClassProgramPreLabOrderThread(preOrderNumber: integer;
      xHN, xProgramICode: string; aLabFormName: string = 'CHECKUP');
  end;

procedure OrderLabXRayThread(xVN, xHN, xProgramICode: string;
  xOrderLab: boolean = true; xOrderXray: boolean = true;
  xPrinterName: string = ''; const SaleLab: boolean = false;
  const SaleXray: boolean = false; xCkupOvstID: integer = 0);
procedure OrderLabSplitThread(const xVN, xHN: string;
  xProgID, xCkupOvstID: integer; xSelectItemCodeList: string = '';
  xSelectDetailIdList: string = '');
procedure OrderLabThread(xVN, xHN, xLabFormName: string; xProgIcode: string);
procedure OrderLabSelectItemsThread(xVN, xHN, xLabFormName: string;
  xProgIcode: string; const xSelectItemsCode: string;
  const xSelectDetailId: string); // *
procedure OrderXrayThread(xVN, xHN, xXrayIcode: string);
procedure ConfirmVisitCheckupThread(xHN, xVN, pttypeCode, xProgIcode: String;
  xServiceID, xProjectID, xProgID, xPreVisitID: integer);
procedure MedicalStampThread(xVN: string; xProgramID: integer);
procedure CheckupAllInOne(xHN, xVN, pttypeCode, xProgIcode: String;
  xServiceID, xProjectID, xProgID, xPreVisitID: integer;
  xOrderLab: boolean = true; xOrderXray: boolean = true;
  xPrinterName: string = '');

procedure ProgramPreLabOrderThread(preOrderNumber: integer;
  xHN, xProgramICode: string; aLabFormName: string = 'CHECKUP');

var
  FEndOpenVisit: TEndOpentVisit;
  fCheckServiceOPDFormThread: TCheckServiceOPDThread;
  FEventUpdateData: TUpdateDataByMain;
  FEndLab: TEndLab;
  Fxrayroom: String;

implementation

uses BMSCheckupDMU, hosxpdmu;

procedure OrderLabSelectItemsThread(xVN, xHN, xLabFormName: string;
  xProgIcode: string; const xSelectItemsCode: string;
  const xSelectDetailId: string);
var
  xThread: TConfirmOpenVisit;
begin
  SiMain.LogWarning('CHECKUP : Start Lab select Items thread');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.OrderLab := true;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.ProgICode := xProgIcode;
  xThread.LabFormName := xLabFormName;

  xThread.selectItemsCode := xSelectItemsCode;
  xThread.selectDetailId := xSelectDetailId;
  xThread.ThreadStatus := tsLab;
  xThread.Resume;
end;

procedure OrderLabSplitThread(const xVN, xHN: string;
  xProgID, xCkupOvstID: integer; xSelectItemCodeList: string = '';
  xSelectDetailIdList: string = '');
var
  xThread: TConfirmOpenVisit;
begin
  SiMain.LogWarning('Checkup : Start Lab Form Split  thread ');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;

  xThread.VN := xVN;
  xThread.HN := xHN;

  xThread.selectItemsCode := xSelectItemCodeList;
  xThread.selectDetailId := xSelectDetailIdList;
  xThread.SaleLab := false;
  xThread.ProgID := xProgID;
  xThread.ckupOvstID := xCkupOvstID;
  xThread.ThreadStatus := tsLabSplit;
  xThread.OrderLab := true;
  xThread.Resume;

end;

procedure OrderLabThread(xVN, xHN: string; xLabFormName: string;
  xProgIcode: string);
var
  xThread: TConfirmOpenVisit;
begin
  SiMain.LogWarning('CHECKUP : Start Lab thread');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;
  xThread.ThreadStatus := tsLab;
  xThread.OrderLab := true;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.ProgICode := xProgIcode;
  xThread.LabFormName := xLabFormName;
  xThread.Resume;

end;

procedure OrderXrayThread(xVN, xHN, xXrayIcode: string);
var
  xThread: TConfirmOpenVisit;
begin
  SiMain.LogWarning('CHECKUP : Start Xray thread');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;
  xThread.ThreadStatus := tsXray;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.XrayIcode := xXrayIcode;
  xThread.OrderXray := true;
  xThread.Resume;

end;

procedure ProgramPreLabOrderThread(preOrderNumber: integer;
  xHN, xProgramICode: string; aLabFormName: string);
var
  xThread: TConfirmOpenVisit;
begin
  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;
  xThread.ThreadStatus := tsPreLab;
  xThread.OrderLab := true;
  xThread.LabFormName := aLabFormName;
  xThread.LabOrderNumber := preOrderNumber;
  xThread.HN := xHN;
  xThread.ProgICode := xProgramICode;
  xThread.Resume;
end;

procedure CheckupAllInOne(xHN, xVN, pttypeCode, xProgIcode: String;
  xServiceID, xProjectID, xProgID, xPreVisitID: integer; xOrderLab: boolean;
  xOrderXray: boolean; xPrinterName: string);
var
  xThread: TConfirmOpenVisit;

begin
  SiMain.LogWarning('Start Opent visit thread');
  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;
  xThread.ThreadStatus := tsAllInOne;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.PTType := pttypeCode;
  xThread.ProgICode := xProgIcode;
  xThread.ServiceID := xServiceID;
  xThread.ProjID := xProjectID;
  xThread.ProgID := xProgID;
  xThread.PreVisitID := xPreVisitID;
  xThread.OrderLab := xOrderLab;
  xThread.OrderXray := xOrderXray;
  xThread.PrinterName := xPrinterName;
  xThread.Resume;

end;

procedure MedicalStampThread(xVN: string; xProgramID: integer);
var
  xThread: TConfirmOpenVisit;

begin
  SiMain.LogWarning('Start Stamp thread');
  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.sys_db := GetDatabaseBrand;;
  xThread.FreeOnTerminate := true;
  xThread.ThreadStatus := tsMedStamp;
  xThread.VN := xVN;
  xThread.ProgID := xProgramID;
  xThread.Resume;

end;

procedure OrderLabXRayThread(xVN, xHN, xProgramICode: string;
  xOrderLab: boolean; xOrderXray: boolean; xPrinterName: string;
  const SaleLab: boolean; const SaleXray: boolean; xCkupOvstID: integer);
var
  xThread: TConfirmOpenVisit;

begin
  SiMain.LogWarning('CHECKUP : Start Lab Xray thread');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;
  xThread.ThreadStatus := tsLabXray;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.ProgICode := xProgramICode;
  xThread.ckupOvstID := xCkupOvstID;
  xThread.LabFormName := 'CHECKUP';
  xThread.OrderLab := xOrderLab;
  xThread.OrderXray := xOrderXray;
  xThread.PrinterName := xPrinterName;
  xThread.SaleLab := SaleLab;
  xThread.SaleXray := SaleXray;
  xThread.Resume;

end;

procedure ConfirmVisitCheckupThread(xHN, xVN, pttypeCode, xProgIcode: String;
  xServiceID, xProjectID, xProgID, xPreVisitID: integer);
var
  xThread: TConfirmOpenVisit;

begin
  SiMain.LogWarning('CHECKUP : Start Confirm Visit thread');

  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;;
  xThread.ThreadStatus := tsVisitCkup;
  xThread.VN := xVN;
  xThread.HN := xHN;
  xThread.PTType := pttypeCode;
  xThread.ProgICode := xProgIcode;
  xThread.ServiceID := xServiceID;
  xThread.ProjID := xProjectID;
  xThread.ProgID := xProgID;
  xThread.PreVisitID := xPreVisitID;
  xThread.Resume;

end;
{ TConfirmOpenVisit }

procedure TConfirmOpenVisit.ConfirmVisitCheckup(xHN, xVN, pttypeCode,
  xProgIcode: String; xServiceID, xProjectID, xProgID, xPreVisitID: integer);
var
  CheckupOvstCDS, preCDS, hosVnStCDS, hosPatientCDS: TClientDataSet;
  xAGE, xSubAge: string;
begin

  try
    // CheckupOvstCDS := TClientDataSet.Create(nil);
    //
    // CheckupOvstCDS.Data := self.HOSxP_GetDataset('select * from ckup_ovst '+
    // ' where vn = '''+xVN+'''  '+
    // ' and ckup_prog_id = '''+IntToStr(xProgID)+''' ');
    /// /     CheckDataTypeCDS(CheckupOvstCDS.Fields);
    //
    // if CheckupOvstCDS.RecordCount = 0 then
    // begin
    // CheckupOvstCDS.Append;
    // repeat
    // CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger :=
    // self.GetSerialNumber('ckup_ovst_id');
    // until self.GetSQLData('select count(*) from ckup_ovst '+
    // ' where ckup_ovst_id = '''+
    // CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString+''' ') = 0;
    // end else
    // begin
    // CheckupOvstCDS.Edit;
    // end;
    //
    // CheckupOvstCDS.FieldByName('vn').AsString := xVN;
    // CheckupOvstCDS.FieldByName('patient_hn').AsString := xHN;
    // try
    // CheckupOvstCDS.FieldByName('vstdate').AsDateTime :=
    // self.GetSQLData('select vstdate from ovst where vn = '''+xVN+''' ');
    // except
    // CheckupOvstCDS.FieldByName('vstdate').AsDateTime := db_datetime;
    // end;
    // CheckupOvstCDS.FieldByName('ckup_prog_id').Asinteger := xProgID;
    // CheckupOvstCDS.FieldByName('ckup_service_type_id').AsInteger := xServiceID;
    // CheckupOvstCDS.FieldByName('staff').AsString := FUserLogin;
    //
    // try
    // CheckupOvstCDS.FieldByName('last_update').AsVariant :=
    // self.DB_datetime;
    // except
    //
    // end;
    // CheckupOvstCDS.FieldByName('pttype').AsString := pttypeCode;
    //
    // if xprojectID > 0 then
    // CheckupOvstCDS.FieldByName('ckup_proj_id').AsInteger := xprojectID;
    //
    // CheckupOvstCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;
    //
    // if CheckupOvstCDS.State in [dsedit,dsinsert] then
    // CheckupOvstCDS.Post;
    //
    // if CheckupOvstCDS.ChangeCount > 0 then
    // begin
    // self.HOSxP_UpdateDelta_log(CheckupOvstCDS,'select * from ckup_ovst '+
    // ' where vn = '''+xVN+''' ','','',xVN);
    // CheckupOvstCDS.MergeChangeLog;
    // end;
    // getsqldata('select ''update ckup ovst'' as xx');


    // preCDS := TClientDataSet.Create(nil);
    // preCDS.Data := hosxp_getdataset('select * from ckup_pre_visit '+
    // ' where ckup_pre_visit_id = '''+IntToStr(xPreVisitID)+''' ');
    // if preCDS.RecordCount > 0 then
    // begin
    // preCDS.edit;
    // preCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 2;
    // preCDS.FieldByName('ckup_ovst_id').AsInteger :=
    // getsqldata('select ckup_ovst_id from ckup_ovst '+
    // ' where vn = '''+xVN +''' and ckup_prog_id = '+IntToStr(xProgID)+' ');
    /// /             CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger;
    // preCDS.Post;
    // end;
    //
    // if preCDS.ChangeCount > 0 then
    // begin
    // self.HOSxP_UpdateDelta_log(preCDS,'select * from ckup_pre_visit '+
    // ' where ckup_pre_visit_id = '''+IntToStr(xPreVisitID)+''' '
    // ,'','',xHN);
    // preCDS.MergeChangeLog;
    // end;
    //
    /// /     CheckupOvstCDS.Free;
    // preCDS.Free;

    SiMain.LogWarning('----- TConfirmOpenVisit.ConfirmVisitCheckup -----');
    hosVnStCDS := TClientDataSet.Create(nil);
    hosPatientCDS := TClientDataSet.Create(nil);

    hosPatientCDS.Data := hosxpdmu.Hosxp_getdataset
    // ('select concat(pt.pname,pt.fname,'' '',pt.lname)as ptname,pt.* from patient pt '
    // + ' where pt.hn =''' + xHN + ''' ');
      ('select * from patient  ' + ' where hn =''' + xHN + ''' ');
    SiMain.LogWarning('serviceT serviceT ===> ' + IntToStr(xServiceID));
    SiMain.LogWarning('NEW VN_STAT hosVnStCDS ===> ');
    SiMain.LogWarning('NEW VN_STAT hosVnStCDS xHN ===> ' + xHN);
    SiMain.LogWarning('NEW VN_STAT hosVnStCDS xVN ===> ' + xVN);

    try
      hosVnStCDS.Data := Hosxp_getdataset('select * from vn_stat ' +
        ' where vn =''' + xVN + ''' ');
    except
      on E: Exception do
        SiMain.LogError('ERROR : ' + E.Message);
    end;

    try

      if hosVnStCDS.RecordCount = 0 then
      begin
        SiMain.LogWarning('hosVnStCDS = Append');
        hosVnStCDS.Append;
        hosVnStCDS.FieldByName('vn').AsString := xVN;
      end
      else
      begin
        SiMain.LogWarning('hosVnStCDS = Edit');
        hosVnStCDS.Edit;
      end;
      hosVnStCDS.FieldByName('hn').AsString := xHN;
      hosVnStCDS.FieldByName('sex').AsString :=
        hosPatientCDS.FieldByName('sex').AsString;
      hosVnStCDS.FieldByName('aid').AsString :=
        hosPatientCDS.FieldByName('chwpart').AsString +
        hosPatientCDS.FieldByName('amppart').AsString +
        hosPatientCDS.FieldByName('tmbpart').AsString;
      hosVnStCDS.FieldByName('moopart').AsString :=
        hosPatientCDS.FieldByName('moopart').AsString;
      SiMain.LogWarning('hosVnStCDS = mysql ==> HN ' + xHN);
      try
        hosVnStCDS.FieldByName('vstdate').AsDateTime :=
          self.GetSQLData('select vstdate from ovst where vn = ''' +
          xVN + ''' ');
      except
        hosVnStCDS.FieldByName('vstdate').AsDateTime := db_datetime;
      end;
      hosVnStCDS.FieldByName('hcode').AsString := fhospitalcode;

      // if lowercase(sys_db) = 'mysql' then
      // begin

      xAGE := ReplaceStr(trim(VarToStr(GetFullPtAgebyHN(xHN))), 'ปี', ' ');
      xAGE := ReplaceStr(trim(xAGE), 'เดือน', ' ');
      xAGE := ReplaceStr(trim(xAGE), 'วัน', ' ');

      SiMain.LogWarning('xAGE ==> ' + xAGE);

      SiMain.LogWarning('GetFullPtAgebyHN ==> ' +
        trim(VarToStr(GetFullPtAgebyHN(xHN))));

      SiMain.LogWarning('YEAR=' + trim(Copy(trim(xAGE), 0, 3)) + '=');
      hosVnStCDS.FieldByName('age_y').AsVariant := trim(Copy(trim(xAGE), 0, 3));
      xSubAge := Copy(trim(xAGE), 3, Length(trim(xAGE)));
      SiMain.LogWarning('YEARxAGE ==>' + xSubAge);

      SiMain.LogWarning('MONTH=' + Copy(trim(xSubAge), 0, 2) + '=');
      hosVnStCDS.FieldByName('age_m').AsVariant :=
        trim(Copy(trim(xSubAge), 0, 2));
      xSubAge := Copy(trim(xSubAge), 3, Length(trim(xSubAge)));
      SiMain.LogWarning('MONTHxAGE ==>' + xSubAge);

      SiMain.LogWarning('DAY=' + Copy(trim(xSubAge), 0, 2) + '=');
      hosVnStCDS.FieldByName('age_d').AsVariant :=
        trim(Copy(trim(xSubAge), 0, 2));
      xSubAge := Copy(trim(xSubAge), 3, Length(trim(xSubAge)));
      // SiMain.LogWarning('MONTHxAGE ==>'+xSubAge);


      // hosVnStCDS.FieldByName('age_y').AsVariant :=
      // GetSQLData('select year(now())-year(birthday)as age from ' +
      // 'patient where hn = ''' + xHN + '''');
      // hosVnStCDS.FieldByName('age_m').AsVariant :=
      // GetSQLData('select month(now())-month(birthday)as age from ' +
      // 'patient where hn = ''' + xHN + '''');
      // hosVnStCDS.FieldByName('age_d').AsVariant :=
      // GetSQLData('select day(now())-day(birthday)as age from ' +
      // 'patient where hn = ''' + xHN + '''');
      // SiMain.LogWarning('lowercase(sys_db) = mysql ==> HN '+xHN);

      // end
      // else if lowercase(sys_db) = 'oracle' then
      // begin
      // hosVnStCDS.FieldByName('age_y').AsVariant :=
      // GetSQLData
      // ('select to_char(sysdate,''YYYY'')-to_char(birthday,''YYYY'') as age from '
      // + 'patient where hn = ''' + xHN + '''');
      // hosVnStCDS.FieldByName('age_m').AsVariant :=
      // GetSQLData
      // ('select to_char(sysdate,''MM'')-to_char(birthday,''MM'') as age from '
      // + 'patient where hn = ''' + xHN + '''');
      // hosVnStCDS.FieldByName('age_d').AsVariant :=
      // GetSQLData
      // ('select to_char(sysdate,''DD'')-to_char(birthday,''DD'') as age from '
      // + 'patient where hn = ''' + xHN + '''');
      // end;

      hosVnStCDS.Post;

    except
      on E: Exception do
        SiMain.LogError('ERROR : ' + E.Message);
    end;

    if hosVnStCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(hosVnStCDS, 'select * from vn_stat ' +
        ' where vn =''' + xVN + ''' ', '', '', xVN);
    end;

    hosPatientCDS.Free;
    hosVnStCDS.Free;
  except
    on E: Exception do
    begin
      LogMessage('CHECKUP : Confirm visit : ' + xVN + ' error ' + E.Message);
      abort;
    end;

  end;

end;

function TConfirmOpenVisit.db_datetime: TDatetime;
begin

  if LowerCase(self.sys_db) = 'mysql' then
    result := self.GetSQLData('select now()')
  else if LowerCase(self.sys_db) = 'oracle' then
    result := self.GetSQLData('select sysdate from dual ')
  else if LowerCase(self.sys_db) = 'postgresql' then
    result := self.GetSQLData('select current_timestamp ')
  else if LowerCase(self.sys_db) = 'sql server' then
    result := self.GetSQLData('select getdate() ')
  else
    result := Now;

  SiMain.LogWarning('Checkup : get Date :' +
    FormatDateTime('yyyy-mm-dd hh:nn:ss', result));
end;

procedure TConfirmOpenVisit.HOSxP_UpdateDelta_log(cds: TClientDataSet;
  sql, xTable, xKeyfield: string; xParentKey: Variant);
var
  reSave: boolean;
begin

  try
    self.HOSxP_UpdateDelta(cds.delta, sql);

  except
    on E: Exception do
    begin
      SiMain.LogError('Checkup : Thread Update Error :' + E.Message);
      LogMessage('CHECKUP : thread update --- Error ---' +
        ' by THOSxPDMUHelper : ' + E.Message);
      Synchronize( procedure begin if Assigned(FEventUpdateData)
      then FEventUpdateData(cds.delta, sql) else ExecuteRTTIFunction
        ('BMSCheckupDMU.TBMSCheckupDM', 'HOSxP_UpdateDelta_fromThread',
        [TValue.From<OleVariant>(cds.delta), sql]);

      end);

    end;
  end;

  SiMain.LogWarning
    ('CHECKUP : thread update +++++ Success +++++ by THOSxPDMUHelper : ' + sql);

end;

procedure TConfirmOpenVisit.LabOrder(xVN, xHN, xLabIcode, xLabFormName: string);
var
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: TDatetime;
  labExitCDS: TClientDataSet;
  xcode, trackList: string;
begin
  if not FOrderLab then
    Exit;

  try
    SiMain.LogFatal('CHECKUP : Lab Order Normal ' + xLabFormName);
    xLabIcode := trim(xLabIcode);

    LabSubGroupCDS := TClientDataSet.Create(nil);
    LabItemsCDS := TClientDataSet.Create(nil);

    LabSubGroupCDS.Data := Hosxp_getdataset
      ('select * from lab_items_sub_group where trim(group_icode) = ''' +
      xLabIcode + '''   ');
    LabItemsCDS.Data := Hosxp_getdataset
      ('select *  from lab_items where trim(icode) = ''' + xLabIcode + ''' ');

    xcode := VarToStrDef(LabItemsCDS.FieldByName('lab_items_code')
      .AsInteger, '0');

    labExitCDS := TClientDataSet.Create(nil);
    labExitCDS.Data := Hosxp_getdataset('select * from ckup_lab_exit ' +
      ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
      ' and ckup_lab_exit_lab =''' + xcode + ''' ' +
      ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
      db_datetime) + ''' ');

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
      // labExitCDS.FieldByName('ckup_lab_exit_hn').AsString := xHN;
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

    if xLabFormName = '' then
      xLabFormName := 'CHECKUP';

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

    LabLISCompCDS.Data := Hosxp_getdataset('select * from lab_lis_company');

    // try
    // orderDate := GetSQLData('select vstdate from ovst where vn = ''' +
    // xVN + '''');
    // except
    // end;
    // try
    // OrderTime := GetSQLData('select vsttime from ovst where vn = ''' +
    // xVN + '''');
    // except
    // end;

    orderDate := GetServerDate;
    OrderTime := GetServerTime;

    doctorCode :=
      VarToStr(GetSQLData('select doctorcode from opduser where loginname =' +
      ' ''' + FUserLogin + ''''));

    LabHeadCDS.Data := Hosxp_getdataset('select * from lab_head ' +
      ' where vn = ''' + xVN + ''' and form_name = ''' + xLabFormName + ''' ');

    if LabHeadCDS.RecordCount = 0 then
    begin
      LabHeadCDS.Append;
      orderNumber := 0;
      try
        // orderNumber := getsqldata('select case when v.ckup_pre_lab_order_number is null then '+
        // '  0 else v.ckup_pre_lab_order_number end '+
        // ' from ckup_ovst o '+
        // ' inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id '+
        // ' where o.vn = '''+xVN+''' '+
        // ' and v.ckup_pre_lab_order_number not in ('+
        // '   select lab_order_number from lab_head '+
        // '   where vn = '''+xVN+''' ) ');

        orderNumber := GetSQLData('select ckup_pre_lab_order_number   ' +
          '  from ckup_pre_lab_head  ' +
          '  where ckup_pre_lab_order_number in (  ' +
          GetSQLData('   select v.ckup_pre_lab_order_num_list  ' +
          '   from ckup_ovst o ' +
          '   inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id ' +
          '   where o.vn = ''' + xVN + '''  ') + '   )  ' +
          ' and form_name = ''' + xLabFormName + ''' ' +
          ' and ckup_pre_lab_order_number not in ( ' +
          '   select lab_order_number from lab_head ' + '   where vn = ''' + xVN
          + ''' ) ');
      except
        orderNumber := 0;
      end;

      if orderNumber = 0 then
      begin
        repeat
          orderNumber := hosxpdmu.GetSerialNumber('lab_order_number');
        until GetSQLData('select count(*) from lab_head ' +
          ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ') = 0;
      end;

      LabHeadCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
      LabHeadCDS.FieldByName('doctor_code').AsString := doctorCode;
      LabHeadCDS.FieldByName('vn').AsString := xVN;
      LabHeadCDS.FieldByName('hn').AsString := xHN;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
      LabHeadCDS.FieldByName('form_name').AsString := xLabFormName;

      LabHeadCDS.FieldByName('order_staff').AsString :=
        VarToStr(GetSQLData
        ('select loginname from opduser where doctorcode = ''' + fdoctor_code
        + ''' '));
      LabHeadCDS.FieldByName('department').AsString := 'OPD';
      LabHeadCDS.FieldByName('order_computer_name').AsString := ComputerName;
      LabHeadCDS.FieldByName('order_department').AsString := FDepartmentCode;

      LabLISTrackCDS.Data := Hosxp_getdataset
        ('select * from lab_lis_track where 1<0 ');

      trackList := '';
      LabLISCompCDS.First;
      while not LabLISCompCDS.eof do
      begin

        LabLISTrackCDS.Append;
        repeat
          trackID := hosxpdmu.GetSerialNumber('lab_lis_track_id');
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
          fhospitalcode);
        LabLISTrackCDS.FieldByName('lab_lis_track_type').AsString :=
          EncryptTextWithKey('ORDER-ENTRY', IntToStr(trackID) + ':' +
          fhospitalcode);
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
      Hosxp_getdataset('select * from lab_order_service ' +
      ' where lab_order_number =''' + IntToStr(orderNumber) + ''' ' +
      ' and trim(icode) = ''' + xLabIcode + ''' ');

    if LabOrderServiceCDS.RecordCount = 0 then
    begin
      repeat
        orderServiceID := hosxpdmu.GetSerialNumber('lab_order_service_id');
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

      LabOrderServiceCDS.FieldByName('vn').AsString := xVN;
      LabOrderServiceCDS.FieldByName('icode').AsString := xLabIcode;
      LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

      LabOrderServiceCDS.Post;

      if LabOrderServiceCDS.ChangeCount > 0 then
      begin

        HOSxP_UpdateDelta_log(LabOrderServiceCDS,
          'select * from lab_order_service ' + ' where lab_order_service_id ='''
          + IntToStr(orderServiceID) + '''', '', '', orderNumber);
        LabOrderServiceCDS.MergeChangeLog;
      end;

    end;

    if LabGroup then
    begin
      xcode := '';

      if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
        ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
        ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
        db_datetime) + ''' ') > 0 then
        xcode := GetSQLSubQueryData
          ('select ckup_lab_exit_lab from ckup_lab_exit ' +
          ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
          ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
          db_datetime) + ''' ');

      if xcode <> '' then
        LabSubGroupListCDS.Data :=
          Hosxp_getdataset
          ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
          ' from lab_items_sub_group_list g ' +
          ' left outer join lab_items i on g.lab_items_code = i.lab_items_code '
          + ' where g.lab_items_sub_group_code = ''' +
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
          ''' ' + ' and g.lab_items_code not in (' + xcode +
          ') order by g.lab_items_code ')
      else
        LabSubGroupListCDS.Data :=
          Hosxp_getdataset
          ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
          ' from lab_items_sub_group_list g ' +
          ' left outer join lab_items i on g.lab_items_code = i.lab_items_code '
          + ' where g.lab_items_sub_group_code = ''' +
          LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
          ''' ' + ' order by g.lab_items_code ');

      LaborderCDS.Data := Hosxp_getdataset('select * from lab_order ' +
        ' where lab_order_number = ''' + IntToStr(orderNumber) + ''' ' +
        ' and lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString + ''' ');

      if LaborderCDS.RecordCount = 0 then
      begin
        LabSubGroupListCDS.First;
        while not LabSubGroupListCDS.eof do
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
          ' and lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
          ('lab_items_sub_group_code').AsString + ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;

    end
    else
    begin
      LaborderCDS.Data := Hosxp_getdataset('select * from lab_order ' +
        ' where lab_order_number = ''' + IntToStr(orderNumber) +
        ''' and lab_items_code = ''' +
        VarToStrDef(LabItemsCDS.FieldByName('lab_items_code').AsInteger,
        '0') + ''' ');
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
          ''' and lab_items_code = ''' +
          VarToStrDef(LabItemsCDS.FieldByName('lab_items_code').AsString, '0') +
          ''' ', '', '', orderNumber);
        LaborderCDS.MergeChangeLog;
      end;
    end;

    if LabGroup then
    begin
      labSubGroupList := '';
      labSubGroupList :=
        StringReplace
        (GetSQLSubQueryData('select distinct lab_items_sub_group_code ' +
        ' from  lab_order  where lab_order_number =''' + IntToStr(orderNumber) +
        ''''), #39, '', [rfReplaceAll]);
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

  SiMain.LogWarning('Lab Thread finish :' + IntToStr(orderNumber));
end;

procedure TConfirmOpenVisit.LabSplitOrder(const xProgID, xCkupOvstID: integer;
  xSelectItemCodeList: String; xSelectDetailIdList: String);
var
  LabSubGroupCDS: TClientDataSet;
  LabItemsCDS: TClientDataSet;
  LabSubGroupListCDS: TClientDataSet;
  LabHeadCDS: TClientDataSet;
  LaborderCDS: TClientDataSet;
  LabOrderServiceCDS: TClientDataSet;
  DetailProgCDS: TClientDataSet;
  RoomCDS: TClientDataSet;
  LabLISTrackCDS: TClientDataSet;
  LabLISCompCDS: TClientDataSet;
  CkupOvstCDS, tc: TClientDataSet;

  orderNumber, trackID, xi, orderServiceID: integer;
  xLabFormName, labSubGroupList, xcode, trackList: string;
  fsplitDetail: boolean;
  sql, ordernoList, xProgramICode, sorderList, tlabs, Sqld: string;
  orderList, ts: TStringList;
  ckup_prog_use_paidst, paidst, xGuid: string;
  i: integer;
  procedure setPaidst(hosGuid, paidst: string);
  var
    tc: TClientDataSet;
  begin
    SiMain.LogDebug('setPaidst:' + hosGuid);

    tc := TClientDataSet.Create(nil);
    tc.Data := Hosxp_getdataset('select * from opitemrece where hos_guid = ''' +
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
    LabItemsCDS := TClientDataSet.Create(nil);
    LabSubGroupCDS := TClientDataSet.Create(nil);
    LabSubGroupListCDS := TClientDataSet.Create(nil);
    LabHeadCDS := TClientDataSet.Create(nil);
    LaborderCDS := TClientDataSet.Create(nil);
    LabOrderServiceCDS := TClientDataSet.Create(nil);
    DetailProgCDS := TClientDataSet.Create(nil);
    RoomCDS := TClientDataSet.Create(nil);
    LabLISTrackCDS := TClientDataSet.Create(nil);
    LabLISCompCDS := TClientDataSet.Create(nil);
    CkupOvstCDS := TClientDataSet.Create(nil);
    orderList := TStringList.Create;

    SiMain.LogDebug('TConfirmOpenVisit.LabSplitOrder execute');

    tlabs := 'N';
    SetHOSVariable('CKUP_Finally_LabSplitOrder', tlabs);
    // TLABORDERNUMBER :='';

    if GetSQLData('select ckup_split_lab_option from ckup_prog ' +
      ' where ckup_prog_id = ' + IntToStr(xProgID)) = 'SEV' then
    begin // *******************
      RoomCDS.Data := Hosxp_getdataset
        ('select s.ckup_service_name department, s.ckup_service_id depcode ' +
        '  from ckup_service s  ' +
        '  left join ckup_prog_service p on s.ckup_service_id = p.ckup_service_id  '
        + '  where p.ckup_prog_id = ' + IntToStr(xProgID) +
        '  and s.ckup_service_id in ( ' +
        '   select ckup_service_id from ckup_prog_detail ' +
        '   where ckup_prog_id = ' + IntToStr(xProgID) + ' ' +
        '   and ckup_prog_detail_type_id in (2,3) )  ');
    end
    else
    begin
      RoomCDS.Data := Hosxp_getdataset('select  k.department, k.depcode  ' +
        '  from ckup_prog_detail d  ' +
        '  left join ckup_room_service r on d.ckup_service_id = r.ckup_service_id  '
        + '  left join kskdepartment k on r.depcode = k.depcode  ' +
        '  where d.ckup_prog_id = ' + IntToStr(xProgID) +
        '  and d.ckup_prog_detail_type_id in (2,3)  ' +
        '  group by k.department, k.depcode  ');
    end;

    fsplitDetail := GetSQLData('select ckup_split_detail from ckup_prog ' +
      ' where ckup_prog_id = ''' + IntToStr(xProgID) + ''' ') = 'Y';

    LabLISCompCDS.Data := Hosxp_getdataset('select * from lab_lis_company');

    xProgramICode := GetSQLData('select ckup_prog_icode from ckup_prog ' +
      ' where ckup_prog_id = ''' + IntToStr(xProgID) + ''' ');

    orderList.Delimiter := ',';
    orderList.DelimitedText :=
      VarToStr(GetSQLData('select v.ckup_pre_lab_order_num_list ' +
      ' from ckup_ovst o ' +
      ' inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id ' +
      ' where o.vn = ''' + FVN + ''' '));
    sorderList := VarToStr(orderList.DelimitedText);

    ckup_prog_use_paidst := GetSQLStringData
      ('select ckup_prog_use_paidst from ckup_prog where ckup_prog_id=' +
      IntToStr(xProgID));
    SiMain.LogDebug('ckup_prog_use_paidst:' + ckup_prog_use_paidst);

    paidst := GetSQLStringData('select paidst from ckup_prog ' +
      ' where ckup_prog_id = ' + IntToStr(xProgID));

    SiMain.LogDebug('ckup_prog>> paidst:' + paidst);

    ordernoList := '';
    RoomCDS.First;
    while not RoomCDS.eof do
    begin

      SiMain.LogWarning
        (' --------------------------------- RoomCDS.First Loop ==> ----------------------------------------');

      if xSelectItemCodeList <> '' then
        sql := '  and d.ckup_prog_detail_items_code in (' +
          xSelectItemCodeList + ') '
      else
        sql := ' ';

      if xSelectDetailIdList <> '' then
        Sqld := '  and d.ckup_prog_detail_id in (' + xSelectDetailIdList + ') '
      else
        Sqld := ' ';

      if GetSQLData('select ckup_split_lab_option from ckup_prog ' +
        ' where ckup_prog_id = ' + IntToStr(xProgID)) = 'SEV' then
      begin

        DetailProgCDS.Data :=
          Hosxp_getdataset
          ('select d.ckup_prog_detail_items_code,d.ckup_prog_id, d.nondrug_icode,  '
          + '    case when d.ckup_prog_detail_type_id = 3 then null  ' +
          '    else l.lab_items_name end lab_name,s.lab_items_sub_group_name  '
          + '   ,d.ckup_prog_detail_type_id   ' + '  from ckup_prog_detail d  '
          + '  left join lab_items l on d.ckup_prog_detail_items_code = l.lab_items_code  '
          + '  left join lab_items_sub_group s on d.ckup_prog_detail_items_code = s.lab_items_sub_group_code  '
          + '  left join ckup_service r on d.ckup_service_id = r.ckup_service_id  '
          + '  where d.ckup_prog_id = ' + IntToStr(xProgID) + sql + Sqld +
          '  and d.ckup_prog_detail_type_id in (2,3)  ' +
          '  and d.ckup_service_id = ''' + RoomCDS.FieldByName('depcode')
          .AsString + ''' ' + '  ');

        SiMain.LogWarning
          (' --------------------------------- DetailProgCDS IF ----------------------------------------');
      end
      else
      begin

        DetailProgCDS.Data :=
          Hosxp_getdataset
          ('select d.ckup_prog_detail_items_code,d.ckup_prog_id, d.nondrug_icode,  '
          + '    case when d.ckup_prog_detail_type_id = 3 then null  ' +
          '    else l.lab_items_name end lab_name,s.lab_items_sub_group_name  '
          + '   ,d.ckup_prog_detail_type_id   ' + '  from ckup_prog_detail d  '
          + '  left join lab_items l on d.ckup_prog_detail_items_code = l.lab_items_code  '
          + '  left join lab_items_sub_group s on d.ckup_prog_detail_items_code = s.lab_items_sub_group_code  '
          + '  left join ckup_room_service r on d.ckup_service_id = r.ckup_service_id  '
          + '  where d.ckup_prog_id = ' + IntToStr(xProgID) + sql + Sqld +
          '  and d.ckup_prog_detail_type_id in (2,3)  ' + '  and r.depcode = '''
          + RoomCDS.FieldByName('depcode').AsString + ''' ' + '  ');

        SiMain.LogWarning
          (' --------------------------------- DetailProgCDS ELSE ----------------------------------------');
      end;

      if DetailProgCDS.RecordCount <> 0 then
      /// **fix orderLAB  22.06.2560
      begin

        xLabFormName := 'CHECKUP-' + RoomCDS.FieldByName('department').AsString;

        LabHeadCDS.Data := Hosxp_getdataset('select * from lab_head ' +
          ' where vn = ''' + FVN + ''' and form_name = ''' +
          xLabFormName + ''' ');
        try
          if LabHeadCDS.RecordCount = 0 then
          begin

            orderNumber := 0;
            try
              if orderList.Count > 0 then
              begin
                orderNumber := StrToInt(orderList[RoomCDS.RecNo - 1]);
                orderNumber :=
                  StrToInt(GetSQLData
                  ('SELECT ckup_pre_lab_order_number from ckup_pre_lab_head ' +
                  ' where ckup_pre_lab_order_number in (' + sorderList + ') ' +
                  ' and form_name = ''' + xLabFormName + ''' '));
                SiMain.LogWarning('CHECKUP : orderNumber IN GetSQLData : ' +
                  IntToStr(orderNumber));
              end

            except
              orderNumber := 0;
            end;

            if orderNumber = 0 then
            begin
              repeat
                orderNumber := hosxpdmu.GetSerialNumber('lab_order_number');
              until GetSQLData('select count(*) from lab_head ' +
                ' where lab_order_number =' + IntToStr(orderNumber)) = 0;
            end;
            if ordernoList = '' then
              ordernoList := IntToStr(orderNumber)
            else
              ordernoList := ordernoList + ',' + IntToStr(orderNumber);
          end
          else
            orderNumber := LabHeadCDS.FieldByName('lab_order_number').AsInteger;

          SiMain.LogWarning('CHECKUP : Get lab_order_number : ' +
            IntToStr(orderNumber));

          LabLISTrackCDS.Data :=
            Hosxp_getdataset('select * from lab_lis_track where 1<0 ');

          LabOrderServiceCDS.Data :=
            Hosxp_getdataset('select * from lab_order_service ' +
            ' where lab_order_number =' + IntToStr(orderNumber));

          LaborderCDS.Data := Hosxp_getdataset('select * from lab_order ' +
            ' where lab_order_number =' + IntToStr(orderNumber));

          SiMain.LogWarning('CHECKUP : select table Lab :');

          if LabHeadCDS.RecordCount = 0 then
          begin

            LabHeadCDS.Append;
            LabHeadCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
            LabHeadCDS.FieldByName('doctor_code').AsString := fckupDoctorCode;
            LabHeadCDS.FieldByName('vn').AsString := FVN;
            LabHeadCDS.FieldByName('hn').AsString := FHN;

            LabHeadCDS.FieldByName('order_date').AsDateTime :=
              GetSQLData('select vstdate from ovst where vn = ''' + FVN
              + ''' ');
            LabHeadCDS.FieldByName('order_time').AsDateTime :=
              GetSQLData('select vsttime from ovst where vn = ''' + FVN
              + ''' ');

            LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
            LabHeadCDS.FieldByName('form_name').AsString := xLabFormName;
            LabHeadCDS.FieldByName('department').AsString := 'OPD';
            LabHeadCDS.FieldByName('order_staff').AsString :=
              VarToStr(GetSQLData
              ('select loginname from opduser where doctorcode = ''' +
              fdoctor_code + ''' '));
            LabHeadCDS.FieldByName('order_computer_name').AsString :=
              ComputerName;
            LabHeadCDS.FieldByName('order_department').AsString :=
              FDepartmentCode;

            trackList := '';
            LabLISCompCDS.First;
            while not LabLISCompCDS.eof do
            begin

              LabLISTrackCDS.Append;
              repeat
                trackID := hosxpdmu.GetSerialNumber('lab_lis_track_id');
              until GetSQLData('select count(*) from lab_lis_track ' +
                ' where lab_lis_track_id =' + IntToStr(trackID)) = 0;

              if LabLISCompCDS.RecNo = 1 then
                trackList := IntToStr(trackID)
              else
                trackList := trackList + ',' + IntToStr(trackID);

              LabLISTrackCDS.FieldByName('lab_lis_track_id').AsInteger
                := trackID;
              LabLISTrackCDS.FieldByName('lab_lis_track_datetime').AsDateTime :=
                (LabHeadCDS.FieldByName('order_date').AsDateTime + Time);
              LabLISTrackCDS.FieldByName('lab_order_number').AsString :=
                EncryptTextWithKey(IntToStr(orderNumber),
                IntToStr(trackID) + ':' + fhospitalcode);
              LabLISTrackCDS.FieldByName('lab_lis_track_type').AsString :=
                EncryptTextWithKey('ORDER-ENTRY', IntToStr(trackID) + ':' +
                fhospitalcode);
              LabLISTrackCDS.FieldByName('gateway_flag').AsInteger := 0;
              LabLISTrackCDS.FieldByName('lab_lis_company_id').AsInteger :=
                LabLISCompCDS.FieldByName('lab_lis_company_id').AsInteger;
              LabLISTrackCDS.Post;

              LabLISCompCDS.Next;
            end;

          end
          else
          begin
            LabHeadCDS.Edit;

            LabHeadCDS.FieldByName('order_date').AsDateTime :=
              GetSQLData('select vstdate from ovst where vn = ''' + FVN
              + ''' ');
            LabHeadCDS.FieldByName('order_time').AsDateTime :=
              GetSQLData('select vsttime from ovst where vn = ''' + FVN
              + ''' ');

          end;

          LabHeadCDS.FieldByName('hospital_department_id').AsString :=
            IntToStr(fhospDepID);

          xi := 0; // devx
          labSubGroupList := '';
          DetailProgCDS.First;
          while not DetailProgCDS.eof do
          begin
            inc(xi);
            SiMain.LogWarning('CHECKUP : Add order ' + DetailProgCDS.FieldByName
              ('ckup_prog_detail_items_code').AsString + ' : ' + IntToStr(xi));

            if DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
              .isnull then
            begin
              DetailProgCDS.Next;
              Continue;
            end;

            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 2 then
            begin
              if GetSQLData
                (' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
                ' where ckup_lab_exit_hn = ''' + FHN + ''' ' +
                ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
                db_datetime) + ''' ' + ' and ckup_lab_exit_lab = ''' +
                VarToStrDef(DetailProgCDS.FieldByName
                ('ckup_prog_detail_items_code').AsString, '0') + ''' ') > 0 then
              begin
                DetailProgCDS.Next;
                Continue;
              end;
            end;

            /// lab order service
            repeat
              orderServiceID := hosxpdmu.GetSerialNumber
                ('lab_order_service_id');
            until GetSQLData('select count(*) from lab_order_service ' +
              ' where lab_order_service_id = ''' + IntToStr(orderServiceID) +
              ''' ') = 0;

            SiMain.LogWarning('CHECKUP : Gen lab_order_service :' +
              IntToStr(orderServiceID));

            LabOrderServiceCDS.Append;
            LabOrderServiceCDS.FieldByName('lab_order_service_id').AsInteger :=
              orderServiceID;
            LabOrderServiceCDS.FieldByName('lab_order_number').AsInteger :=
              orderNumber;

            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 3 then
            begin
              LabSubGroupCDS.Data :=
                Hosxp_getdataset('select * from lab_items_sub_group ' +
                ' where lab_items_sub_group_code = ' +
                VarToStrDef(DetailProgCDS.FieldByName
                ('ckup_prog_detail_items_code').AsInteger, '0'));

              LabOrderServiceCDS.FieldByName('lab_order_type').AsString :=
                'PROFILE';
              try
                LabOrderServiceCDS.FieldByName('price').AsFloat :=
                  LabSubGroupCDS.FieldByName('group_price').AsFloat;
              except
              end;

              LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
                LabSubGroupCDS.FieldByName('lab_items_sub_group_code')
                .AsInteger;
              LabOrderServiceCDS.FieldByName('lab_name').AsString :=
                LabSubGroupCDS.FieldByName('lab_items_sub_group_name').AsString;
              LabOrderServiceCDS.FieldByName('icode').AsString :=
                LabSubGroupCDS.FieldByName('group_icode').AsString;
              LabOrderServiceCDS.FieldByName('specimen_code').AsInteger :=
                LabSubGroupCDS.FieldByName('specimen_code').AsInteger;

              if labSubGroupList = '' then
                labSubGroupList := LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsString
              else
                labSubGroupList := labSubGroupList + ',' +
                  LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsString;

            end
            else
            begin
              LabItemsCDS.Data :=
                Hosxp_getdataset
                ('select *  from lab_items where lab_items_code =' +
                VarToStrDef(DetailProgCDS.FieldByName
                ('ckup_prog_detail_items_code').AsInteger, '0'));

              LabOrderServiceCDS.FieldByName('lab_order_type').AsString
                := 'ITEM';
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
              LabOrderServiceCDS.FieldByName('specimen_code').AsInteger :=
                LabItemsCDS.FieldByName('specimen_code').AsInteger;
            end;

            LabOrderServiceCDS.FieldByName('vn').AsString := FVN;

            LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

            if (not fsplitDetail) then
            begin
              repeat
                if (not fsplitDetail) then
                  LabOrderServiceCDS.FieldByName('opi_guid').AsString :=
                    VarToStr(GetSQLData('select hos_guid from opitemrece ' +
                    ' where vn = ''' + FVN + ''' and icode = ''' +
                    xProgramICode + ''' '))
                else if FsaleLab then
                  LabOrderServiceCDS.FieldByName('opi_guid').AsString :=
                    VarToStr(GetSQLData('select hos_guid from opitemrece ' +
                    ' where vn = ''' + FVN + ''' and icode = ''' + xProgramICode
                    + ''' '));
              until GetSQLData('select count(hos_guid) from opitemrece ' +
                ' where vn = ''' + FVN + ''' and icode = ''' + xProgramICode +
                ''' ') > 0;
            end;

            LabOrderServiceCDS.Post;

            SiMain.LogWarning('CHECKUP : Add Lab order service : ' +
              LabOrderServiceCDS.FieldByName('lab_name').AsString);

            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 3 then
            begin
              xcode := '';

              if GetSQLData
                (' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
                ' where ckup_lab_exit_hn = ''' + FHN + ''' ' +
                ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
                db_datetime) + ''' ') > 0 then
                xcode := GetSQLSubQueryData
                  (' select ckup_lab_exit_lab from ckup_lab_exit ' +
                  ' where ckup_lab_exit_hn = ''' + FHN + ''' ' +
                  ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
                  db_datetime) + ''' ');

              if xcode <> '' then
                LabSubGroupListCDS.Data :=
                  Hosxp_getdataset
                  (' select g.*,i.lab_items_name, i.lab_items_normal_value ' +
                  ' from lab_items_sub_group_list g ' +
                  ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
                  + ' where g.lab_items_sub_group_code = ''' +
                  VarToStrDef(LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsInteger, '0') + ''' ' +
                  ' and g.lab_items_code not in (' + xcode + ') ' +
                  ' order by g.lab_items_code ')
              else
                LabSubGroupListCDS.Data :=
                  Hosxp_getdataset
                  ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
                  ' from lab_items_sub_group_list g ' +
                  ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
                  + ' where g.lab_items_sub_group_code = ''' +
                  VarToStrDef(LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsInteger, '0') + ''' ' +
                  ' order by g.lab_items_code ');

              LabSubGroupListCDS.First;
              while not LabSubGroupListCDS.eof do
              begin

                LaborderCDS.First;
                if not LaborderCDS.Locate('lab_items_code',
                  LabSubGroupListCDS.FieldByName('lab_items_code')
                  .AsInteger, []) then
                begin
                  LaborderCDS.Append;
                  LaborderCDS.FieldByName('lab_order_number').AsInteger :=
                    orderNumber;
                  LaborderCDS.FieldByName('lab_items_code').AsInteger :=
                    LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
                  LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
                    LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
                  LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString
                    := LabSubGroupListCDS.FieldByName
                    ('lab_items_normal_value').AsString;
                  LaborderCDS.FieldByName('confirm').AsString := 'N';
                  LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger
                    := LabSubGroupCDS.FieldByName('lab_items_sub_group_code')
                    .AsInteger;
                  LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
                  LaborderCDS.FieldByName('order_type').AsString := 'A';
                  LaborderCDS.Post;
                end;

                LabSubGroupListCDS.Next;
              end;

            end
            else
            begin
              LaborderCDS.First;
              if not LaborderCDS.Locate('lab_items_code',
                LabItemsCDS.FieldByName('lab_items_code').AsInteger, []) then
              begin
                LaborderCDS.Append;
                LaborderCDS.FieldByName('lab_order_number').AsInteger :=
                  orderNumber;
                LaborderCDS.FieldByName('lab_items_code').AsInteger :=
                  LabItemsCDS.FieldByName('lab_items_code').AsInteger;
                LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
                  LabItemsCDS.FieldByName('lab_items_name').AsString;
                LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString
                  := LabItemsCDS.FieldByName('lab_items_normal_value').AsString;
                LaborderCDS.FieldByName('confirm').AsString := 'N';
                LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
                LaborderCDS.FieldByName('order_type').AsString := 'A';
                LaborderCDS.FieldByName('specimen_code').AsInteger := 0;
                LaborderCDS.Post;
              end;

            end;

            DetailProgCDS.Next;
          end;
          // devx
          LabHeadCDS.FieldByName('sub_group_list').AsString := labSubGroupList;

          if LabHeadCDS.State in [dsedit, dsinsert] then
            LabHeadCDS.Post;

          if LabOrderServiceCDS.State in [dsedit, dsinsert] then
            LabOrderServiceCDS.Post;

          if LaborderCDS.State in [dsedit, dsinsert] then
            LaborderCDS.Post;

          SiMain.LogWarning('CHECKUP : LAB order Post >>> vn = ' + FVN +
            ' items count : ' + IntToStr(LaborderCDS.RecordCount));

          repeat
            Sleep(100);
          until GetSQLData('select count(*) from ckup_ovst ' + ' where vn = '''
            + FVN + ''' and  ckup_ovst_id = ' + IntToStr(FckupOvstID)) > 0;

          CkupOvstCDS.Data := Hosxp_getdataset('select * from ckup_ovst ' +
            ' where vn = ''' + FVN + ''' and ckup_ovst_id = ' +
            IntToStr(FckupOvstID));

          if CkupOvstCDS.RecordCount > 0 then
          begin
            CkupOvstCDS.Edit;
            CkupOvstCDS.FieldByName('lab_order_number').AsVariant :=
              orderNumber;
            CkupOvstCDS.FieldByName('lab_order_number_list').AsString :=
              ordernoList;

            CkupOvstCDS.Post;
          end;

          if CkupOvstCDS.ChangeCount > 0 then
          begin
            HOSxP_UpdateDelta_log(CkupOvstCDS, 'select * from ckup_ovst ' +
              ' where vn = ''' + FVN + ''' and ckup_ovst_id = ''' +
              IntToStr(xCkupOvstID) + ''' ', '', '', '');
          end;

        except
          on E: Exception do
          begin

            LogMessage('CHECKUP : Error Split LAB order >>> vn = ' + FVN + ' : '
              + E.Message);
            Application.ProcessMessages;
          end;
        end;

        if LabHeadCDS.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from lab_head ' +
            ' where lab_order_number = ' + IntToStr(orderNumber), '', '', '');
        end;

        if LabOrderServiceCDS.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(LabOrderServiceCDS,
            'select * from lab_order_service ' + ' where lab_order_number =' +
            IntToStr(orderNumber), '', '', '');
        end;

        if LaborderCDS.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(LaborderCDS, 'select * from lab_order ' +
            ' where lab_order_number = ' + IntToStr(orderNumber), '', '', '');

        end;

        if LabLISTrackCDS.ChangeCount > 0 then
          HOSxP_UpdateDelta_log(LabLISTrackCDS,
            'select * from lab_lis_track where lab_lis_track_id in (' +
            trackList + ') ', '', '', '');

        // ***
        SiMain.LogWarning('ckup_prog_id ==> ' +
          VarToStr(DetailProgCDS.FieldByName('ckup_prog_id').AsString));

        try

          if (fsplitDetail) and
            (GetSQLData('select ckup_receive_charge from ckup_prog ' +
            ' where ckup_prog_id =' + DetailProgCDS.FieldByName('ckup_prog_id')
            .AsString) <> 'Y') then
          begin
            ExecuteRTTIFunction
              ('HOSxPLabOrderReceiveConfirmFormUnit.THOSxPLabOrderReceiveConfirmForm',
              'DoStartCheckLabServiceGUIDThread', [orderNumber]);
            SiMain.LogWarning('Checkup Thread CheckService Lab : ' +
              IntToStr(orderNumber));

            if ckup_prog_use_paidst = 'Y' then
            begin
              repeat
                xGuid := GetSQLStringData(
                  ' select opi_guid from lab_order_service where lab_order_number ='
                  + IntToStr(orderNumber));
                Sleep(100);
              until (xGuid <> '');
              Sleep(500);

              tc := TClientDataSet.Create(nil);
              try
                tc.Data := Hosxp_getdataset
                  (' select opi_guid from lab_order_service where lab_order_number ='
                  + IntToStr(orderNumber));

                if tc.RecordCount > 0 then
                begin

                  tc.First;
                  while not tc.eof do
                  begin
                    setPaidst(tc.FieldByName('opi_guid').AsString, paidst);
                    SiMain.LogDebug('opi_guid:' + tc.FieldByName('opi_guid')
                      .AsString);
                      tc.Next;
                  end;

                end;
              finally
                tc.Free;
              end;

            end;

          end;

        except
          on E: Exception do
            SiMain.LogError('CHECKUP ERROR : ' + E.Message);
        end;

      end;

      RoomCDS.Next;
    end; // end room
  finally

    LabSubGroupCDS.Free;
    LabItemsCDS.Free;
    LabHeadCDS.Free;
    LaborderCDS.Free;
    LabSubGroupListCDS.Free;
    LabOrderServiceCDS.Free;

    RoomCDS.Free;
    LabLISTrackCDS.Free;
    LabLISCompCDS.Free;
    CkupOvstCDS.Free;
  end;
  SiMain.LogWarning('------  CKUP_Finally_LabSplitOrder  ------');
  tlabs := 'Y';
  SetHOSVariable('CKUP_Finally_LabSplitOrder', tlabs); // **
end;

procedure TConfirmOpenVisit.LogMessage(xMess: string);
begin
  SiMain.LogError('Checkup : ' + xMess);
  LogMessageTxt.Add(FormatDateTime('yymmdd hhnnss', Now) + ' ' + xMess);

end;

procedure TConfirmOpenVisit.MedicalStamp(xVN, FirstVN: string;
  ProgramID: integer; SysName: string);
var
  tc, tc2: TClientDataSet;

  ServiceID: integer;
begin
  if ProgramID = 0 then
    Exit;
  tc := TClientDataSet.Create(nil);

  if UpperCase(SysName) = 'ACTIVE' then
  begin
    tc2 := TClientDataSet.Create(nil);
    tc2.Data := self.Hosxp_getdataset('select ps.* from ckup_prog_service ps ' +
      ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '
      + ' where ps.ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ');

    tc2.First;
    while not tc2.eof do
    begin
      tc.Data := self.Hosxp_getdataset('select * from ckup_medical_stamp ' +
        ' where vn = ''' + xVN + ''' ' + ' and ckup_service_id = ''' +
        tc2.FieldByName('ckup_service_id').AsString + ''' ' +
        ' and ckup_prog_id = ''' + IntToStr(ProgramID) + '''');
      if tc.RecordCount > 0 then
        tc.Edit
      else
      begin
        tc.Append;
        repeat
          tc.FieldByName('ckup_medical_stamp_id').AsInteger :=
            hosxpdmu.GetSerialNumber('ckup_medical_stamp_id');
          // := self.GetSerialNumber('ckup_medical_stamp_id');  devx 22/04/2563
        until self.GetSQLData('select count(*) from ckup_medical_stamp ' +
          ' where ckup_medical_stamp_id = ''' +
          tc.FieldByName('ckup_medical_stamp_id').AsString + ''' ') = 0;
      end;

      tc.FieldByName('ckup_prog_id').AsInteger := ProgramID;
      tc.FieldByName('ckup_service_id').AsInteger :=
        tc2.FieldByName('ckup_service_id').AsInteger;
      tc.FieldByName('ckup_medical_stamp_first_vn').AsString := xVN;
      tc.FieldByName('vn').AsString := xVN;
      tc.FieldByName('depcode').AsString := FDepartmentCode;
      tc.FieldByName('staff').AsString := FUserLogin;
      tc.FieldByName('last_update').AsDateTime := self.db_datetime;
      tc.FieldByName('ckup_medical_stamp_check').AsString := 'N';

      if tc.State in [dsinsert, dsedit] then
        tc.Post;
      if tc.ChangeCount > 0 then
        HOSxP_UpdateDelta_log(tc, 'select * from ckup_medical_stamp ' +
          ' where vn = ''' + xVN + ''' ', '', '', '');
      tc2.Next;
    end;
    tc2.Free;

    tc.Free;
    Exit;
  end;

  if UpperCase(SysName) = 'LAB' then
  begin
    try
      ServiceID := self.GetSQLData
        ('select ckup_service_id from ckup_prog_detail ' +
        ' where ckup_prog_id = ''' + IntToStr(ProgramID) + '''' +
        ' and ckup_prog_detail_type_id in (2,3) ');
    except
      ServiceID := 0;
    end;
  end
  else if UpperCase(SysName) = 'XRAY' then
  begin
    try
      ServiceID := self.GetSQLData
        ('select ckup_service_id from ckup_prog_detail ' +
        ' where ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
        ' and ckup_prog_detail_type_id = 4 ');
    except
      ServiceID := 0;
    end;
  end
  else
  begin
    try
      ServiceID := StrToInt(GetHOSVariable(SysName));
    except
      ServiceID := 0;
    end;
  end;

  if ServiceID > 0 then
  begin
    tc.Data := self.Hosxp_getdataset('select * from ckup_medical_stamp ' +
      ' where ckup_medical_stamp_first_vn = ''' + FirstVN + '''  ' +
      ' and ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
      ' and ckup_service_id = ''' + IntToStr(ServiceID) + '''  ');

    if tc.RecordCount > 0 then
    begin

      tc.First;
      while not tc.eof do
      begin
        tc.Edit;
        tc.FieldByName('vn').AsString := xVN;
        tc.FieldByName('ckup_medical_stamp_first_vn').AsString := FirstVN;
        tc.FieldByName('vn').AsString := xVN;
        tc.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
        tc.FieldByName('ckup_medical_stamp_date').AsDateTime :=
          Trunc(db_datetime);
        tc.FieldByName('ckup_medical_stamp_time').AsDateTime := (db_datetime);
        tc.Post;
        tc.Next;
      end;
    end
    else
    begin
      tc2 := TClientDataSet.Create(nil);
      tc2.Data := self.Hosxp_getdataset('select ps.* from ckup_prog_service ps '
        + ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '
        + ' where ps.ckup_prog_id = ''' + IntToStr(ProgramID) + ''' ' +
        ' and ps.ckup_service_id = ''' + IntToStr(ServiceID) + ''' ');

      tc2.First;
      while not tc2.eof do
      begin
        tc.Append;
        repeat
          tc.FieldByName('ckup_medical_stamp_id').AsInteger :=
            hosxpdmu.GetSerialNumber('ckup_medical_stamp_id');
          // := self.GetSerialNumber('ckup_medical_stamp_id');   devx 22/04/2563

        until self.GetSQLData('select count(*) from ckup_medical_stamp ' +
          ' where ckup_medical_stamp_id = ''' +
          tc.FieldByName('ckup_medical_stamp_id').AsString + ''' ') = 0;

        tc.FieldByName('ckup_prog_id').AsInteger := ProgramID;
        tc.FieldByName('ckup_service_id').AsInteger :=
          tc2.FieldByName('ckup_service_id').AsInteger;
        tc.FieldByName('vn').AsString := xVN;
        tc.FieldByName('ckup_medical_stamp_first_vn').AsString := FirstVN;
        tc.FieldByName('depcode').AsString := FDepartmentCode;
        tc.FieldByName('staff').AsString := FUserLogin;
        tc.FieldByName('last_update').AsDateTime := (db_datetime);
        tc.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
        tc.FieldByName('ckup_medical_stamp_date').AsDateTime :=
          Trunc(db_datetime);
        tc.FieldByName('ckup_medical_stamp_time').AsDateTime := (db_datetime);
        tc.Post;
        tc2.Next;
      end;
      tc2.Free;
    end;

    if tc.State in [dsinsert, dsedit] then
      tc.Post;
    if tc.ChangeCount > 0 then
      HOSxP_UpdateDelta_log(tc, 'select * from ckup_medical_stamp ' +
        ' where ckup_medical_stamp_first_vn = ''' + FirstVN + ''' ',
        '', '', '');
  end;

  tc.Free;

end;

procedure TConfirmOpenVisit.NewLabOrder(xVN, xHN: string; xLabFormName: string;
  xProgramICode: string; const xSelectItemCodeList: String;
  const xSelectDetailIdList: String); // const
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm, fsplitDetail: boolean;
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: TDatetime;
  labExitCDS: TClientDataSet;
  xcode, trackList: string;
  reCheck: boolean;
  tc: TClientDataSet;
  glab, servIDList, sql, xLabtype, sqlz: string;
  xi: integer;
  aHN: String;

begin
  SiMain.LogWarning('CHECKUP : Thread LAB ORDER NEW Algorithm >>> ' +
    xSelectItemCodeList);
  SiMain.LogWarning('CHECKUP : Thread LAB ORDER NEW Algorithm2 >>> ' +
    xSelectDetailIdList);

  if GetSQLData('select count(vn) from ovst where vn = ''' + xVN +
    ''' ') = 0 then
    Exit;

  // xLabtype:= '';
  //
  // if pos('s',xSelectItemCodeList)>0 then
  // begin
  // xSelectItemCodeList := ReplaceStr(xSelectItemCodeList,'s','');
  // xLabtype := 's';
  // end;
  //
  // if pos('g',xSelectItemCodeList)>0 then
  // begin
  // xSelectItemCodeList := ReplaceStr(xSelectItemCodeList,'g','');
  // xLabtype  := 'g';
  // end;
  //
  // simain.LogDebug('NEW Algorithm >>> '+xSelectItemCodeList);

  DetailProgCDS := TClientDataSet.Create(nil);

  LabHeadCDS := TClientDataSet.Create(nil);
  LaborderCDS := TClientDataSet.Create(nil);
  LabOrderServiceCDS := TClientDataSet.Create(nil);
  LabSubGroupListCDS := TClientDataSet.Create(nil);
  LabLISTrackCDS := TClientDataSet.Create(nil);
  LabLISCompCDS := TClientDataSet.Create(nil);
  LabItemsCDS := TClientDataSet.Create(nil);
  LabSubGroupCDS := TClientDataSet.Create(nil);
  tc := TClientDataSet.Create(nil);

  LabLISCompCDS.Data := Hosxp_getdataset('select * from lab_lis_company');

  servIDList := GetSQLSubQueryData
    ('select ckup_service_id from ckup_prog_service s ' +
    ' inner join ckup_prog p on s.ckup_prog_id = p.ckup_prog_id ' +
    ' where p.ckup_prog_icode = ''' + xProgramICode + ''' ');

  fsplitDetail := GetSQLData('select ckup_split_detail from ckup_prog ' +
    ' where ckup_prog_icode = ''' + xProgramICode +
    ''' and ckup_prog_active = ''Y'' ') = 'Y';

  if Length(xSelectItemCodeList) > 0 then
    sql := ' and d.ckup_prog_detail_items_code in (' +
      xSelectItemCodeList + ') '
  else
    sql := '';

  if Length(xSelectDetailIdList) > 0 then
    sqlz := ' and d.ckup_prog_detail_id in (' + xSelectDetailIdList + ') '
  else
    sqlz := '';

  // if xLabtype = '' then
  // begin
  DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
    ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
    ' where trim(p.ckup_prog_icode) = ''' + xProgramICode + ''' ' +
    ' and d.ckup_service_id in (' + servIDList + ') ' +
    ' and d.ckup_prog_detail_type_id in (2,3) ' + sql + sqlz +
    ' and p.ckup_prog_active = ''Y'' ' +
    ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

  // end else if xLabtype = 's' then
  // begin
  // DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
  // ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  // ' where trim(p.ckup_prog_icode) = ''' + xProgramICode + ''' '+
  // ' and d.ckup_service_id in ('+servIDList+') '+
  // ' and d.ckup_prog_detail_type_id in (2) '+  sql +
  // ' and p.ckup_prog_active = ''Y'' '+
  // ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');
  //
  //
  // end else if xLabtype = 'g' then
  // begin
  // DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
  // ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  // ' where trim(p.ckup_prog_icode) = ''' + xProgramICode + ''' '+
  // ' and d.ckup_service_id in ('+servIDList+') '+
  // ' and d.ckup_prog_detail_type_id in (3) '+  sql +
  // ' and p.ckup_prog_active = ''Y'' '+
  // ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');
  // end;

  SiMain.LogDebug('error : = ' + DetailProgCDS.FieldByName('ckup_prog_id')
    .AsString);
  splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
    ' where ckup_prog_id = ''' + VarToStrDef(DetailProgCDS.FieldByName
    ('ckup_prog_id').AsString, '0') + ''' ') = 'Y';

  SiMain.LogWarning('CHECKUP : Add lab order : ' + xVN);

  aHN := VarToStr(GetSQLData('select hn from ovst where vn = ''' + xVN
    + ''' '));

  if DetailProgCDS.RecordCount > 0 then
  begin

    orderDate := GetSQLData('select vstdate from ovst where vn = ''' +
      xVN + ''' ');
    OrderTime := GetSQLData('select vsttime from ovst where vn = ''' +
      xVN + ''' ');

    doctorCode := fckupDoctorCode;
    glab := '';
    reCheck := true;
    repeat

      try
        // LabHeadCDS.Data := Hosxp_getdataset('select * from lab_head ' +
        // ' where vn = ''' + xVN + ''' and form_name = ''' + xLabFormName + ''' ');

        LabHeadCDS.Data := Hosxp_getdataset('select * from lab_head ' +
          ' where 0>1 ');

        if LabHeadCDS.RecordCount = 0 then
        begin
          orderNumber := 0;
          try
            orderNumber :=
              GetSQLData
              ('select case when v.ckup_pre_lab_order_number is null then ' +
              '  0 else v.ckup_pre_lab_order_number end ' + ' from ckup_ovst o '
              + ' inner join ckup_pre_visit v on o.ckup_ovst_id = v.ckup_ovst_id '
              + ' where o.vn = ''' + xVN + ''' ');
            // +
            // ' and v.ckup_pre_lab_order_number not in ('+
            // '   select lab_order_number from lab_head '+
            // '   where vn = '''+xVN+''' )');

            glab := ' pre visit';
          except
            orderNumber := 0;
          end;

          if GetSQLData('select count(*) from lab_head ' +
            ' where lab_order_number =' + IntToStr(orderNumber)) > 0 then
            orderNumber := 0;

          if orderNumber = 0 then
          begin
            repeat
              orderNumber := hosxpdmu.GetSerialNumber('lab_order_number');
            until GetSQLData('select count(*) from lab_head ' +
              ' where lab_order_number =' + IntToStr(orderNumber)) = 0;
            glab := ' new gen ';
          end;

        end
        else
          orderNumber := LabHeadCDS.FieldByName('lab_order_number').AsInteger;

        SiMain.LogWarning('CHECKUP : Get lab_order_number :' + glab);

        LabLISTrackCDS.Data :=
          Hosxp_getdataset('select * from lab_lis_track where 1<0 ');

        LabOrderServiceCDS.Data :=
          Hosxp_getdataset('select * from lab_order_service ' +
          ' where lab_order_number =' + IntToStr(orderNumber));

        LaborderCDS.Data := Hosxp_getdataset('select * from lab_order ' +
          ' where lab_order_number =' + IntToStr(orderNumber));

        SiMain.LogWarning('CHECKUP : select table Lab :');

        labForm := 'CHECKUP';
        if LabHeadCDS.RecordCount = 0 then
        begin
          LabHeadCDS.Append;
          LabHeadCDS.FieldByName('lab_order_number').AsInteger := orderNumber;
          LabHeadCDS.FieldByName('doctor_code').AsString := doctorCode;
          LabHeadCDS.FieldByName('vn').AsString := xVN;
          LabHeadCDS.FieldByName('hn').AsString := aHN;
          LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
          LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
          LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
          LabHeadCDS.FieldByName('form_name').AsString := xLabFormName;
          LabHeadCDS.FieldByName('department').AsString := 'OPD';
          // ลงตาราง labHead
          LabHeadCDS.FieldByName('order_staff').AsString :=
            VarToStr(GetSQLData
            ('select loginname from opduser where doctorcode = ''' +
            fdoctor_code + ''' '));
          LabHeadCDS.FieldByName('order_computer_name').AsString :=
            ComputerName;
          LabHeadCDS.FieldByName('order_department').AsString :=
            FDepartmentCode;

          trackList := '';
          LabLISCompCDS.First;
          while not LabLISCompCDS.eof do
          begin

            LabLISTrackCDS.Append;
            repeat
              trackID := hosxpdmu.GetSerialNumber('lab_lis_track_id');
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
              EncryptTextWithKey(IntToStr(orderNumber), IntToStr(trackID) + ':'
              + fhospitalcode);
            LabLISTrackCDS.FieldByName('lab_lis_track_type').AsString :=
              EncryptTextWithKey('ORDER-ENTRY', IntToStr(trackID) + ':' +
              fhospitalcode);
            LabLISTrackCDS.FieldByName('gateway_flag').AsInteger := 0;
            LabLISTrackCDS.FieldByName('lab_lis_company_id').AsInteger :=
              LabLISCompCDS.FieldByName('lab_lis_company_id').AsInteger;
            LabLISTrackCDS.Post;

            LabLISCompCDS.Next;
          end;

        end
        else
        begin
          LabHeadCDS.Edit;

          LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
          LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
        end;

        LabHeadCDS.FieldByName('hospital_department_id').AsString :=
          IntToStr(fhospDepID);

        // simain.logWarning('CHECKUP : Add order ');
        xi := 0;
        labSubGroupList := '';
        DetailProgCDS.First;
        while not DetailProgCDS.eof do
        begin
          inc(xi);
          SiMain.LogWarning('CHECKUP : Add order ' + DetailProgCDS.FieldByName
            ('ckup_prog_detail_items_code').AsString + ' : ' + IntToStr(xi));

          if DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
            .isnull then
          begin
            DetailProgCDS.Next;
            Continue;
          end;

          if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
            .AsInteger = 2 then
          begin
            if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit '
              + ' where ckup_lab_exit_hn = ''' + aHN + ''' ' +
              ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
              db_datetime) + ''' ' + ' and ckup_lab_exit_lab = ''' +
              VarToStrDef(DetailProgCDS.FieldByName
              ('ckup_prog_detail_items_code').AsString, '0') + ''' ') > 0 then
            begin
              DetailProgCDS.Next;
              Continue;
            end;
          end;

          /// lab order service
          LabOrderServiceCDS.First;
          if not LabOrderServiceCDS.Locate('lab_code',
            DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
            .AsInteger, []) then
          begin
            repeat
              orderServiceID := hosxpdmu.GetSerialNumber
                ('lab_order_service_id');
            until GetSQLData('select count(*) from lab_order_service ' +
              ' where lab_order_service_id = ''' + IntToStr(orderServiceID) +
              ''' ') = 0;

            SiMain.LogWarning('CHECKUP : Gen lab_order_service :' +
              IntToStr(orderServiceID));

            LabOrderServiceCDS.Append;
            LabOrderServiceCDS.FieldByName('lab_order_service_id').AsInteger :=
              orderServiceID;
            LabOrderServiceCDS.FieldByName('lab_order_number').AsInteger :=
              orderNumber;

            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 3 then
            begin
              LabSubGroupCDS.Data :=
                Hosxp_getdataset('select * from lab_items_sub_group ' +
                ' where lab_items_sub_group_code = ' + DetailProgCDS.FieldByName
                ('ckup_prog_detail_items_code').AsString);

              LabOrderServiceCDS.FieldByName('lab_order_type').AsString :=
                'PROFILE';
              try
                LabOrderServiceCDS.FieldByName('price').AsFloat :=
                  LabSubGroupCDS.FieldByName('group_price').AsFloat;
              except
              end;

              LabOrderServiceCDS.FieldByName('lab_code').AsInteger :=
                LabSubGroupCDS.FieldByName('lab_items_sub_group_code')
                .AsInteger;
              LabOrderServiceCDS.FieldByName('lab_name').AsString :=
                LabSubGroupCDS.FieldByName('lab_items_sub_group_name').AsString;
              LabOrderServiceCDS.FieldByName('icode').AsString :=
                LabSubGroupCDS.FieldByName('group_icode').AsString;

              LabOrderServiceCDS.FieldByName('specimen_code').AsString :=
                LabSubGroupCDS.FieldByName('specimen_code').AsString;

              if labSubGroupList = '' then
                labSubGroupList := LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsString
              else
                labSubGroupList := labSubGroupList + ',' +
                  LabSubGroupCDS.FieldByName
                  ('lab_items_sub_group_code').AsString;

            end
            else if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 2 then
            begin
              LabItemsCDS.Data :=
                Hosxp_getdataset
                ('select *  from lab_items where lab_items_code =' +
                VarToStrDef(DetailProgCDS.FieldByName
                ('ckup_prog_detail_items_code').AsString, '0'));

              LabOrderServiceCDS.FieldByName('lab_order_type').AsString
                := 'ITEM';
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
              LabOrderServiceCDS.FieldByName('specimen_code').AsInteger :=
                LabItemsCDS.FieldByName('specimen_code').AsInteger;
            end;

            LabOrderServiceCDS.FieldByName('vn').AsString := xVN;

            LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

            if (not fsplitDetail) then
            begin
              repeat
                if (not fsplitDetail) then
                  LabOrderServiceCDS.FieldByName('opi_guid').AsString :=
                    VarToStr(GetSQLData('select hos_guid from opitemrece ' +
                    ' where vn = ''' + xVN + ''' and icode = ''' +
                    xProgramICode + ''' '))
                else if (FsaleLab) then
                  LabOrderServiceCDS.FieldByName('opi_guid').AsString :=
                    VarToStr(GetSQLData('select hos_guid from opitemrece ' +
                    ' where vn = ''' + xVN + ''' and icode = ''' + xProgramICode
                    + ''' '));
              until GetSQLData('select count(hos_guid) from opitemrece ' +
                ' where vn = ''' + FVN + ''' and icode = ''' + xProgramICode +
                ''' ') > 0;
            end;

            LabOrderServiceCDS.Post;
          end;

          SiMain.LogWarning('CHECKUP : Add Lab order service : ' +
            LabOrderServiceCDS.FieldByName('lab_name').AsString);

          if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
            .AsInteger = 3 then
          begin
            xcode := '';

            if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit '
              + ' where ckup_lab_exit_hn = ''' + aHN + ''' ' +
              ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
              db_datetime) + ''' ') > 0 then
              xcode := GetSQLSubQueryData
                (' select ckup_lab_exit_lab from ckup_lab_exit ' +
                ' where ckup_lab_exit_hn = ''' + aHN + ''' ' +
                ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
                db_datetime) + ''' ');

            if xcode <> '' then
              LabSubGroupListCDS.Data :=
                Hosxp_getdataset
                (' select g.*,i.lab_items_name, i.lab_items_normal_value ' +
                ' from lab_items_sub_group_list g ' +
                ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
                + ' where g.lab_items_sub_group_code = ''' +
                LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString
                + ''' ' + ' and g.lab_items_code not in (' + xcode + ') ' +
                ' order by g.lab_items_code ')
            else
              LabSubGroupListCDS.Data :=
                Hosxp_getdataset
                ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
                ' from lab_items_sub_group_list g ' +
                ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
                + ' where g.lab_items_sub_group_code = ''' +
                VarToStrDef(LabSubGroupCDS.FieldByName
                ('lab_items_sub_group_code').AsString, '0') + ''' ' +
                ' order by g.lab_items_code ');

            LabSubGroupListCDS.First;
            while not LabSubGroupListCDS.eof do
            begin
              LaborderCDS.First;
              if not LaborderCDS.Locate('lab_items_code',
                LabSubGroupListCDS.FieldByName('lab_items_code')
                .AsInteger, []) then
              begin
                LaborderCDS.Append;
                LaborderCDS.FieldByName('lab_order_number').AsInteger :=
                  orderNumber;
                LaborderCDS.FieldByName('lab_items_code').AsInteger :=
                  LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
                LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
                  LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
                LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString
                  := LabSubGroupListCDS.FieldByName
                  ('lab_items_normal_value').AsString;
                LaborderCDS.FieldByName('confirm').AsString := 'N';
                LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger :=
                  LabSubGroupCDS.FieldByName('lab_items_sub_group_code')
                  .AsInteger;
                LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
                LaborderCDS.FieldByName('order_type').AsString := 'A';
                LaborderCDS.Post;
              end;

              LabSubGroupListCDS.Next;
            end;

          end
          else
          begin
            LaborderCDS.First;
            if not LaborderCDS.Locate('lab_items_code',
              LabItemsCDS.FieldByName('lab_items_code').AsInteger, []) then
            begin
              LaborderCDS.Append;
              LaborderCDS.FieldByName('lab_order_number').AsInteger :=
                orderNumber;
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

        SiMain.LogWarning('CHECKUP : LAB order Post >>> vn = ' + xVN +
          ' items count : ' + IntToStr(LaborderCDS.RecordCount));

        // if LaborderCDS.RecordCount = 0 then
        // Exit;

        // repeat
        // Sleep(100);
        // until getsqldata('select count(*) from ckup_ovst '+
        // ' where vn = '''+xVN+''' '+
        // ' and ckup_prog_id = ''0'+DetailProgCDS.FieldByName('ckup_prog_id').AsString+''' ') = 0;

        tc.Data := Hosxp_getdataset('select * from ckup_ovst ' +
          ' where vn = ''' + xVN + ''' ' + ' and ckup_prog_id = ''0' +
          DetailProgCDS.FieldByName('ckup_prog_id').AsString + ''' ');
        if tc.RecordCount > 0 then
        begin
          tc.Edit;
          tc.FieldByName('lab_order_number').AsVariant := orderNumber;
          tc.Post;
        end;

        if tc.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta_log(tc, 'select * from ckup_ovst ' +
            ' where vn = ''' + xVN + ''' ', '', '', '');
          tc.MergeChangeLog;
        end;

      except
        on E: Exception do
        begin
          reCheck := false;
          LogMessage('CHECKUP : Error LAB order >>> vn = ' + xVN + ' : ' +
            E.Message);
          Application.ProcessMessages;
        end;
      end;

    until reCheck;

    if LabHeadCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from lab_head ' +
        ' where lab_order_number = ' + IntToStr(orderNumber), '', '', '');
    end;

    if LabOrderServiceCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabOrderServiceCDS,
        'select * from lab_order_service ' + ' where lab_order_number =' +
        IntToStr(orderNumber), '', '', '');

    end;

    if LaborderCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LaborderCDS, 'select * from lab_order ' +
        ' where lab_order_number = ' + IntToStr(orderNumber), '', '', '');

    end;

    if LabLISTrackCDS.ChangeCount > 0 then
      HOSxP_UpdateDelta_log(LabLISTrackCDS,
        'select * from lab_lis_track where lab_lis_track_id in (' + trackList +
        ') ', '', '', '');

  end;

  if fsplitDetail and (GetSQLData('select ckup_receive_charge from ckup_prog ' +
    ' where ckup_prog_id =' + DetailProgCDS.FieldByName('ckup_prog_id')
    .AsString) <> 'Y') then
  begin
    ExecuteRTTIFunction
      ('HOSxPLabOrderReceiveConfirmFormUnit.THOSxPLabOrderReceiveConfirmForm',
      'DoStartCheckLabServiceGUIDThread', [orderNumber]);
    SiMain.LogWarning('Checkup Thread CheckService Lab : ' +
      IntToStr(orderNumber));
  end;

  tc.Free;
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

procedure TConfirmOpenVisit.NewPreLabOrder(xpreOrderNumber: integer;
  xHN, xLabIcode, xLabFormName: string);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm: boolean;
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabSubGroupCDS, LabSubGroupListCDS,
    LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: TDatetime;
  labExitCDS: TClientDataSet;
  xcode, trackList: string;
  reCheck: boolean;

  glab, servIDList,xProgID: string;
  xi: integer;
  aHN: string;
begin
  SiMain.LogWarning('CHECKUP : Thread Pre LAB ORDER NEW Algorithm >>> ');
  DetailProgCDS := TClientDataSet.Create(nil);

  LabHeadCDS := TClientDataSet.Create(nil);
  LaborderCDS := TClientDataSet.Create(nil);
  LabOrderServiceCDS := TClientDataSet.Create(nil);
  LabSubGroupListCDS := TClientDataSet.Create(nil);

  LabItemsCDS := TClientDataSet.Create(nil);
  LabSubGroupCDS := TClientDataSet.Create(nil);

  SiMain.LogWarning('LabIcode ==> ' + xLabIcode);
  if xLabIcode='' then xLabIcode:= '0';


  splitLabForm := GetSQLStringData('select ckup_split_lab_form ' + ' from ckup_prog '
    + ' where trim(ckup_prog_icode) = ''' + xLabIcode + '''  ') = 'Y';

  servIDList := GetSQLSubQueryData
    ('select s.ckup_service_id from ckup_prog_service s ' +
    ' inner join ckup_prog p on s.ckup_prog_id = p.ckup_prog_id ' +
    ' where p.ckup_prog_icode = ''' + xLabIcode + ''' ');



  try

  xProgID:=  vartostrdef(GetSQLData('select ckup_prog_id  from ckup_prog ' +
    ' where trim(ckup_prog_icode) = ''' + xLabIcode + '''  '),'0');
  except on E: Exception do
  SiMain.LogError('TConfirmOpenVisit.NewPreLabOrder get ckup_prog_id error='+e.Message);
  end;
  


  if splitLabForm then
  begin

    if GetSQLData('select ckup_split_lab_option from ckup_prog ' +
      ' where ckup_prog_id = ''' + xProgID+ ''' ') = 'DEP' then
    begin
      DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
        ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
        ' where p.ckup_prog_id = ' +xProgID+ ' ' +
        ' and d.ckup_prog_detail_type_id in (2,3) ' +
        ' and d.ckup_service_id in (' +
        '   select s.ckup_service_id from ckup_room_service s ' +
        '   inner join kskdepartment k on trim(s.depcode) = trim(k.depcode) ' +
        '   where trim(k.department) = ''' + ReplaceStr(xLabFormName,
        'CHECKUP-', '') + '''  ) ' + ' order by d.ckup_prog_detail_type_id,' +
        ' d.ckup_prog_detail_items_code desc ');
    end
    else
    begin
      DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
        ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
        ' where p.ckup_prog_id = ' + xProgID + ' ' +
        ' and d.ckup_prog_detail_type_id in (2,3) ' +
        ' and d.ckup_service_id in ( ' +
        '   select ckup_service_id from ckup_service ' +
        '   where trim(ckup_service_name) = ''' + ReplaceStr(xLabFormName,
        'CHECKUP-', '') + ''' ' + '    )  ');
    end;

  end
  else
    DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
      ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
      ' where trim(p.ckup_prog_icode) = ''' + xLabIcode + ''' ' +
      ' and d.ckup_service_id in (' + servIDList + ') ' +
      ' and d.ckup_prog_detail_type_id in (2,3) ' +
      ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');


  // if splitLabForm then
  // begin
  // labForm := 'CHECKUP-' +
  // vartostr(GetSQLData('select kd.department from ' +
  // ' ckup_room_service rs ' +
  // ' left outer join ckup_prog_service ps on rs.ckup_service_id = ps.ckup_service_id '+
  // ' left outer join kskdepartment kd on trim(rs.depcode) = trim(kd.depcode) ' +
  // ' where ps.ckup_service_id = ''' +
  // inttostr(DetailProgCDS.FieldByName('ckup_service_id').AsInteger) +''' ' +
  // ' and ps.ckup_prog_id = ''' +
  // inttostr(DetailProgCDS.FieldByName('ckup_prog_id').AsInteger) +
  // ''' ')); { แยกตามห้อง }
  // end
  // else

  labForm := xLabFormName;

  SiMain.LogWarning('CHECKUP : Add Pre lab order : ');
  if DetailProgCDS.RecordCount > 0 then
  begin
    orderDate := db_datetime;
    OrderTime := db_datetime;

    doctorCode := fckupDoctorCode;
    glab := '';
    reCheck := true;
    // repeat

    try
      LabHeadCDS.Data := Hosxp_getdataset('select * from ckup_pre_lab_head ' +
        ' where ckup_pre_lab_order_number = ' + IntToStr(xpreOrderNumber) +
        ' and form_name = ''' + labForm + ''' ');

      LabOrderServiceCDS.Data :=
        Hosxp_getdataset('select * from ckup_pre_lab_order_service ' +
        ' where ckup_pre_lab_order_number =' + IntToStr(xpreOrderNumber));

      LaborderCDS.Data := Hosxp_getdataset('select * from ckup_pre_lab_order ' +
        ' where ckup_pre_lab_order_number =' + IntToStr(xpreOrderNumber));

      SiMain.LogWarning('CHECKUP : select table Pre Lab :');

      aHN := FHN;
      // VarToStr(getsqldata('select patient_hn from ckup_pre_visit '+
      // ' where ckup_pre_lab_order_number = '''+inttostr(xpreOrderNumber)+''' '));

      if LabHeadCDS.RecordCount = 0 then
      begin
        LabHeadCDS.Append;
        LabHeadCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
          xpreOrderNumber;
        LabHeadCDS.FieldByName('doctor_code').AsString := doctorCode;

        LabHeadCDS.FieldByName('hn').AsString := aHN;
        LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
        LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
        LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
        LabHeadCDS.FieldByName('form_name').AsString := xLabFormName;
        LabHeadCDS.FieldByName('department').AsString := 'OPD';
        LabHeadCDS.FieldByName('order_computer_name').AsString := ComputerName;
        LabHeadCDS.FieldByName('order_department').AsString := FDepartmentCode;

      end
      else
      begin
        LabHeadCDS.Edit;

        LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
        LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      end;

      LabHeadCDS.FieldByName('hospital_department_id').AsString :=
        IntToStr(fhospDepID);

      // simain.logWarning('CHECKUP : Add order ');
      xi := 0;
      labSubGroupList := '';
      DetailProgCDS.First;
      while not DetailProgCDS.eof do
      begin
        inc(xi);
        SiMain.LogWarning('CHECKUP : Add order ' + DetailProgCDS.FieldByName
          ('ckup_prog_detail_items_code').AsString + ' : ' + IntToStr(xi));

        if DetailProgCDS.FieldByName('ckup_prog_detail_items_code').isnull then
        begin
          DetailProgCDS.Next;
          Continue;
        end;

        if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
          .AsInteger = 2 then
        begin
          if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
            ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
            ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
            db_datetime) + ''' ' + ' and ckup_lab_exit_lab = ''' +
            DetailProgCDS.FieldByName('ckup_prog_detail_items_code').AsString +
            ''' ') > 0 then
          begin
            DetailProgCDS.Next;
            Continue;
          end;
        end;

        /// lab order service
        LabOrderServiceCDS.First;
        if not LabOrderServiceCDS.Locate('icode',
          DetailProgCDS.FieldByName('nondrug_icode').AsString, []) then
        begin
          repeat
            orderServiceID := hosxpdmu.GetSerialNumber
              ('ckup_pre_lab_order_service_id');
          until GetSQLData('select count(*) from ckup_pre_lab_order_service ' +
            ' where ckup_pre_lab_order_service_id = ''' +
            IntToStr(orderServiceID) + ''' ') = 0;
          LabOrderServiceCDS.Append;
          LabOrderServiceCDS.FieldByName('ckup_pre_lab_order_service_id')
            .AsInteger := orderServiceID;
          LabOrderServiceCDS.FieldByName('ckup_pre_lab_order_number').AsInteger
            := xpreOrderNumber;
        end
        else
        begin
          orderServiceID := LabOrderServiceCDS.FieldByName
            ('ckup_pre_lab_order_service_id').AsInteger;
          LabOrderServiceCDS.Edit;
        end;

        SiMain.LogWarning('CHECKUP : Gen lab_order_service :' +
          IntToStr(orderServiceID));

        if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
          .AsInteger = 3 then
        begin
          LabSubGroupCDS.Data :=
            Hosxp_getdataset('select * from lab_items_sub_group ' +
            ' where lab_items_sub_group_code = ' + DetailProgCDS.FieldByName
            ('ckup_prog_detail_items_code').AsString);

          LabOrderServiceCDS.FieldByName('lab_order_type').AsString :=
            'PROFILE';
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
            labSubGroupList := labSubGroupList + ',' +
              LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString;
        end
        else
        begin
          LabItemsCDS.Data :=
            Hosxp_getdataset('select *  from lab_items where lab_items_code =' +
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

        LabOrderServiceCDS.FieldByName('department').AsString := 'OPD';

        LabOrderServiceCDS.Post;

        SiMain.LogWarning('CHECKUP : Add pre Lab order service : ' +
          LabOrderServiceCDS.FieldByName('lab_name').AsString);

        if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
          .AsInteger = 3 then
        begin
          xcode := '';

          if GetSQLData(' select count(ckup_lab_exit_lab) from ckup_lab_exit ' +
            ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
            ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
            db_datetime) + ''' ') > 0 then
            xcode := GetSQLSubQueryData
              (' select ckup_lab_exit_lab from ckup_lab_exit ' +
              ' where ckup_lab_exit_hn = ''' + xHN + ''' ' +
              ' and ckup_lab_exit_order_year = ''' + FormatDateTime('yyyy',
              db_datetime) + ''' ');

          if xcode <> '' then
            LabSubGroupListCDS.Data :=
              Hosxp_getdataset
              (' select g.*,i.lab_items_name, i.lab_items_normal_value ' +
              ' from lab_items_sub_group_list g ' +
              ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
              + ' where g.lab_items_sub_group_code = ''' +
              LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
              ''' ' + ' and g.lab_items_code not in (' + xcode + ') ' +
              ' order by g.lab_items_code ')
          else
            LabSubGroupListCDS.Data :=
              Hosxp_getdataset
              ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
              ' from lab_items_sub_group_list g ' +
              ' inner join lab_items i on g.lab_items_code = i.lab_items_code '
              + ' where g.lab_items_sub_group_code = ''' +
              LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsString +
              ''' ' + ' order by g.lab_items_code ');

          LabSubGroupListCDS.First;
          while not LabSubGroupListCDS.eof do
          begin
            // 'vn;order_no', vararrayof([CurrentVN,
            // OrderCDS.fieldbyname('OrderID').asinteger])   examp param locat
            LaborderCDS.First;
            if not LaborderCDS.Locate
              ('ckup_pre_lab_order_number;lab_items_code',
              vararrayof([xpreOrderNumber,
              LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger]
              ), []) then
            begin
              LaborderCDS.Append;
              LaborderCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
                xpreOrderNumber;
              LaborderCDS.FieldByName('lab_items_code').AsInteger :=
                LabSubGroupListCDS.FieldByName('lab_items_code').AsInteger;
            end
            else
              LaborderCDS.Edit;

            LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
              LabSubGroupListCDS.FieldByName('lab_items_name').AsString;
            LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
              LabSubGroupListCDS.FieldByName('lab_items_normal_value').AsString;
            LaborderCDS.FieldByName('confirm').AsString := 'N';
            LaborderCDS.FieldByName('lab_items_sub_group_code').AsInteger :=
              LabSubGroupCDS.FieldByName('lab_items_sub_group_code').AsInteger;
            // LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
            LaborderCDS.FieldByName('order_type').AsString := 'A';
            LaborderCDS.Post;

            LabSubGroupListCDS.Next;
          end;

        end
        else
        begin
          LaborderCDS.First;
          if not LaborderCDS.Locate('ckup_pre_lab_order_number;lab_items_code',
            vararrayof([xpreOrderNumber,
            LabItemsCDS.FieldByName('lab_items_code').AsInteger]), []) then
          begin
            LaborderCDS.Append;
            LaborderCDS.FieldByName('ckup_pre_lab_order_number').AsInteger :=
              xpreOrderNumber;
            LaborderCDS.FieldByName('lab_items_code').AsInteger :=
              LabItemsCDS.FieldByName('lab_items_code').AsInteger;
          end
          else
            LaborderCDS.Edit;

          LaborderCDS.FieldByName('lab_items_name_ref').AsString :=
            LabItemsCDS.FieldByName('lab_items_name').AsString;
          LaborderCDS.FieldByName('lab_items_normal_value_ref').AsString :=
            LabItemsCDS.FieldByName('lab_items_normal_value').AsString;
          LaborderCDS.FieldByName('confirm').AsString := 'N';
          // LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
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

      SiMain.LogWarning('CHECKUP : Pre LAB order Post >>> ' + ' items count : '
        + IntToStr(LaborderCDS.RecordCount));

      // if LaborderCDS.RecordCount = 0 then
      // Exit;

    except
      on E: Exception do
      begin
        reCheck := false;
        LogMessage('CHECKUP : Error Pre LAB order >>> ' + ' : ' + E.Message);
        Application.ProcessMessages;
      end;
    end;

    // until reCheck;

    if LabHeadCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabHeadCDS, 'select * from ckup_pre_lab_head ' +
        ' where ckup_pre_lab_order_number = ' + IntToStr(xpreOrderNumber),
        '', '', '');
    end;

    if LabOrderServiceCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LabOrderServiceCDS,
        'select * from ckup_pre_lab_order_service ' +
        ' where ckup_pre_lab_order_number =' + IntToStr(xpreOrderNumber),
        '', '', '');

    end;

    if LaborderCDS.ChangeCount > 0 then
    begin
      HOSxP_UpdateDelta_log(LaborderCDS, 'select * from ckup_pre_lab_order ' +
        ' where ckup_pre_lab_order_number = ' + IntToStr(xpreOrderNumber),
        '', '', '');

    end;

  end;

  LabHeadCDS.Free;
  LaborderCDS.Free;
  LabOrderServiceCDS.Free;
  LabSubGroupListCDS.Free;

  LabItemsCDS.Free;
  LabSubGroupCDS.Free;
  DetailProgCDS.Free;

end;

procedure TConfirmOpenVisit.PreLabOrder(xpreOrderNumber: integer;
  xHN, xLabIcode, xLabFormName: string);
var
  LabGroup: boolean;
  doctorCode, labCode, labSubGroupList: string;
  orderNumber, orderServiceID, trackID: integer;
  LabHeadCDS, LaborderCDS, LabItemsCDS, LabLISTrackCDS, LabLISCompCDS,
    LabSubGroupCDS, LabSubGroupListCDS, LabOrderServiceCDS: TClientDataSet;
  orderDate, OrderTime: TDatetime;
  aHN: string;
begin
  try
    xLabIcode := trim(xLabIcode);
    LabSubGroupCDS := TClientDataSet.Create(nil);
    LabItemsCDS := TClientDataSet.Create(nil);

    LabSubGroupCDS.Data := Hosxp_getdataset
      ('select *  from lab_items_sub_group where trim(group_icode) = ''' +
      xLabIcode + ''' ');
    LabItemsCDS.Data := Hosxp_getdataset
      ('select *  from lab_items where trim(icode) = ''' + xLabIcode + ''' ');

    if xLabFormName = '' then
      xLabFormName := 'CHECKUP';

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

    LabLISCompCDS.Data := Hosxp_getdataset('select * from lab_lis_company');

    try
      orderDate := GetSQLData
        ('select ckup_pre_visit_vstdate from ckup_pre_visit ' +
        ' where ckup_pre_lab_order_number = ''' +
        IntToStr(xpreOrderNumber) + '''');
    except
    end;

    try
      OrderTime := GetSQLData
        ('select ckup_pre_visit_vsttime from ckup_pre_visit ' +
        ' where ckup_pre_lab_order_number = ''' +
        IntToStr(xpreOrderNumber) + '''');
    except
    end;

    doctorCode := fckupDoctorCode;
    orderNumber := xpreOrderNumber;

    LabHeadCDS.Data := Hosxp_getdataset('select * from ckup_pre_lab_head ' +
      ' where ckup_pre_lab_order_number = ''' + IntToStr(xpreOrderNumber) +
      ''' ' + ' and form_name = ''' + xLabFormName + ''' ');

    aHN := VarToStr(GetSQLData('select hn from ckup_pre_visit ' +
      ' where ckup_pre_lab_order_number = ''' + IntToStr(xpreOrderNumber)
      + ''' '));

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
      LabHeadCDS.FieldByName('hn').AsString := aHN;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
      LabHeadCDS.FieldByName('confirm_report').AsString := 'N';
      LabHeadCDS.FieldByName('form_name').AsString := xLabFormName;
      LabHeadCDS.FieldByName('department').AsString := 'OPD';
      LabHeadCDS.FieldByName('order_computer_name').AsString := fcomputername;
      LabHeadCDS.FieldByName('order_department').AsString := FDepartmentCode;

    end
    else
    begin
      LabHeadCDS.Edit;
      orderNumber := LabHeadCDS.FieldByName('ckup_pre_lab_order_number')
        .AsInteger;
      LabHeadCDS.FieldByName('order_date').AsDateTime := orderDate;
      LabHeadCDS.FieldByName('order_time').AsDateTime := OrderTime;
    end;

    LabHeadCDS.FieldByName('hospital_department_id').AsInteger := fhospDepID;
    LabOrderServiceCDS.Data :=
      Hosxp_getdataset('select * from ckup_pre_lab_order_service ' +
      ' where ckup_pre_lab_order_number =''' + IntToStr(orderNumber) + ''' ' +
      ' and trim(icode) = ''' + xLabIcode + ''' ');

    if LabOrderServiceCDS.RecordCount = 0 then
    begin
      repeat
        orderServiceID := hosxpdmu.GetSerialNumber
          ('ckup_pre_lab_order_service_id');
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
      LabOrderServiceCDS.FieldByName('icode').AsString := xLabIcode;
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
        Hosxp_getdataset
        ('select g.*,i.lab_items_name, i.lab_items_normal_value ' +
        ' from lab_items_sub_group_list g ' +
        ' inner join lab_items i on g.lab_items_code = i.lab_items_code ' +
        ' where g.lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString +
        ''' order by g.lab_items_code ');

      LaborderCDS.Data := Hosxp_getdataset('select * from ckup_pre_lab_order ' +
        ' where ckup_pre_lab_order_number = ''' + IntToStr(orderNumber) + ''' '
        + ' and lab_items_sub_group_code = ''' + LabSubGroupCDS.FieldByName
        ('lab_items_sub_group_code').AsString + ''' ');

      if LaborderCDS.RecordCount = 0 then
      begin
        LabSubGroupListCDS.First;
        while not LabSubGroupListCDS.eof do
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
          // LaborderCDS.FieldByName('staff_lock_result').AsString := 'N';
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
      LaborderCDS.Data := Hosxp_getdataset('select * from ckup_pre_lab_order ' +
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

procedure TConfirmOpenVisit.Execute;
var
  xstl: TStringList;
begin

  try
    // inherited Create();

    SiMain.LogWarning('Checkup : TConfirmOpenVisit.Execute ');

    SiMain.LogWarning('Checkup : TConfirmOpenVisit.xray = '+boolean2char(FOrderXray));
    SiMain.LogWarning('Checkup : TConfirmOpenVisit.lab = '+boolean2char(FOrderLab));
    self.InitConnection;
    LogMessageTxt := TStringList.Create;

    if FThreadStatus in [tsLabXray, tsVisitCkup, tsLab, tsXray] then
    begin
      Synchronize( procedure begin if Assigned(FEndOpenVisit)
      then FEndOpenVisit(false, FHN); end);
    end;

    try
//      if (FOrderLab and FOrderXray) then
//      begin
//
//             simain.LogConditional(true,'execute lab and xray =>>>>>>');
//            ProgramLabXrayOrder(FVN, FHN, FProgICode, FOrderLab, FOrderXray,
//              FsaleLab, FsaleXray);
//      end;


      case FThreadStatus of
        tsLabXray:
          begin
            SiMain.LogWarning
              ('Checkup :TConfirmOpenVisit>>ProgramLabXrayOrder');
            ProgramLabXrayOrder(FVN, FHN, FProgICode, FOrderLab, FOrderXray,
              FsaleLab, FsaleXray);
          end;
        tsLab:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>FselectItemsCode');
            NewLabOrder(FVN, FHN, FLabFormName, FProgICode, FselectItemsCode,
              FselectDetailId);

            // if getsqldata('select count(*) from lab_head '+
            // ' where vn = '''+FVN+''' and form_name = '''+FLabFormName+'''  ') = 0 then
            // begin
            // LogMessage('CHECKUP : Lab not Order');
            // Synchronize(procedure
            // begin
            // if Assigned(FEndLab) then
            // FEndLab(FVN,FHN,FLabFormName,FProgICode)
            // end);
            // end;
          end;
        tsLabSplit:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsLabSplit');
            LabSplitOrder(FProgID, FckupOvstID, FselectItemsCode,
              FselectDetailId);
          end;
        tsXray:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsXray');
            XrayRequest(FVN, FHN, FXrayIcode, fOPIGuid);
          end;
        tsMedStamp:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsMedStamp');
            MedicalStamp(FVN, FVN, FProgID, 'Active');
          end;
        tsVisitCkup:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsVisitCkup');
            ConfirmVisitCheckup(FHN, FVN, FPTType, FProgICode, FServiceID,
              FProjID, FProgID, FPreVisitID);
          end;
        tsAllInOne:
          begin
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsAllInOne');
            ConfirmVisitCheckup(FHN, FVN, FPTType, FProgICode, FServiceID,
              FProjID, FProgID, FPreVisitID);
            MedicalStamp(FVN, FVN, FProgID, 'Active');
            ProgramLabXrayOrder(FVN, FHN, FProgICode, FOrderLab, FOrderXray);

          end;
        tsPreLab:
          begin
            // ProgramPreLabOrder(FLabOrderNumber,FHN,FProgICode,true);
            SiMain.LogWarning('Checkup :TConfirmOpenVisit>>tsPreLab');
            NewPreLabOrder(FLabOrderNumber, FHN, FProgICode, FLabFormName);
          end;

      end;

      // SiMain.LogWarning('Checkup : test Error');
    except
      on E: Exception do
      begin
        LogMessage(E.Message);
        raise Exception.Create('CHECKUP : ' + E.Message);
        // SiMain.LogWarning('Checkup : test Error');
        // Resume;
      end;
    end;
    SiMain.LogWarning('CHECKUP : finally thread ');
    if FThreadStatus in [tsLabXray, tsVisitCkup, tsLab, tsXray] then
    begin
      Synchronize( procedure begin if Assigned(FEndOpenVisit)
      then FEndOpenVisit(true, FHN); end);
    end;

  finally
    begin

      if LogMessageTxt.Count > 0 then
      begin
        xstl := TStringList.Create;
        if FileExists(ExtractFilePath(ParamStr(0)) + 'checkup_log.txt') then
          xstl.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'checkup_log.txt');
        xstl.Add(LogMessageTxt.Text);
        xstl.SaveToFile(ExtractFilePath(ParamStr(0)) + 'checkup_log.txt');
        xstl.Free;
      end;

      LogMessageTxt.Free;
      self.DestroyConnection;

    end;

  end; // end finally
end;

procedure TConfirmOpenVisit.ProgramLabXrayOrder(xVN, xHN, xProgramICode: string;
  // procedure
  const lab: boolean; const xray: boolean; const SaleLab: boolean;
  const SaleXray: boolean);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm, splitDetail: boolean;
  tc: TClientDataSet;
  gguid, pttypeCode, servIDList, xguidList, strRexguid: string;
  price: double;
  GuidProg: string;
  ckup_prog_use_paidst, paidst: string;
  procedure setPaidst(hosGuid, paidst: string);
  var
    tc: TClientDataSet;
  begin
    SiMain.LogDebug('setPaidst:' + hosGuid);

    tc := TClientDataSet.Create(nil);
    tc.Data := Hosxp_getdataset('select * from opitemrece where hos_guid = ''' +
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
    SiMain.LogWarning(' TConfirmOpenVisit.ProgramLabXrayOrder '); //

    if xProgramICode = '' then
      Exit;

    if GetSQLData('select count(vn) from ovst where vn = ''' + xVN +
      ''' ') = 0 then
      Exit;

    if FckupOvstID > 0 then
    begin
      repeat
        Sleep(100);
      until GetSQLData('select count(*) from ckup_ovst ' + ' where vn = ''' +
        FVN + ''' and  ckup_ovst_id = ' + IntToStr(FckupOvstID)) > 0;
    end;

    xProgramICode := trim(xProgramICode);

    ProgID := GetSQLData('select ckup_prog_id from ckup_prog ' +
      ' where ckup_prog_icode = ''' + xProgramICode + ''' ' +
      ' and ckup_prog_active = ''Y'' ');

    servIDList := GetSQLSubQueryData
      ('select ckup_service_id from ckup_prog_service ' +
      ' where ckup_prog_id =''' + IntToStr(ProgID) + ''' ');

    DetailProgCDS := TClientDataSet.Create(nil);
    DetailProgCDS.Data := Hosxp_getdataset('select d.*, p.ckup_prog_icode ' +
      ' from ckup_prog p ' +
      ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
      ' where p.ckup_prog_id = ''' + IntToStr(ProgID) + ''' ' +
      ' and d.ckup_service_id in (' + servIDList + ') ' +
      ' and p.ckup_prog_active = ''Y''  ' +
      ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

    SiMain.LogWarning('Checkup SQL Package :' + 'select d.*, p.ckup_prog_icode '
      + ' from ckup_prog p ' +
      ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
      ' where p.ckup_prog_id = ''' + IntToStr(ProgID) + ''' ' +
      ' and d.ckup_service_id in (' + servIDList + ') ' +
      ' and p.ckup_prog_active = ''Y''  ' +
      ' order by d.ckup_prog_detail_type_id,' +
      ' d.ckup_prog_detail_items_code desc ');

    splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + DetailProgCDS.FieldByName('ckup_prog_id')
      .AsString + '''  and ckup_prog_active = ''Y'' ') = 'Y';

    splitDetail := GetSQLData('select ckup_split_detail from ckup_prog ' +
      ' where ckup_prog_icode = ''' + xProgramICode +
      '''  and ckup_prog_active = ''Y'' ') = 'Y';

    ckup_prog_use_paidst := GetSQLStringData
      ('select ckup_prog_use_paidst from ckup_prog where ckup_prog_id=' +
      IntToStr(ProgID));
    SiMain.LogDebug('ckup_prog_use_paidst:' + ckup_prog_use_paidst);

    paidst := GetSQLStringData('select paidst from ckup_prog ' +
      ' where ckup_prog_id = ' + IntToStr(ProgID));

    SiMain.LogDebug('ckup_prog>> paidst:' + paidst);

    tc := TClientDataSet.Create(nil);
    if not splitDetail then
    begin
      GuidProg := GetNewGuid;
      SiMain.LogFatal('CHECKUP : No Split Detail opitemrece  : ' + xVN + ' : ' +
        GuidProg);
      if SaleLab then
      begin

        price := StrToIntDef
          (GetSQLData
          ('select case when sum(l.price) is null then 0 else sum(l.price) end nd_price '
          + ' from ckup_prog p ' +
          ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
          ' left outer join nondrugitems l on trim(d.nondrug_icode) = trim(l.icode)  '
          + ' where p.ckup_prog_id = ''' + IntToStr(ProgID) + ''' ' +
          ' and ckup_prog_detail_type_id in (2,3) '), 0);

      end;

      if SaleXray then
      begin
        price := price + StrToIntDef
          (GetSQLData
          ('select case when sum(l.price) is null then 0 else sum(l.price) end nd_price '
          + ' from ckup_prog p ' +
          ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
          ' left outer join nondrugitems l on trim(d.nondrug_icode) = trim(l.icode)  '
          + ' where p.ckup_prog_id = ''' + IntToStr(ProgID) + ''' ' +
          ' and ckup_prog_detail_type_id = 4 '), 0);

      end;

      if price < 0 then
        price := 0;

      Synchronize( procedure begin if Assigned(fCheckServiceOPDFormThread)
      then begin SiMain.LogDebug('fCheckServiceOPDFormThread');

        fCheckServiceOPDFormThread(GuidProg, xVN, xProgramICode, 1,
        price, 'sale');

      end;

      end);

      if ckup_prog_use_paidst = 'Y' then
        setPaidst(GuidProg, paidst)

    end;

    if DetailProgCDS.RecordCount > 0 then
    begin
      SiMain.LogFatal('CHECKUP : Order Package  : ' + xVN);
      if lab then
      begin
        if not splitLabForm then
        begin
          OrderLabThread(xVN, xHN, 'CHECKUP', xProgramICode);

        end
        else
        begin

          OrderLabSplitThread(xVN, xHN, ProgID, FckupOvstID,
            FselectItemsCode, '');

        end;
      end;

      SiMain.LogError(' xguidList go ');
      xguidList := '';
      DetailProgCDS.First;
      while not DetailProgCDS.eof do
      begin

        if xray then
        begin

          if not splitDetail then
          begin
            SiMain.LogDebug('CHECKup : not SplitDetail xray ');
            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 4 then
            begin
              SiMain.LogConditional(true,'devx: 1');
              XrayRequest(xVN, xHN, DetailProgCDS.FieldByName('nondrug_icode')
                .AsString, GuidProg,
                DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
                .AsInteger);

              if xSTATUSxnx = 'Y' then
              begin
                if xguidList = '' then
                  xguidList := xXNx
                else
                  xguidList := xguidList + ',' + xXNx;
              end;

              SiMain.LogWarning('CHECKup : xguidList not splitDetail ==> ' +
                xguidList); //
              xXNx := '';
            end; // * 21.7.17
          end; // * 21.7.17
        end
        else
        begin
          // SiMain.LogError('Not xray '); //
        end;

        if splitDetail then // คิดเงิน แยกรายการ
        begin
          SiMain.LogDebug('CHECKup : SplitDetail xray ');
          if xray then
          begin
           SiMain.LogConditional(true,'devx: ckup_prog_detail_type_id:'+DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsString);

            if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
              .AsInteger = 4 then
            begin
                   SiMain.LogConditional(true,'devx: 2 XrayRequest>>>>');
              // SiMain.LogWarning('before gguid ==> '+gguid);
              gguid := GetNewGuid;
//              SiMain.LogWarning('gguid ==> '+gguid);
              XrayRequest(xVN, xHN, DetailProgCDS.FieldByName('nondrug_icode')
                .AsString, gguid,
                DetailProgCDS.FieldByName('ckup_prog_detail_items_code')
                .AsInteger);

              if xSTATUSxn <> 'Y' then
              begin
                if xguidList = '' then
                  xguidList := '"' + gguid + '"'
                else
                  xguidList := xguidList + ',"' + gguid + '"';
              end
              else
              begin
                if xguidList = '' then
                  xguidList := xXN
                else
                  xguidList := xguidList + ',' + xXN;
              end;

              xXN := '';

            end;
          end;

          if DetailProgCDS.FieldByName('ckup_prog_detail_type_id')
            .AsInteger = 1 then
          begin
            gguid := GetNewGuid;
            Synchronize( procedure begin if Assigned(fCheckServiceOPDFormThread)
            then fCheckServiceOPDFormThread(gguid, xVN,
              DetailProgCDS.FieldByName('nondrug_icode').AsString, 1,
              DetailProgCDS.FieldByName('ckup_prog_detail_price').AsFloat,
              ''); end);
          end;

        end
        else
        begin
          // SiMain.LogError('Not SplitDetail '); //
          // xguidList := 'Not SplitDetail' ;  //for Add XN  when splitDetail  := F
        end;

        DetailProgCDS.Next;
      end;

      if FckupOvstID > 0 then
      begin
          SiMain.LogConditional(true,'devx: 3');
        tc.Data := Hosxp_getdataset('select * from ckup_ovst ' +
          ' where vn = ''' + xVN + ''' ' + ' and ckup_prog_id = ''' +
          DetailProgCDS.FieldByName('ckup_prog_id').AsString + ''' ' +
          ' and ckup_ovst_id = ' + IntToStr(FckupOvstID));

        if tc.RecordCount=0 then   //devx
        begin
         SiMain.LogConditional(true,'devx: 3.5');
         tc.Data := Hosxp_getdataset('select * from ckup_ovst ' +
          ' where vn = ''' + xVN + ''' ' + ' and ckup_prog_id = ''' +
          DetailProgCDS.FieldByName('ckup_prog_id').AsString + ''' ');
        end;

      end
      else
      begin
                  SiMain.LogConditional(true,'devx: 4');
        tc.Data := Hosxp_getdataset('select * from ckup_ovst ' +
          ' where vn = ''' + xVN + ''' ' + ' and ckup_prog_id = ''' +
          DetailProgCDS.FieldByName('ckup_prog_id').AsString + ''' ');
      end;

      SiMain.LogConditional(true,'devx 4.1: tc RecordCount:'+IntToStr(tc.RecordCount));
      if tc.RecordCount > 0 then
      begin
        SiMain.LogConditional(true,'devx: 5');
        tc.Edit;
        tc.FieldByName('xray_order_number').AsVariant :=
          GetSQLData('select xray_order_number from xray_head ' +
          ' where vn = ''' + xVN + ''' ' + ' order by order_date_time ');
        SiMain.LogConditional(true,'devx: xray_order_number:'+tc.FieldByName('xray_order_number').AsString);
        if not(xguidList = '') then
        begin

          SiMain.LogColored(clRed, 'CHECKup : ..xguidList==> ..' + xguidList);
          // XN

          if (xSTATUSxn <> 'Y') and (xSTATUSxnx <> 'Y') then
          begin
              SiMain.LogConditional(true,'devx: 6');
            // SiMain.LogDebug('true xSTATUSxn  xSTATUSxnx');
            SiMain.LogDebug
              (ReplaceStr(self.GetSQLSubQueryData('select xn from xray_report '
              + ' where opitemrece_guid in (' + xguidList + ') ' + ' '),
              '"', ''));
            // SiMain.LogDebug(sys_db);
            if sys_db <> 'Oracle' then
            begin

              tc.FieldByName('xray_xn_list').AsString :=
                ReplaceStr(self.GetSQLSubQueryData('select xn from xray_report '
                + ' where opitemrece_guid in (' + xguidList + ') ' +
                ' '), '"', '');

            end
            else
            begin

              strRexguid := '';
              strRexguid :=
                ReplaceStr(self.GetSQLSubQueryData('select xn from xray_report '
                + ' where opitemrece_guid in (' + xguidList + ') ' +
                ' '), '"', '');

              strRexguid := StringReplace(strRexguid, '''', '',
                [rfReplaceAll, rfIgnoreCase]);
              // SiMain.LogDebug(strRexguid) ;
              tc.FieldByName('xray_xn_list').AsString := strRexguid;

            end;

          end
          else
          begin
            SiMain.LogConditional(true,'devx: 7');
            tc.FieldByName('xray_xn_list').AsString := xguidList;
          end;

          SiMain.LogConditional(true,'devx: xray_xn_list:'+xguidList);
          // tc.FieldByName('xray_xn_list').AsString := vartostr(GetSQLdata('select xn from xray_report '+    //Add xn
          // ' where vn in ('+xVN+') and clinical_information = ''CheckUp'' '));
          //
          // if xguidList <> 'NotsplitDetail' then
          // begin
          // if tc.FieldByName('xray_xn_list').IsNull then  tc.FieldByName('xray_xn_list').AsString :='-999' ;
          // end else xguidList := '' ;

          // SiMain.LogColored(clRed,'CHECKup : ..xray_xn_list 2 ==> ..'+VarToStr(tc.FieldByName('xray_xn_list').AsString));   // XN

        end;
        tc.Post;
      end;

      if tc.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(tc, 'select * from ckup_ovst ' + ' where vn = '''
          + xVN + ''' ', '', '', '');
        tc.MergeChangeLog;

          SiMain.LogConditional(true,'devx: ckup_ovst done.');
      end;

      SiMain.LogFatal('CHECKUP : Done Package VN :' + FVN);
      tc.Free;
    end
    else
    begin
      if lab then
      begin
        SiMain.LogConditional(true,'devx: 8');
        LabOrder(xVN, xHN, xProgramICode, 'CHECKUP');
      end;
      if xray then
      begin
       SiMain.LogConditional(true,'devx: 9');
        XrayRequest(xVN, xHN, xProgramICode, '');
      end;
    end;

  finally
    DetailProgCDS.Free;
  end;
  SiMain.LogWarning('CHECKUP : <<<< Finish order lab xray >>>> Thread');
end;

procedure TConfirmOpenVisit.ProgramPreLabOrder(xpreOrderNumber: integer;
  xHN, xProgramICode: string; const lab: boolean);
var
  DetailProgCDS: TClientDataSet;
  labForm: string;
  splitLabForm: boolean;

begin
  try
    if xProgramICode = '' then
      Exit;

    xProgramICode := trim(xProgramICode);
    DetailProgCDS := TClientDataSet.Create(nil);

    DetailProgCDS.Data := Hosxp_getdataset('select d.* from ckup_prog p ' +
      ' inner join  ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id ' +
      ' where trim(p.ckup_prog_icode) = ''' + xProgramICode + ''' ' +
      ' order by d.ckup_prog_detail_type_id, d.ckup_prog_detail_items_code desc ');

    splitLabForm := GetSQLData('select ckup_split_lab_form from ckup_prog ' +
      ' where ckup_prog_id = ''' + DetailProgCDS.FieldByName('ckup_prog_id')
      .AsString + ''' ') = 'Y';

    if DetailProgCDS.RecordCount > 0 then
    begin

      DetailProgCDS.First;
      while not DetailProgCDS.eof do
      begin
        if splitLabForm then
        begin
          labForm := 'CHECKUP-' +
            VarToStr(GetSQLData('select kd.department from ' +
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
          PreLabOrder(xpreOrderNumber, xHN,
            DetailProgCDS.FieldByName('nondrug_icode').AsString, labForm);

        DetailProgCDS.Next;
      end;
    end
    else
    begin

      if lab then
        PreLabOrder(xpreOrderNumber, xHN,
          DetailProgCDS.FieldByName('nondrug_icode').AsString, labForm);

    end;

  finally
    DetailProgCDS.Free;
  end;

end;

class procedure TConfirmOpenVisit.ClassProgramPreLabOrderThread
  (preOrderNumber: integer; xHN, xProgramICode, aLabFormName: string);
var
  xThread: TConfirmOpenVisit;
begin
  xThread := TConfirmOpenVisit.Create(ApplicationDM.ZConnection);
  xThread.FreeOnTerminate := true;
  xThread.sys_db := GetDatabaseBrand;
  xThread.ThreadStatus := tsPreLab;
  xThread.OrderLab := true;
  xThread.LabFormName := aLabFormName;
  xThread.LabOrderNumber := preOrderNumber;
  xThread.HN := xHN;
  xThread.ProgICode := xProgramICode;
  xThread.Resume;
end;

procedure TConfirmOpenVisit.SetLabOrderNumber(const Value: integer);
begin
  FLabOrderNumber := Value;
end;

procedure TConfirmOpenVisit.SetsaleLab(const Value: boolean);
begin
  FsaleLab := Value;
end;

procedure TConfirmOpenVisit.SetsaleXray(const Value: boolean);
begin
  FsaleXray := Value;
end;

procedure TConfirmOpenVisit.SetselectDetailId(const Value: string);
begin
  FselectDetailId := Value;
  SiMain.LogWarning('FselectDetailId ' + FselectDetailId);
end;

procedure TConfirmOpenVisit.SetselectItemsCode(const Value: string);
begin
  FselectItemsCode := Value;
end;

procedure TConfirmOpenVisit.XrayRequest(xVN, xHN, XrayIcode, xGuid: string;
  xRayItemsID: integer = 0);
var
  XrayHeadCDS, XrayReportCDS, XrayPac, XrayItemsCDS: TClientDataSet;
  XrayItemsCode, xn, pacsID: integer;
  doctorCode: string;
  orderDatetime: TDatetime;
  XrayOrderNo, i: integer;

begin
  if not FOrderXray then
    Exit;

  if GetSQLData('select count(vn) from ovst where vn = ''' + xVN +
    ''' ') = 0 then
    Exit;

  SiMain.LogSeparator;
  SiMain.LogWarning('CHECKUP : Xray => order Start');
  SiMain.LogWarning('CHECKUP : Xray => xray_items_code :'+IntToStr(xRayItemsID));
  SiMain.LogWarning('CHECKUP : Xray => Icode :'+XrayIcode);
  XrayIcode := trim(XrayIcode);

  XrayItemsCDS := TClientDataSet.Create(nil);
  if xRayItemsID > 0 then
    XrayItemsCDS.Data := Hosxp_getdataset('select * from xray_items ' +
      ' where xray_items_code = ''' + IntToStr(xRayItemsID) + ''' ')
  else
    XrayItemsCDS.Data := Hosxp_getdataset('select * from xray_items ' +
      ' where trim(icode) = ''' + XrayIcode + ''' ');


  SiMain.LogWarning('CHECKUP : Xray => RecordCount :'+IntToStr(XrayItemsCDS.RecordCount));
  SiMain.LogSeparator;
  if XrayItemsCDS.RecordCount = 0 then
    Exit;

  XrayItemsCode := XrayItemsCDS.FieldByName('xray_items_code').AsInteger;
  try
    if XrayItemsCDS.RecordCount > 0 then
    begin
      doctorCode := fckupDoctorCode;
      if doctorCode = '' then
        doctorCode :=
          VarToStr(GetSQLData('select doctor from ovst ' + ' where vn = ''' +
          xVN + ''' '));

      if LowerCase(sys_db) = 'mysql' then
      begin

        try
          orderDatetime := GetSQLData('select timestamp(vstdate,vsttime)as tt '
            + '  from ovst where vn = ''' + xVN + '''');
        except
          orderDatetime := db_datetime;
        end;
      end
      else if LowerCase(sys_db) = 'oracle' then
      begin
        try
          orderDatetime := db_datetime;
          // GetSQLData
          // ('select to_date((to_char(vstdate,''YYYY-MON-DD'')||'' ''||' +
          // 'to_char(VSTTIME,''HH24:MI:SS'')),''YYYY-MON-DD HH24:MI:SS'') as tt '
          // + '  from ovst where vn = ''' + xVN + '''');
        except
          orderDatetime := db_datetime;
        end;
      end
      else
        db_datetime; // 2018.9.11  fix order xray ล่วงหน้า

      if LowerCase(sys_db) = 'oracle' then // 2018.12.24
      begin

        orderDatetime :=
          GetSQLData('select to_date((to_char(vstdate,''YYYY-MON-DD'')||'' ''||'
          + 'to_char(VSTTIME,''HH24:MI:SS'')),''YYYY-MON-DD HH24:MI:SS'') as tt '
          + '  from ovst where vn = ''' + xVN + '''');

      end
      else
      begin
        orderDatetime := GetSQLData('select vstdate ' +
          '  from ovst where vn = ''' + xVN + '''') +
          GetSQLData('select vsttime ' + '  from ovst where vn = ''' +
          xVN + '''');
      end;

      SiMain.LogDebug('orderDatetime =======>' + DateTimeToStr(orderDatetime));

      XrayHeadCDS := TClientDataSet.Create(nil);
      XrayHeadCDS.Data := Hosxp_getdataset('select * from xray_head ' +
        ' where vn =''' + xVN + ''' ');
      xn := 0;
      if (XrayHeadCDS.RecordCount > 0) then
      begin
        SiMain.LogDebug('edit XrayHeadCDS');
        XrayHeadCDS.Edit;
        // if (pos(XrayItemsCDS.FieldByName('xray_items_name').AsString,
        // XrayHeadCDS.FieldByName('xray_list').AsString) = 0) then
        // begin
        // XrayHeadCDS.FieldByName('xray_list').AsString :=
        // XrayHeadCDS.FieldByName('xray_list').AsString + ',' +
        // XrayItemsCDS.FieldByName('xray_items_name').AsString;
        // XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
        // XrayHeadCDS.FieldByName('xray_list').AsString;
        //
        // end
        // else
        // begin
        // xn := StrToIntDef(GetSQLData('select case when max(xn) is null then 0 else max(xn) end '+
        // ' from xray_report where vn=''' + xVN +''' ' +
        // ' and xray_items_code =''' + XrayItemsCDS.FieldByName
        // ('xray_items_code').AsString + ''' '),0);
        //
        // if xn = 0 then
        // begin
        // XrayHeadCDS.FieldByName('xray_list').AsString :=
        // XrayHeadCDS.FieldByName('xray_list').AsString + ',' +
        // XrayItemsCDS.FieldByName('xray_items_name').AsString;
        // XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
        // XrayHeadCDS.FieldByName('xray_list').AsString;
        //
        // end;
        // end;
        // ReplaceStr(ReplaceStr(GetSQLSubQueryData('select xray_list from xray_head ' +
        // ' where vn =''' + xVN + ''' '),'"',''),#39,'')+

        XrayHeadCDS.FieldByName('xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString + ',' +
          XrayItemsCDS.FieldByName('xray_items_name').AsString;

        XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString;

        XrayHeadCDS.FieldByName('department_code').AsString := FDepartmentCode;

        try
          XrayHeadCDS.FieldByName('total_request').AsInteger :=
            GetSQLData('select count(*)+1 from xray_report ' + ' where vn = "' +
            xVN + '" ');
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
        SiMain.LogDebug('new XrayHeadCDS');
        XrayHeadCDS.Append;
        XrayHeadCDS.FieldByName('vn').AsString := xVN;
        XrayHeadCDS.FieldByName('hn').AsString := xHN;
        XrayHeadCDS.FieldByName('xray_list').AsString :=
          XrayItemsCDS.FieldByName('xray_items_name').AsString;

        XrayHeadCDS.FieldByName('wait_xray_list').AsString :=
          XrayHeadCDS.FieldByName('xray_list').AsString;
        // if vartostr(getsqldata('select doctor_list from xray_head where vn = '''+xVN+''' '+
        // ' ')) <> '' then
        // XrayHeadCDS.FieldByName('doctor_list').AsString :=ReplaceStr(
        // GetSQLSubQueryData('select doctor_list from xray_head where vn = '''+VN+''' '+
        // ' ')+','+doctorCode,'"','' )
        // else
        // XrayHeadCDS.FieldByName('doctor_list').AsString := doctorCode;
        // XrayHeadCDS.FieldByName('doctor_code').AsString := doctorCode;

        XrayHeadCDS.FieldByName('confirm_all').AsString := 'N';
        XrayHeadCDS.FieldByName('order_date_time').AsDateTime := orderDatetime;
        XrayHeadCDS.FieldByName('department').AsString := 'OPD';
        XrayHeadCDS.FieldByName('order_date').AsDateTime := trunc(orderDatetime);
        XrayHeadCDS.FieldByName('order_time').AsDateTime := orderDatetime;

        if LowerCase(sys_db) = 'mysql' then
        begin
          try
            XrayHeadCDS.FieldByName('age_y').AsInteger :=
              GetSQLData('select year(now())-year(birthday)as age from ' +
              'patient where hn = ''' + xHN + '''');
          except
          end;
        end
        else if LowerCase(sys_db) = 'oracle' then
        begin
          try
            XrayHeadCDS.FieldByName('age_y').AsInteger :=
              GetSQLData
              ('select to_char(sysdate,''YYYY'')-to_char(birthday,''YYYY'') as age from '
              + 'patient where hn = ''' + xHN + '''');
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
              'patient where hn = ''' + xHN + '''')));
          except
          end;
        end;

        XrayHeadCDS.FieldByName('confirm_read_film').AsString := 'N';

        repeat
          XrayOrderNo := hosxpdmu.GetSerialNumber('xray_order_number');
        until GetSQLData('select count(*) from xray_head ' +
          ' where xray_order_number =' + IntToStr(XrayOrderNo) + ' ') = 0;

        XrayHeadCDS.FieldByName('xray_order_number').AsInteger := XrayOrderNo;

        try
          XrayHeadCDS.FieldByName('department_list').AsString :=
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

        XrayHeadCDS.FieldByName('department_code').AsString := FDepartmentCode;
        XrayHeadCDS.FieldByName('pttype').AsString :=
          VarToStr(GetSQLData('select pttype from ovst ' + ' where vn = ''' +
          xVN + ''' '));
        XrayHeadCDS.FieldByName('xray_priority_id').AsInteger := 1;
        try
          XrayHeadCDS.FieldByName('total_price').AsFloat :=
            GetSQLData('select p.ckup_prog_price ' + ' from ckup_ovst o ' +
            ' inner join ckup_prog p on o.ckup_prog_id = p.ckup_prog_id ' +
            ' where o.vn = ''' + xVN + ''' order by o.last_update');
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
            xVN + '" ');
        except

        end;
        try
          XrayHeadCDS.FieldByName('pt_xn').AsInteger :=
            GetSQLData('select xn from xrayxn where hn = ''' + xHN + ''' ');
          // *งง
        except
          XrayHeadCDS.FieldByName('pt_xn').AsInteger := 0;
        end;

      end;

      if XrayHeadCDS.State in [dsinsert, dsedit] then
        XrayHeadCDS.Post;

      SiMain.LogWarning('xray request ' + FDepartmentCode);

      if XrayHeadCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(XrayHeadCDS, 'select * from xray_head ' +
          ' where vn =''' + xVN + ''' ', '', '', xVN);
        XrayHeadCDS.MergeChangeLog;

      end;

      repeat
        xn := hosxpdmu.GetSerialNumber('xn');
      until GetSQLData('select count(*) from xray_report  where xn = ''' +
        IntToStr(xn) + ''' ') = 0;

      XrayReportCDS := TClientDataSet.Create(nil);
      XrayReportCDS.Data := Hosxp_getdataset('select * from xray_report where '
        + 'xn = ''' + IntToStr(xn) + '''');

      if XrayReportCDS.RecordCount = 0 then
      begin
        XrayReportCDS.Append;
        XrayReportCDS.FieldByName('xn').AsInteger := xn;
        XrayReportCDS.FieldByName('hn').AsString := xHN;
        XrayReportCDS.FieldByName('vn').AsString := xVN;
        XrayReportCDS.FieldByName('request_doctor').AsString := doctorCode;
        XrayReportCDS.FieldByName('request_date').AsDateTime :=
          Trunc(orderDatetime);
        XrayReportCDS.FieldByName('request_time').AsDateTime := db_datetime;
        XrayReportCDS.FieldByName('confirm').AsString := 'N';
        XrayReportCDS.FieldByName('xray_items_code').AsInteger := XrayItemsCode;
        XrayReportCDS.FieldByName('request_staff').AsString := FUserLogin;
        XrayReportCDS.FieldByName('confirm_read_film').AsString := 'N';
        XrayReportCDS.FieldByName('xray_priority_id').AsInteger := 1;
        XrayReportCDS.FieldByName('request_depcode').AsString :=
          FDepartmentCode;
        if Fxrayroom <> '' then
          XrayReportCDS.FieldByName('xray_room_id').AsString := Fxrayroom;
        // ; room_id
        XrayReportCDS.FieldByName('xray_items_service_type_id').AsInteger := 1;
        SiMain.LogDebug('xn =' + IntToStr(xn));
        SiMain.LogDebug('add request_note clinical_information');
        XrayReportCDS.FieldByName('request_note').AsString := 'CheckUp';
        XrayReportCDS.FieldByName('clinical_information').AsString := 'CheckUp';
        SiMain.LogDebug('test show ' + XrayReportCDS.FieldByName('request_note')
          .AsString + '/' + XrayReportCDS.FieldByName('clinical_information')
          .AsString);
        if not(xGuid = '') then
        begin
          if GetSQLData('select ckup_receive_charge from ckup_prog ' +
            ' where ckup_prog_id =' +
            VarToStr(GetSQLData('select ckup_prog_id from ckup_ovst ' +
            ' where vn = ''' + xVN + ''' '))) <> 'Y' then
          // เชคคิดเงินเมื่อรับตัว
          begin
            xSTATUSxn := '';
            XrayReportCDS.FieldByName('opitemrece_guid').AsString := xGuid;
            if GetSQLData('select count(hos_guid) from opitemrece ' +
              ' where hos_guid = ''' + xGuid + ''' ') = 0 then
            begin
              Synchronize( procedure begin if Assigned
                (fCheckServiceOPDFormThread) then fCheckServiceOPDFormThread
                (xGuid, xVN, XrayIcode, 1,
                StrToFloatDef(VarToStrDef(GetSQLData
                ('select price from nondrugitems ' + ' where icode = ''' +
                XrayIcode + ''' '), '0'), 0.0), ''); end);
            end;
          end
          else
          begin
            xSTATUSxn := 'Y';
            xXN := IntToStr(xn);
          end;

        end;
        SiMain.LogDebug('...xray...');
        xSTATUSxnx := '';
        if GetSQLData('select ckup_split_detail from ckup_prog ' +
          ' where ckup_prog_id =' +
          VarToStr(GetSQLData('select ckup_prog_id from ckup_ovst ' +
          ' where vn = ''' + xVN + ''' '))) <> 'Y' then //
        begin
          xSTATUSxnx := 'Y';
          xXNx := IntToStr(xn);
        end;

        XrayReportCDS.Post;
        SiMain.LogDebug('xVN =' + xVN);

        if XrayReportCDS.ChangeCount > 0 then
        begin

          HOSxP_UpdateDelta_log(XrayReportCDS,
            'select * from xray_report where ' + 'xn = ''' + IntToStr(xn) +
            '''', '', '', xVN);

          XrayReportCDS.MergeChangeLog;

          SiMain.LogDebug('check request_note = ' +
            GetSQLData('select request_note  from  xray_report where ' +
            'xn = ''' + IntToStr(xn) + ''''));

          if sys_db = 'Oracle' then
          begin
            SiMain.LogDebug('UPDATE in Oracle');

            Hosxp_getdataset
              ('update xray_report set  request_note = ''CheckUp'' ,clinical_information = ''CheckUp''  where '
              + 'xn = ''' + IntToStr(xn) + '''');

            // RawExecuteSQL('UPDATE xray_report SET  request_note = ''CheckUp'' WHERE ' + 'xn = ''' +
            // inttostr(xn) + '''' );

          end;

          SiMain.LogDebug('check2 request_note = ' +
            GetSQLData('select request_note  from  xray_report where ' +
            'xn = ''' + IntToStr(xn) + ''''));
          SiMain.LogDebug('check2 clinical_information =  ' +
            GetSQLData('select clinical_information  from  xray_report where ' +
            'xn = ''' + IntToStr(xn) + ''''));

        end;

        repeat
          pacsID := hosxpdmu.GetSerialNumber('xray_pacs_transaction_id');
        until GetSQLData('select count(*) from xray_pacs_transaction ' +
          ' where xray_pacs_transaction_id = ' + IntToStr(pacsID)) = 0;

        XrayPac := TClientDataSet.Create(nil);
        XrayPac.Data := Hosxp_getdataset('select * from xray_pacs_transaction '
          + ' where xray_pacs_transaction_id = ''' + IntToStr(pacsID) + '''');
        if XrayPac.RecordCount = 0 then
        begin
          XrayPac.Append;
          XrayPac.FieldByName('xray_pacs_transaction_id').AsInteger := pacsID;
          XrayPac.FieldByName('transaction_datetime').AsDateTime :=
            (orderDatetime);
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
      raise Exception.Create('CHECKUP : xray : ' + E.Message);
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

  SiMain.LogWarning('Xray Thread finish :' + IntToStr(XrayOrderNo));

end;

end.
