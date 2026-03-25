unit PatientInformationFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter,
  dxLayoutContainer, dxLayoutcxEditAdapters, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxImage, cxPC, dxLayoutControl, cxGroupBox, dxLayoutLookAndFeels,
  DB, DBClient, cxClasses, StdCtrls, siComp, siLangRT, dxBarBuiltInMenu;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TPatientInformationFrame = class(TFrame)
    cxGroupBox2: TcxGroupBox;
    dxLayoutControl2: TdxLayoutControl;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBTextEdit15: TcxDBTextEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl2Item3: TdxLayoutItem;
    dxLayoutControl2Item4: TdxLayoutItem;
    dxLayoutControl2Item5: TdxLayoutItem;
    dxLayoutControl2Item7: TdxLayoutItem;
    dxLayoutControl2Item17: TdxLayoutItem;
    dxLayoutControl2Item20: TdxLayoutItem;
    dxLayoutControl2Item22: TdxLayoutItem;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    PatientCDS: TClientDataSet;
    PatientDS: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl2Item1: TdxLayoutItem;
    personCDS: TClientDataSet;
    personDS: TDataSource;
    dxLayoutControl2Item13: TdxLayoutItem;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    dxLayoutControl2Item14: TdxLayoutItem;
    dxLayoutControl2Item21: TdxLayoutItem;
    cxDBTextEdit7: TcxDBTextEdit;
    dxLayoutControl2Item11: TdxLayoutItem;
    cxDBTextEdit18: TcxDBTextEdit;
    dxLayoutControl2Item8: TdxLayoutItem;
    cxDBTextEdit9: TcxDBTextEdit;
    dxLayoutControl2Item9: TdxLayoutItem;
    cxDBTextEdit17: TcxDBTextEdit;
    dxLayoutControl2Group4: TdxLayoutGroup;
    dxLayoutControl2Group5: TdxLayoutGroup;
    dxLayoutControl2Group2: TdxLayoutGroup;
    dxLayoutControl2Group1: TdxLayoutGroup;
    dxLayoutSkinLookAndFeel1: TdxLayoutSkinLookAndFeel;
    dxLayoutControl2Group3: TdxLayoutGroup;
    dxLayoutControl2Group6: TdxLayoutGroup;
    cxDBMaskEdit1: TcxDBMaskEdit;
    dxLayoutControl2Item10: TdxLayoutItem;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    cxDBImage2: TcxDBImage;
    cxDBTextEdit2: TcxDBTextEdit;
    dxLayoutControl2Item2: TdxLayoutItem;
    siLangRT1: TsiLangRT;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FHN: string;
    FPersonID: integer;
    FShowImage: Boolean;
    FEmpID: integer;
    procedure setFHN(const Value: string);
    procedure setFPersonID(const Value: integer);
    procedure SetShowImage(const Value: Boolean);
    procedure SetEmpID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    class procedure DoAddFrame(xParent : TWinControl; xHN : string );
    class procedure DoAddFrameHR(xParent : TWinControl; xEmpID : integer);
    property HN : string read FHN write setFHN ;
    property PersonID : integer read FPersonID write setFPersonID ;
    property ShowImage : Boolean read FShowImage write SetShowImage;
    property EmpID : integer read FEmpID write SetEmpID;
  end;

var
  PatientInformationFrame: TPatientInformationFrame;

implementation
uses  HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit;
{$R *.dfm}

class procedure TPatientInformationFrame.DoAddFrame(xParent: TWinControl;
  xHN: string);
  var FPatientInformationForm : TPatientInformationFrame ;
begin

     FPatientInformationForm := TPatientInformationFrame.Create(nil);
     FPatientInformationForm.HN := xHN;
     FPatientInformationForm.ShowImage := true;
     FPatientInformationForm.personID := 0;
     FPatientInformationForm.Show;
     FPatientInformationForm.Parent := xParent;

end;

class procedure TPatientInformationFrame.DoAddFrameHR(xParent: TWinControl;
  xEmpID: integer);
 var FPatientInformationForm : TPatientInformationFrame ;
begin

     FPatientInformationForm := TPatientInformationFrame.Create(nil);
     FPatientInformationForm.EmpID := xEmpID;
     FPatientInformationForm.ShowImage := true;
     FPatientInformationForm.personID := 0;
     FPatientInformationForm.Show;
     FPatientInformationForm.Parent := xParent;
end;

procedure TPatientInformationFrame.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := cafree;
end;

