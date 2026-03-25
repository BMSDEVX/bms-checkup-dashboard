unit HOSxPCheckupProjectListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvExControls, JvNavigationPane, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinsDefaultPainters, cxControls,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxNavigator, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, StdCtrls,
  cxButtons, ExtCtrls, cxContainer, ComCtrls, dxCore, cxDateUtils, cxLabel,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxGroupBox, DBClient,
  HOSxPCheckupStandardHOSxPXE4FrameUnit, siComp, siLangRT, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupProjectListFrame = class(THOSxPCheckupStandardHOSxPXE4Frame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGroupBox1: TcxGroupBox;
    FirstDate: TcxDateEdit;
    LastDate: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    ProjectCDS: TClientDataSet;
    ProjectDS: TDataSource;
    cxButton4: TcxButton;
    cxButton5: TcxButton;
    cxButton2: TcxButton;
    cxButton1: TcxButton;
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure LastDatePropertiesChange(Sender: TObject);
    procedure FirstDatePropertiesChange(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
    procedure SearchData;
  public
    { Public declarations }
    procedure RefreshData;
  end;

var
  HOSxPCheckupProjectListFrame: THOSxPCheckupProjectListFrame;

implementation

uses BMSCheckupDMU, HOSxPDMU, HOSxPCheckupProjectEntryFormUnit
,ApplicationLanguageModuleUnit;

{$R *.dfm}

procedure THOSxPCheckupProjectListFrame.SearchData;
begin

  ProjectCDS.Data := HOSxP_GetDataSet('select * from ckup_proj '+
   ' where '+DateFieldSQL('ckup_proj_start_date')+' between '''+FormatDateTime('yyyy-mm-dd',FirstDate.date)+
   ''' and '''+FormatDateTime('yyyy-mm-dd',LastDate.date)+''' ');

end;

procedure THOSxPCheckupProjectListFrame.cxButton1Click(Sender: TObject);
begin
    SearchData;
end;

procedure THOSxPCheckupProjectListFrame.cxButton4Click(Sender: TObject);
begin
  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
     ShowAccessDenied;
     Exit;
  end;

    HOSxPCheckupProjectEntryForm := THOSxPCheckupProjectEntryForm.Create(
      application);
  try
    HOSxPCheckupProjectEntryForm.ProjectID := 0;
    HOSxPCheckupProjectEntryForm.ShowModal;

  finally
    HOSxPCheckupProjectEntryForm.Free;
  end;
  SearchData;
end;

procedure THOSxPCheckupProjectListFrame.cxButton5Click(Sender: TObject);
begin
 if ProjectCDS.RecordCount = 0 then
    Exit;

  if (not CanOfficerTaskAccess('CHECKUP_REPORT','ADD')) or
    (not CanOfficerTaskAccess('CHECKUP_REPORT','EDIT'))  then
  begin
     ShowAccessDenied;
     Exit;
  end;

  HOSxPCheckupProjectEntryForm := THOSxPCheckupProjectEntryForm.Create(
    application);
 try
  HOSxPCheckupProjectEntryForm.ProjectID := ProjectCDS.FieldByName('ckup_proj_id').AsInteger;
  HOSxPCheckupProjectEntryForm.ShowModal;

 finally
  HOSxPCheckupProjectEntryForm.Free;
 end;
 SearchData;
end;

procedure THOSxPCheckupProjectListFrame.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  cxButton5Click(sender);
end;

procedure THOSxPCheckupProjectListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupProjectListFrame.FirstDatePropertiesChange(
  Sender: TObject);
begin
 SearchData;
end;

procedure THOSxPCheckupProjectListFrame.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure THOSxPCheckupProjectListFrame.FormShow(Sender: TObject);
begin
  SearchData;
end;

procedure THOSxPCheckupProjectListFrame.LastDatePropertiesChange(
  Sender: TObject);
begin
  SearchData;
end;

procedure THOSxPCheckupProjectListFrame.RefreshData;
begin
 if FirstDate.Text = '' then
 begin
  FirstDate.Date := getserverdate;
  LastDate.Date := getserverdate;
 end;
  AddButtonLogview(JvNavPanelHeader1,'"ckup_proj"','');
end;
 initialization
THOSxPCheckupProjectListFrame.classname;
end.
