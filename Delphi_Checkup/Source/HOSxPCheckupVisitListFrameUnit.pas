unit HOSxPCheckupVisitListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxGroupBox,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, ComCtrls,
  dxCore, cxDateUtils, DBClient, cxLabel, cxTextEdit, cxMaskEdit, HOSxPCheckupMedicalMainFrameUnit,
  cxDropDownEdit, cxCalendar, Menus, StdCtrls, cxButtons, siComp, siLangRT,
  JvExControls, JvNavigationPane, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupVisitListFrame = class(TFrame)
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxDateEdit1: TcxDateEdit;
    cxLabel1: TcxLabel;
    VisitListCDS: TClientDataSet;
    VisitListDS: TDataSource;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxTextEdit1: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxButton3: TcxButton;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    siLangRT1: TsiLangRT;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    JvNavPanelHeader1: TJvNavPanelHeader;
    procedure cxDateEdit1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxTextEdit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    HOSxPCheckupMedicalMainFrame:THOSxPCheckupMedicalMainFrame;
  public
    { Public declarations }
    procedure RefreshData;
  end;

  var HOSxPCheckupVisitListFrame : THOSxPCheckupVisitListFrame;

implementation
uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit,
 BMSApplicationUtil;
{$R *.dfm}

{ THOSxPCheckupVisitListFrame }

procedure THOSxPCheckupVisitListFrame.cxButton1Click(Sender: TObject);
begin
  if VisitListCDS.RecordCount = 0 then
      Exit;

  ExecuteRTTIFunction(
    'HOSxPCheckupChoiceProgramDetailFormUnit.THOSxPCheckupChoiceProgramDetailForm',
    'DoShowForm',[VisitListCDS.FieldByName('vn').asstring]);


end;

procedure THOSxPCheckupVisitListFrame.cxButton2Click(Sender: TObject);
var fHOSxPCheckupMedicalMainFrame : THOSxPCheckupMedicalMainFrame;
begin
  if VisitListCDS.RecordCount = 0 then
      Exit;
  //if not Assigned(fHOSxPCheckupMedicalMainFrame) then
  fHOSxPCheckupMedicalMainFrame := THOSxPCheckupMedicalMainFrame.Create(
    self);
  fHOSxPCheckupMedicalMainFrame.VN := VisitListCDS.FieldByName('vn').asstring;
  fHOSxPCheckupMedicalMainFrame.Show;
  fHOSxPCheckupMedicalMainFrame.Parent := self;
end;

procedure THOSxPCheckupVisitListFrame.cxButton3Click(Sender: TObject);
var fhn : string;
begin
  cxTextEdit1.Text := '';
  SafeLoadPackage('ApplicationDialogPackage.bpl');
  fhn := vartostr(ExecuteRTTIFunction('PatientSearchFormUnit.TPatientSearchForm',
    'GetPatientSearchHNResultDialog', []).AsVariant);

  cxTextEdit1.Text := fhn;
  VisitListCDS.Data := hosxp_getdataset('select concat(pt.pname,pt.fname,''  '',pt.lname)as ptname,'+
  '  o.vstdate, o.vn, o.hn, pt.cid, '+
  ' '+agesql('pt.birthday')+' age, '+
  ' case when pt.sex = ''1'' then ''ªÒÂ'' else ''Ë­Ô§'' end as sexname '+
  ' ,e.emp_official_number '+
  ' from ovst o '+
  ' left outer join patient pt on pt.hn = o.hn '+
  ' left outer join emp e on pt.cid = e.emp_cid '+
  ' where '+DateFieldSQL('o.vstdate')+' = '''+
  FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''' '+
  ' and o.hn = '''+cxTextEdit1.Text+'''  limit 10 ');
end;

procedure THOSxPCheckupVisitListFrame.cxDateEdit1PropertiesChange(
  Sender: TObject);
begin
 if cxDateEdit1.Text ='' then
    Exit;

  VisitListCDS.Data := hosxp_getdataset('select concat(pt.pname,pt.fname,''  '',pt.lname)as ptname,'+
  '  o.vstdate, o.vn, o.hn, pt.cid, '+
  ' '+DateFieldSQL('pt.birthday')+' age, '+
  ' case when pt.sex = ''1'' then ''ªÒÂ'' else ''Ë­Ô§'' end as sexname '+
  ' ,e.emp_official_number '+
  ' from ovst o '+
  ' left outer join patient pt on pt.hn = o.hn '+
  ' left outer join emp e on pt.cid = e.emp_cid '+
  ' where '+DateFieldSQL('o.vstdate')+' = '''+
     FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''' '+
  ' and trim(o.cur_dep) = '''+fcomputerdepcode+'''  limit 30 ');
end;

procedure THOSxPCheckupVisitListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupVisitListFrame.cxTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if length(cxTextEdit1.Text) > 7 then
      VisitListCDS.Data := hosxp_getdataset('select concat(pt.pname,pt.fname,''  '',pt.lname)as ptname,'+
  '  o.vstdate, o.vn, o.hn, pt.cid, '+
  ' '+AgeSQL('pt.birthday')+' age, '+
  ' case when pt.sex = ''1'' then ''ªÒÂ'' else ''Ë­Ô§'' end as sexname '+
  ' ,e.emp_official_number '+
  ' from ovst o '+
  ' left outer join patient pt on pt.hn = o.hn '+
  ' left outer join emp e on pt.cid = e.emp_cid '+
  ' where '+DateFieldSQL('o.vstdate')+' = '''+
  FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''' '+
  ' and o.hn = '''+cxTextEdit1.Text+'''  limit 100 ');
end;

procedure THOSxPCheckupVisitListFrame.RefreshData;
begin
   siLangRT1.LangDispatcher :=
     ApplicationLanguageModule.ApplicationLangDispatcher;
   cxDateEdit1.Date := DB_datetime;
     VisitListCDS.Data := hosxp_getdataset('select concat(pt.pname,pt.fname,''  '',pt.lname)as ptname,'+
  '  o.vstdate, o.vn, o.hn, pt.cid, '+
  ' '+ageSQL('pt.birthday')+' age, '+
  ' case when pt.sex = ''1'' then ''ªÒÂ'' else ''Ë­Ô§'' end as sexname '+
  ' ,e.emp_official_number '+
  ' from ovst o '+
  ' left outer join patient pt on pt.hn = o.hn '+
  ' left outer join emp e on pt.cid = e.emp_cid '+
  ' where '+DateFieldSQL('o.vstdate')+' = '''+FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''' '+
  ' and trim(o.cur_dep) = '''+fcomputerdepcode+'''  limit 100 ');
end;

initialization
THOSxPCheckupVisitListFrame.classname;
end.
