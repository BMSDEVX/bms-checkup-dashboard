unit HOSxPCheckupCompanyPositionManagerMainFrameUnit;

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

type
  THOSxPCheckupCompanyPositionManagerMainFrame = class(TFrame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    CompanyPositionCDS: TClientDataSet;
    CompanyPosittionDS: TDataSource;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
     procedure RefreshData;
  end;

implementation

uses BMSCheckupDMU, HOSxPDMU, HOSxPCheckupCompanyPositionManagerMainEntryFormUnit;

{$R *.dfm}

procedure THOSxPCheckupCompanyPositionManagerMainFrame.cxButton1Click(
  Sender: TObject);
begin
   try
   HOSxPCheckupCompanyPositionManagerMainEntryForm :=
     THOSxPCheckupCompanyPositionManagerMainEntryForm.Create(application);
   HOSxPCheckupCompanyPositionManagerMainEntryForm.CompanyPositionID :=0;
   HOSxPCheckupCompanyPositionManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupCompanyPositionManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupCompanyPositionManagerMainFrame.cxButton2Click(
  Sender: TObject);
begin
  if CompanyPositionCDS.RecordCount = 0 then
 Exit;

 try
   HOSxPCheckupCompanyPositionManagerMainEntryForm :=
     THOSxPCheckupCompanyPositionManagerMainEntryForm.Create(application);
   HOSxPCheckupCompanyPositionManagerMainEntryForm.CompanyPositionID :=
     CompanyPositionCDS.FieldByName('ckup_comp_position_id').AsInteger;
   HOSxPCheckupCompanyPositionManagerMainEntryForm.ShowModal;
 finally
   HOSxPCheckupCompanyPositionManagerMainEntryForm.Free;

 end;
 RefreshData;
end;

procedure THOSxPCheckupCompanyPositionManagerMainFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupCompanyPositionManagerMainFrame.RefreshData;
begin
   CompanyPositionCDS.Data := hosxp_getdataset('select * from ckup_comp_position');
end;
  initialization
THOSxPCheckupCompanyPositionManagerMainFrame.classname;
end.
