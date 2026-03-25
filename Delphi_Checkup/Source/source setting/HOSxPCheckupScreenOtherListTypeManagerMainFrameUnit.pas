unit HOSxPCheckupScreenOtherListTypeManagerMainFrameUnit;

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
  THOSxPCheckupScreenOtherListTypeManagerMainFrame = class(TFrame)
    cxGroupBox1: TcxGroupBox;
    ServiceTypeCDS: TClientDataSet;
    ServiceTypeDS: TDataSource;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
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

uses BMSCheckupDMU, HOSxPDMU,
  HOSxPCheckupScreenOtherListTypeManagerMainEntryFormUnit;

{$R *.dfm}

procedure THOSxPCheckupScreenOtherListTypeManagerMainFrame.cxButton1Click(
  Sender: TObject);
begin
 try
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm :=
     THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.ServiceTypeID :=0;
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainFrame.cxButton2Click(
  Sender: TObject);
begin
 if ServiceTypeCDS.RecordCount = 0 then
 Exit;

 try
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm :=
     THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.ServiceTypeID :=
     ServiceTypeCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger;
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupScreenOtherListTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainFrame.RefreshData;
begin
    ServiceTypeCDS.Data := hosxp_getdataset('select * from ckup_scr_other_list_type');
end;
  initialization
THOSxPCheckupScreenOtherListTypeManagerMainFrame.classname;
end.
