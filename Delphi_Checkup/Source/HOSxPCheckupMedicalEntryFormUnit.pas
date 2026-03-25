unit HOSxPCheckupMedicalEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, dxSkinscxPCPainter, cxPC, DB, DBClient,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxDBLookupComboBox, cxLabel, siComp, siLangRT, dxBarBuiltInMenu , SiAuto ;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupMedicalEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxPageControl1: TcxPageControl;
    MedvisitCDS: TClientDataSet;
    ProgServiceCDS: TClientDataSet;
    ProgServiceDS: TDataSource;
    cxLabel1: TcxLabel;
    Panel1: TPanel;
    CloseButton: TcxButton;
    SaveButton: TcxButton;
    DeleteButton: TcxButton;
    siLangRT1: TsiLangRT;
    procedure CloseButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);

  private
    FHN: string;
    FVN: string;
    FirstVN : string;
    FMedVisitID : integer;
    FProgramID: integer;
    FServiceID: integer;

    procedure SetHN(const Value: string);
    procedure SetVN(const Value: string);
    procedure SetProgramID(const Value: integer);
    procedure SetServiceID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property HN : string read FHN write SetHN;
    property VN : string read FVN write SetVN;
    property ProgramID : integer read FProgramID write SetProgramID;
    property ServiceID : integer read FServiceID write SetServiceID;

    procedure SaveData;
  end;

var
  HOSxPCheckupMedicalEntryForm: THOSxPCheckupMedicalEntryForm;

implementation

{$R *.dfm}
uses HOSxPDMU, HOSxPCheckupScreenFrameUnit, HOSxPCheckupEyeEntryFrameUnit,
  HOSxPCheckupToothEntryFrameUnit, HOSxPCheckupEarEntryFrameUnit, BMSCheckupDMU,
  HOSxPCheckupLeadFrameUnit, HOSxPCheckupCapacityLungFrameUnit
  ,ApplicationLanguageModuleUnit;

{ THOSxPCheckupMedicalForm }
var fHOSxPCheckupScreenFrame : THOSxPCheckupScreenFrame;
    fHOSxPCheckupEarEntryFrame : THOSxPCheckupEarEntryFrame;
    fHOSxPCheckupToothEntryFrame : THOSxPCheckupToothEntryFrame;
    fHOSxPCheckupEyeEntryFrame : THOSxPCheckupEyeEntryFrame;
    fHOSxPCheckupCapacityLungFrame : THOSxPCheckupCapacityLungFrame;
    fHOSxPCheckupLeadFrame : THOSxPCheckupLeadFrame;

