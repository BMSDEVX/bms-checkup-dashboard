unit HOSxPCheckupServiceListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxGroupBox, Menus, cxLabel, cxTextEdit, StdCtrls, cxButtons, DBClient, siComp,
  siLangRT,  HOSxPCheckupStandardHOSxPXE4FrameUnit, ExtCtrls, JvExControls,
  JvNavigationPane, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupServiceListFrame = class(THOSxPCheckupStandardHOSxPXE4Frame)
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    ServiceCDs: TClientDataSet;
    ServiceDS: TDataSource;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxButton3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure SearchData;
    procedure RefreshData;
  end;

implementation
 uses HOSxPDMU, BMSCheckupDMU, HOSxPCheckupServiceEntryFormUnit;
{$R *.dfm}

procedure THOSxPCheckupServiceListFrame.cxButton1Click(Sender: TObject);
begin
  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
     ShowAccessDenied;
     Exit;
  end;

  try
    HOSxPCheckupServiceEntryForm := THOSxPCheckupServiceEntryForm.Create(
      application);
    HOSxPCheckupServiceEntryForm.SErviceID := 0;
    HOSxPCheckupServiceEntryForm.ShowModal;

  finally
    HOSxPCheckupServiceEntryForm.Free;
  end;
  RefreshData;
end;

procedure THOSxPCheckupServiceListFrame.cxButton2Click(Sender: TObject);
begin
  if ServiceCDs.RecordCount = 0 then
     Exit;

  try
    HOSxPCheckupServiceEntryForm := THOSxPCheckupServiceEntryForm.Create(
      application);
    HOSxPCheckupServiceEntryForm.SErviceID := ServiceCDs.FieldByName('ckup_service_id').AsInteger;
    HOSxPCheckupServiceEntryForm.ShowModal;

  finally
    HOSxPCheckupServiceEntryForm.Free;
  end;
  RefreshData;
end;

procedure THOSxPCheckupServiceListFrame.cxButton3Click(Sender: TObject);
begin
 SearchData;
end;

procedure THOSxPCheckupServiceListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupServiceListFrame.cxTextEdit1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SearchData;
end;

procedure THOSxPCheckupServiceListFrame.RefreshData;
begin
  AddButtonLogview(JvNavPanelHeader1,'"ckup_service"','');

  ServiceCDs.Data := Hosxp_getdataset('select s.ckup_service_name, s.ckup_service_id '+
  ' ,count(d.ckup_service_id) cc from ckup_service s '+
  ' left outer join ckup_service_detail d  on s.ckup_service_id = d.ckup_service_id '+
  ' group by s.ckup_service_name, s.ckup_service_id ,d.ckup_service_id ');
end;

procedure THOSxPCheckupServiceListFrame.SearchData;
begin
   ServiceCDs.Filter := ' ckup_service_name like '+QuotedStr('%'+cxTextEdit1.Text+'%');
   ServiceCDs.Filtered := false;
   ServiceCDs.Filtered := true;
   if cxTextEdit1.Text = '' then
      ServiceCDs.Filtered := false;
end;
initialization
THOSxPCheckupServiceListFrame.classname;
end.