procedure TPatientInformationFrame.SetEmpID(const Value: integer);
begin
  FEmpID := Value;
  if FHN = '' then
      exit;

    patientCDS.Data := hosxp_getdataset(
    ' select pn.emp_prename_name as pname,e.emp_first_name as fname,e.emp_last_name as lname '+
    ' ,e.emp_agency_id,e.emp_hire_id, er.emp_religion_name as religion_name, ' +
    ' e.emp_official_number,e.emp_work_begindate,e.emp_status_id, ' +
    ' e.emp_cid as cid,('+formatdatetime('yyyy',DB_datetime)+') - EXTRACT(YEAR FROM e.emp_birthdate) as age,' +
    ' ('+formatdatetime('yyyy',DB_datetime)+') - EXTRACT(YEAR FROM e.emp_work_order_begindate) as workage,' +
    ' ('+formatdatetime('yyyy',DB_datetime)+') - EXTRACT(YEAR FROM e.emp_work_begindate) as wage,' +
    ' e.emp_id,s.emp_sex_name as sex_name , ' +
    ' e.emp_tel_number as hometel ,e.emp_dep_id, ' +
    ' concat(epw.emp_position_work_name,'' '',epw.emp_position_work_sub_name) as emp_position_work_name, '+
    ' concat(epm.emp_position_main_name,'' '',ep.emp_position_name) as emp_position_name , ' +
    ' eh.emp_hire_name,ed.emp_dep_name,e.emp_birthdate, ' +
    ' e.emp_hire_id,e.emp_blood_group_id ' +
    ' pt.hn, es.emp_segment_name '+
    ' from emp e ' +
    ' left join emp_position_work epw on epw.emp_position_work_id = ' +
    ' e.emp_position_work_id ' +
    ' left join emp_position_main epm on epm.emp_position_main_id = ' +
    ' e.emp_position_main_id ' +
    ' left join emp_position ep on ep.emp_position_id = e.emp_position_id ' +
    ' left join emp_hire eh on eh.emp_hire_id = e.emp_hire_id ' +
    ' left join emp_dep ed on ed.emp_dep_id = e.emp_dep_id ' +
    ' left join emp_sex s on s.emp_sex_id = e.emp_sex_id ' +
    ' left join emp_prename pn on pn.emp_prename_id = e.emp_prename_id '+
    ' left join patient pt on trim(e.emp_cid) = trim(pt.cid) '+
    ' left join emp_segment es on e.emp_segment_id = es.emp_segment_id '+
    ' left join emp_religion er on er.emp_religion_id = e.emp_religion_id '+
    ' where e.emp_id = '''+IntToStr(FEmpID)+''' ');

end;

procedure TPatientInformationFrame.setFHN(const Value: string);
begin
  FHN := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  if FHN = '' then
      exit;
  if GetDatabaseBrand = 'mysql' then
  begin
    patientCDS.Data := hosxp_getdataset('select p.*, p.pname, p.fname,p.lname, p.bloodgrp      '+
    ' ,p.birthday, year(now())-year(p.birthday)as age, p.hometel                                '+
    ' ,p.cid, pt.`name` as pttype_name, s.name as sex_name, r.`name` as religion_name           '+
    ' ,oc.`name` as occupation_name, ms.`name` as marrystatus_name                              '+
    ' ,ed.`name` as education_name, cc.`name` as citizenship_name                               '+
    ' ,nn.`name` as nationality_name, pim.image as p_img                                        '+
    ' ,concat(''เลขที่ '',p.addrpart,''  หมู่'',p.moopart,'' '',t.full_name)as address_name  '+
    ' ,ep.emp_id'+
    ' from patient p                                                                            '+
    ' left outer join occupation oc on p.occupation = oc.occupation                             '+
    ' left outer join marrystatus ms on p.marrystatus = ms.code                                 '+
    ' left outer join education ed  on  p.educate = ed.education                                '+
    ' left outer join nationality cc on p.citizenship = cc.nationality                          '+
    ' left outer join nationality nn on p.nationality = nn.nationality                          '+
    ' left outer join sex   s  on p.sex = s.`code`                                              '+
    ' left outer join religion r  on p.religion = r.religion                                    '+
    ' left outer join pttype  pt  on p.pttype = pt.pttype                                       '+
    ' left outer join patient_image pim on p.hn = pim.hn                                        '+
    ' left outer join thaiaddress t  on CONCAT(p.chwpart,p.amppart,p.tmbpart) = ' +
    't.addressid     '+
    ' left outer join emp ep on p.cid = ep.emp_cid '+
    ' where p.hn = '''+fhn+''' ');
  end else
  begin
    patientCDS.Data := hosxp_getdataset(' select p.*, p.pname, p.fname,p.lname, p.bloodgrp      '+
    ' ,p.birthday, '+AgeSQL('p.birthday')+' as age, p.hometel               '+
    ' ,p.cid, pt.name as pttype_name, s.name as sex_name, r.name as religion_name           '+
    ' ,oc.name as occupation_name, ms.name as marrystatus_name                              '+
    ' ,ed.name as education_name, cc.name as citizenship_name                               '+
    ' ,nn.name as nationality_name, pim.image as p_img                                        '+
    ' ,concat(p.addrpart,''  หมู่'',p.moopart,''   '',t.full_name) as address_name  '+
    ' ,ep.emp_official_number, ep.emp_id '+
    ' from patient p                                                                            '+
    ' left outer join occupation oc on p.occupation = oc.occupation                             '+
    ' left outer join marrystatus ms on p.marrystatus = ms.code                                 '+
    ' left outer join education ed  on  p.educate = ed.education                                '+
    ' left outer join nationality cc on p.citizenship = cc.nationality                          '+
    ' left outer join nationality nn on p.nationality = nn.nationality                          '+
    ' left outer join sex   s  on p.sex = s.code                                              '+
    ' left outer join religion r  on p.religion = r.religion                                    '+
    ' left outer join pttype  pt  on p.pttype = pt.pttype                                       '+
    ' left outer join patient_image pim on p.hn = pim.hn                                        '+
    ' left outer join thaiaddress t  on concat(p.chwpart,p.amppart,p.tmbpart) = t.addressid     '+
    ' left outer join emp ep on p.cid = ep.emp_cid '+
    ' where p.hn = '''+fhn+''' ');
  end;

{ personCDS.data := hosxp_getdataset(' select p.pttype_no, p.pttype_begin_date, p.pttype_expire_date  '+
          '  from person p      '+
          '  where p.patient_hn = '''+FHN+''' ');}

  cxDBTextEdit15.Text := Fhn;

end;

procedure TPatientInformationFrame.setFPersonID(const Value: integer);
begin
  FPersonID := Value;

  if personID < 1 then
      exit;

   patientCDS.Data := hosxp_getdataset(' select p.*, p.pname, p.fname,p.lname, p.bloodgroup_rh      '+
  //' ,p.birthday, year(now())-year(p.birthday)as age, p.hometel                                '+
  ' ,p.age_y as age '+
  ' ,p.cid, pt.`name` as pttype_name, s.name as sex_name, r.`name` as religion_name           '+
  ' ,oc.`name` as occupation_name, ms.`name` as marrystatus_name                              '+
  ' ,ed.`name` as education_name, cc.`name` as citizenship_name                               '+
  ' ,nn.`name` as nationality_name, pim.image as p_img                                        '+
  ' ,case when v.village_moo = 0 then v.village_name else concat(h.address,'' ม.'',v.village_moo,'' '',t.full_name)) end  address_name  '+
  ' ,p.patient_hn as hn '+
  ' from person p                                                                            '+
  ' left outer join occupation oc on p.occupation = oc.occupation                             '+
  ' left outer join marrystatus ms on p.marrystatus = ms.code                                 '+
  ' left outer join education ed  on  p.education = ed.education                                '+
  ' left outer join nationality cc on p.citizenship = cc.nationality                          '+
  ' left outer join nationality nn on p.nationality = nn.nationality                          '+
  ' left outer join sex   s  on p.sex = s.`code`                                              '+
  ' left outer join religion r  on p.religion = r.religion                                    '+
  ' left outer join pttype  pt  on p.pttype = pt.pttype                                       '+
  ' left outer join patient_image pim on p.patient_hn = pim.hn                                        '+
  ' left outer join house h on p.house_id = h.house_id '+
  ' left outer join village v on h.village_id = v.village_id  '+
  ' left outer join thaiaddress t on v.address_id = t.addressid and t.codetype = 3 '+
 // ' left outer join thaiaddress t  on CONCAT(p.chwpart,p.amppart,p.tmbpart) = t.addressid     '+
  ' where p.person_id = '''+inttostr(FPersonID)+''' ');

// cxDBTextEdit15.Text :=  PatientCDS.FieldByName('patient_hn').AsString;

end;

procedure TPatientInformationFrame.SetShowImage(const Value: Boolean);
begin
  FShowImage := Value;
  cxPageControl2.Visible := FShowImage;
end;

initialization
TPatientInformationFrame.classname;
end.
