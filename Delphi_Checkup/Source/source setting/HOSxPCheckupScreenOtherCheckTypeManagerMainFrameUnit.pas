unit HOSxPCheckupScreenOtherCheckTypeManagerMainFrameUnit;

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
  THOSxPCheckupScreenOtherCheckTypeManagerMainFrame = class(TFrame)
    cxGroupBox1: TcxGroupBox;
    ServiceTypeCDS: TClientDataSet;
    ServiceTypeDS: TDataSource;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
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

uses BMSCheckupDMU, HOSxPDMU,
  HOSxPCheckupScreenOtherCheckTypeManagerMainEntryFormUnit;

{$R *.dfm}

procedure THOSxPCheckupScreenOtherCheckTypeManagerMainFrame.cxButton1Click(
  Sender: TObject);
begin
 try
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm :=
     THOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.ServiceTypeID :=0;
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupScreenOtherCheckTypeManagerMainFrame.cxButton2Click(
  Sender: TObject);
begin
 if ServiceTypeCDS.RecordCount = 0 then
 Exit;

 try
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm :=
     THOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.ServiceTypeID :=
     ServiceTypeCDS.FieldByName('ckup_scr_other_chk_type_id').AsInteger;
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupScreenOtherCheckTypeManagerMainFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupScreenOtherCheckTypeManagerMainFrame.RefreshData;
begin
    ServiceTypeCDS.Data := hosxp_getdataset('select * from ckup_scr_other_chk_type');
end;
   initialization
THOSxPCheckupScreenOtherCheckTypeManagerMainFrame.classname;
end.
