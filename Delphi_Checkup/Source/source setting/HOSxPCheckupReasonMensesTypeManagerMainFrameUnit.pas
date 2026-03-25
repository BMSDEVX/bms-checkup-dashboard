unit HOSxPCheckupReasonMensesTypeManagerMainFrameUnit;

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
  THOSxPCheckupReasonMensesTypeManagerMainFrame = class(TFrame)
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

uses BMSCheckupDMU, HOSxPDMU  ,
  HOSxPCheckupReasonMensesTypeManagerMainEntryFormUnit;

{$R *.dfm}

procedure THOSxPCheckupReasonMensesTypeManagerMainFrame.cxButton1Click(
  Sender: TObject);
begin
 try
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm :=
     THOSxPCheckupReasonMensesTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.ServiceTypeID :=0;
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.Free;

 end;
  RefreshData;
end;

procedure THOSxPCheckupReasonMensesTypeManagerMainFrame.cxButton2Click(
  Sender: TObject);
begin
 if ServiceTypeCDS.RecordCount = 0 then
 Exit;

 try
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm :=
     THOSxPCheckupReasonMensesTypeManagerMainEntryForm.Create(application);
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.ServiceTypeID :=
     ServiceTypeCDS.FieldByName('ckup_reason_menses_type_id').AsInteger;
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupReasonMensesTypeManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupReasonMensesTypeManagerMainFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupReasonMensesTypeManagerMainFrame.RefreshData;
begin
    ServiceTypeCDS.Data := hosxp_getdataset('select * from ckup_reason_menses_type');
end;
   initialization
THOSxPCheckupReasonMensesTypeManagerMainFrame.classname;
end.