procedure THOSxPCheckupMedicalEntryForm.CloseButtonClick(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupMedicalEntryForm.SaveButtonClick(Sender: TObject);
begin
 SaveData;
 Close;
end;

procedure THOSxPCheckupMedicalEntryForm.SaveData;
 var i : integer;
begin

  if MedvisitCDS.State in [dsinsert, dsedit] then
     MedvisitCDS.Post;
  if MedvisitCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta_log(MedvisitCDS,'select * from ckup_medical_visit '+
                   ' where ckup_medical_visit_id = '''+IntToStr(FMedVisitID)+''' ','','',FMedVisitID);


  for i := 0 to cxPageControl1.PageCount-1 do
  begin
    case cxPageControl1.Pages[i].Tag of
     1 :  fHOSxPCheckupEyeEntryFrame.SaveData;
     2 :  fHOSxPCheckupEarEntryFrame.SaveData;
     3 :  fHOSxPCheckupToothEntryFrame.SaveData;
     4 :  fHOSxPCheckupScreenFrame.SaveData;
     5 :  fHOSxPCheckupCapacityLungFrame.SaveData;
     6 :  fHOSxPCheckupLeadFrame.SaveData;
    end;
  end;

end;


procedure THOSxPCheckupMedicalEntryForm.SetProgramID(const Value: integer);
begin
  FProgramID := Value;
end;

procedure THOSxPCheckupMedicalEntryForm.SetServiceID(const Value: integer);
begin
  FServiceID := Value;
end;

procedure THOSxPCheckupMedicalEntryForm.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure THOSxPCheckupMedicalEntryForm.SetVN(const Value: string);
 var tabNew : TcxTabSheet;
 sqly  ,sqln : string;
begin
  FVN := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  FirstVN := VarToStr(getsqldata('select min(vn) from ckup_ovst '+
  ' where patient_hn = '''+FHN+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' '+
  ' and ckup_visit_status_type_id = 1 or ckup_visit_status_type_id = 2 '));

  if FirstVN = '' then
     FirstVN := FVN;

  medvisitCDS.Data := hosxp_getdataset('select * from ckup_medical_visit '+
                   ' where vn = '''+FirstVN+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' ');


  FMedVisitID := MedvisitCDS.FieldByName('ckup_medical_visit_id').AsInteger;
  if FMedVisitID = 0 then
  begin
     repeat
         FMedVisitID := GetSerialNumber('ckup_medical_visit_id');
     until getsqldata('select count(*) from ckup_medical_visit '+
           ' where ckup_medical_visit_id = '''+IntToStr(FMedVisitID)+''' ') = 0;
  end;

  medvisitCDS.Data := hosxp_getdataset('select * from ckup_medical_visit '+
                   ' where ckup_medical_visit_id = '''+IntToStr(FMedVisitID)+'''  ');

  if medvisitCDS.RecordCount > 0 then
  begin
      FMedVisitID := medvisitCDS.FieldByName('ckup_medical_visit_id').AsInteger;
  end else
  begin
     medvisitCDS.Append;
     medvisitCDS.FieldByName('ckup_medical_visit_id').AsInteger := FMedVisitID;
     medvisitCDS.FieldByName('ckup_prog_id').AsInteger := FProgramID;
     MedvisitCDS.FieldByName('ckup_medical_icode').AsString := vartostr(
          getsqldata('select ckup_prog_icode from ckup_prog '+
          ' where ckup_prog_id ='''+IntToStr(FMedVisitID)+''' '));
     MedvisitCDS.FieldByName('ckup_medical_visit_price').AsString := vartostr(
          getsqldata('select ckup_prog_price from ckup_prog '+
          ' where ckup_prog_id ='''+IntToStr(FMedVisitID)+''' '));
     MedvisitCDS.FieldByName('ckup_medical_visit_date').AsDateTime := db_datetime;
     MedvisitCDS.FieldByName('vn').AsString := FVN;

  end;


  SiMain.LogDebug('sys_db = '+sys_db);
   if sys_db = 'PostgreSQL' then
   begin
       sqln := 'trim(cast(rs.ckup_service_id as varchar(250)))';
   end else
     begin
       sqln := 'trim(rs.ckup_service_id)';
     end;


   if FServiceAllDepcode then
   begin
       sqly := '  ';
   end else
   begin
      sqly := '  and trim(rs.depcode) = '''+fcomputerdepcode+'''            ';
   end;

     if getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
  '   left outer join ckup_room_service rs   '+
  '               on ps.ckup_service_id = rs.ckup_service_id   '+
  '   left outer join sys_var sv on trim(sv.sys_value) = '+sqln+' '+
  '   where trim(sv.sys_name) = ''checkup_service_screen''  '+
              sqly+
  '   and ps.ckup_prog_id = '''+inttostr(FProgramID)+'''           '+
  '   and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ') > 0 then
    begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupScreenFrame := THOSxPCheckupScreenFrame.Create(tabNew);
      fHOSxPCheckupScreenFrame.RefreshData;
      fHOSxPCheckupScreenFrame.HN := FHN;
      fHOSxPCheckupScreenFrame.ProgID := FProgramID;
      fHOSxPCheckupScreenFrame.VN := FirstVN;
      fHOSxPCheckupScreenFrame.Align := alClient;
      fHOSxPCheckupScreenFrame.parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'คัดกรองสุขภาพ';
      tabNew.Tag := 4;
    end;



  if getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'    inner join ckup_room_service rs   '+
'               on ps.ckup_service_id = rs.ckup_service_id   '+
'    inner join sys_var sv on trim(sv.sys_value) =  '+sqln+'  '+
'    where trim(sv.sys_name) = ''checkup_service_eye''  '+
            sqly+
'    and ps.ckup_prog_id = '''+inttostr(FProgramID)+'''           '+
'    and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ' ) > 0   then
  begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupEyeEntryFrame := THOSxPCheckupEyeEntryFrame.Create(tabNew);
      fHOSxPCheckupEyeEntryFrame.VN := FVN;
      fHOSxPCheckupEyeEntryFrame.ProgramID := FProgramID;
      fHOSxPCheckupEyeEntryFrame.MedicalVisitID := FMedVisitID;
      fHOSxPCheckupEyeEntryFrame.Parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'ตรวจตา';
      tabNew.Tag := 1;

  end;

  if  getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'   inner join ckup_room_service rs   '+
'               on ps.ckup_service_id = rs.ckup_service_id   '+
'   inner join sys_var sv on trim(sv.sys_value) =  '+sqln+'  '+
'   where trim(sv.sys_name) = ''checkup_service_ear''  '+
            sqly+
'   and ps.ckup_prog_id = '''+inttostr(FProgramID)+''' ' +
'   and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ')>0  then
  begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupEarEntryFrame := THOSxPCheckupEarEntryFrame.Create(tabNew);
      fHOSxPCheckupEarEntryFrame.VN := FVN;
      fHOSxPCheckupEarEntryFrame.ProgramID := FProgramID;
      fHOSxPCheckupEarEntryFrame.MedicalVisitID := FMedVisitID;
      fHOSxPCheckupEarEntryFrame.Parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'ตรวจการได้ยิน';
      tabNew.Tag := 2;
  end;

  if  getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'    inner join ckup_room_service rs   '+
'               on ps.ckup_service_id = rs.ckup_service_id   '+
'    inner join sys_var sv on trim(sv.sys_value) =  '+sqln+'  '+
'    where trim(sv.sys_name) = ''checkup_service_tooth''  '+
            sqly+
'    and ps.ckup_prog_id = '''+inttostr(FProgramID)+'''   ' +
'    and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ')>0  then
  begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupToothEntryFrame := THOSxPCheckupToothEntryFrame.Create(tabNew);
      fHOSxPCheckupToothEntryFrame.VN := FVN;
      fHOSxPCheckupToothEntryFrame.ProgramID := FProgramID;
      fHOSxPCheckupToothEntryFrame.MedicalVisitID := FMedVisitID;
      fHOSxPCheckupToothEntryFrame.Parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'ตรวจช่องปาก';
      tabNew.Tag := 3;
  end;

 if  getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'   inner join ckup_room_service rs   '+
'            on ps.ckup_service_id = rs.ckup_service_id   '+
'   inner join sys_var sv on trim(sv.sys_value) =  '+sqln+'  '+
'   where trim(sv.sys_name) = ''checkup_service_lung''  '+
    sqly+
'   and ps.ckup_prog_id = '''+inttostr(FProgramID)+'''   ' +
'   and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ')>0  then
  begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupCapacityLungFrame := THOSxPCheckupCapacityLungFrame.Create(tabNew);
      fHOSxPCheckupCapacityLungFrame.VN := FVN;
      fHOSxPCheckupCapacityLungFrame.ProgID := FProgramID;
      fHOSxPCheckupCapacityLungFrame.MedVisitID := FMedVisitID;
      fHOSxPCheckupCapacityLungFrame.Parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'ตรวจความจุปอด';
      tabNew.Tag := 5;
  end;

 if  getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'   inner join ckup_room_service rs   '+
'         on ps.ckup_service_id = rs.ckup_service_id   '+
'   inner join sys_var sv on trim(sv.sys_value) =  '+sqln+'  '+
'   where trim(sv.sys_name) = ''checkup_service_lead''  '+sqly+
'   and ps.ckup_prog_id = '''+inttostr(FProgramID)+'''   ' +
'   and ps.ckup_service_id = '''+IntToStr(FServiceID)+''' ')>0  then
  begin
      tabNew := TcxTabSheet.Create(cxPageControl1);
      fHOSxPCheckupLeadFrame := THOSxPCheckupLeadFrame.Create(tabNew);
      fHOSxPCheckupLeadFrame.VN := FVN;
      fHOSxPCheckupLeadFrame.ProgID := FProgramID;
      fHOSxPCheckupLeadFrame.MedVisitID := FMedVisitID;
      fHOSxPCheckupLeadFrame.Parent := tabNew;
      tabNew.PageControl := cxPageControl1;
      tabNew.Caption := 'ตรวจสารตะกั่ว';
      tabNew.Tag := 6;
  end;

 if cxPageControl1.ControlCount > 0 then
     cxPageControl1.ActivePageIndex := 0;

  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')
                     or CanOfficerTaskAccess('CHECKUP_REPORT','ADD');


end;
 initialization
THOSxPCheckupMedicalEntryForm.classname;
end.
