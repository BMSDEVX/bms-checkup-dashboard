unit CheckUpProgramListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxGroupBox, DBClient,
  cxCurrencyEdit, cxCheckBox, cxNavigator, ApplicationLanguageModuleUnit, siComp, siLangRT,
  cxLabel, cxTextEdit, cxGridExportLink, ShellAPI, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckUpProgramListFrame = class(TFrame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    ProgramListCDS: TClientDataSet;
    ProgramListDS: TDataSource;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxCheckBox1: TcxCheckBox;
    siLangRT1: TsiLangRT;
    cxButton1: TcxButton;
    cxButton4: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxButton5: TcxButton;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshData;
  end;

var
  CheckUpProgramListFrame: TCheckUpProgramListFrame;

implementation

uses  HOSxPCheckUpProgramEntryFormUnit, HOSxPDMU,BMSCheckupDMU, BMSApplicationUtil;

{$R *.dfm}
var fCheckUpProgramEntry : THOSxPCheckUpProgramEntryForm;

procedure TCheckUpProgramListFrame.cxButton1Click(Sender: TObject);
begin
 if ProgramListCDS.RecordCount = 0 then
    Exit;

  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_prog","ckup_prog","ckup_prog_id","ckup_prog_price"',
     '']);
end;

procedure TCheckUpProgramListFrame.cxButton2Click(Sender: TObject);
begin
   if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
   begin
      ShowAccessDenied;
      Exit;
   end;

   fCheckUpProgramEntry := THOSxPCheckUpProgramEntryForm.Create(application);
   try
     fCheckUpProgramEntry.ProgramID := 0;
     fCheckUpProgramEntry.showmodal;
   finally
     fCheckUpProgramEntry.Free;
   end;
   RefreshData;
end;

procedure TCheckUpProgramListFrame.cxButton3Click(Sender: TObject);
begin
//  if not CanOfficerTaskAccess('CHECKUP_REPORT','VIEW') then
//   begin
//      ShowAccessDenied;
//      Exit;
//   end;

  if ProgramListCDS.RecordCount = 0 then
     exit;

  fCheckUpProgramEntry := THOSxPCheckUpProgramEntryForm.Create(application);
   try
     fCheckUpProgramEntry.ProgramID := ProgramListCDS.FieldByName('ckup_prog_id').AsInteger;
     fCheckUpProgramEntry.ShowModal;
   finally
     fCheckUpProgramEntry.Free;
   end;
   RefreshData;
end;

procedure TCheckUpProgramListFrame.cxButton4Click(Sender: TObject);
begin
   ExportGridToExcel('Checkup_Package.xls',cxGrid1,true,true,false,'xls');

  ShellExecute(Handle,'open','Checkup_Package.xls',nil,nil,1);
end;

procedure TCheckUpProgramListFrame.cxButton5Click(Sender: TObject);
begin
 RefreshData;
end;

procedure TCheckUpProgramListFrame.cxCheckBox1Click(Sender: TObject);
begin
 RefreshData;
end;

procedure TCheckUpProgramListFrame.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 Atext := inttostr(arecord.Index+1);
end;

procedure TCheckUpProgramListFrame.RefreshData;
var str : string;
begin
 siLangRT1.LangDispatcher :=
   ApplicationLanguageModule.ApplicationLangDispatcher;

 if cxTextEdit1.Text <> '' then
    str := ' and ckup_prog_name like "%'+cxTextEdit1.Text+'%" '
 else str := '';

  if cxCheckBox1.Checked then
  begin
      ProgramListCDS.Data := HOSxP_GetDataSet('select * from ckup_prog ')
  end
  else ProgramListCDS.Data := HOSxP_GetDataSet('select * from ckup_prog '+
     ' where (ckup_prog_active =''Y'' or ckup_prog_active is null) '+str);
end;
 initialization
TCheckUpProgramListFrame.classname;
end.
