unit HOSxPCheckupServiceTypeManagerMainFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGroupBox,
  Menus, StdCtrls, cxButtons, DBClient, JvExControls, JvNavigationPane,
  ExtCtrls, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupServiceTypeManagerMainFrame = class(TFrame)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    ServiceTypeCDS: TClientDataSet;
    ServiceTypeDS: TDataSource;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshData;
  end;

implementation

uses BMSCheckupDMU, HOSxPDMU, HOSxPCheckupServiceTypeManagerMainEntryFormUnit;

{$R *.dfm}

procedure THOSxPCheckupServiceTypeManagerMainFrame.cxButton1Click(
  Sender: TObject);
begin
 try
   HOSxPCheckupServiceTypeManagerMainEntryForm :=
     THOSxPCheckupServiceTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupServiceTypeManagerMainEntryForm.ServiceTypeID :=0;
   HOSxPCheckupServiceTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupServiceTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupServiceTypeManagerMainFrame.cxButton2Click(
  Sender: TObject);
begin
 if ServiceTypeCDS.RecordCount = 0 then
 Exit;

 try
   HOSxPCheckupServiceTypeManagerMainEntryForm :=
     THOSxPCheckupServiceTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupServiceTypeManagerMainEntryForm.ServiceTypeID :=
     ServiceTypeCDS.FieldByName('ckup_service_type_id').AsInteger;
   HOSxPCheckupServiceTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupServiceTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupServiceTypeManagerMainFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupServiceTypeManagerMainFrame.RefreshData;
begin
    ServiceTypeCDS.Data := hosxp_getdataset('select * from ckup_service_type');
end;
   initialization
THOSxPCheckupServiceTypeManagerMainFrame.classname;
end.
