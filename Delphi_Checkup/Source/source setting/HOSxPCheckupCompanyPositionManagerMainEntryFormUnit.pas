unit HOSxPCheckupCompanyPositionManagerMainEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit, cxLabel,
  cxTextEdit, cxDBEdit, StdCtrls, cxButtons, ExtCtrls, JvExControls,
  JvNavigationPane, DB, DBClient;

type
  THOSxPCheckupCompanyPositionManagerMainEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    label1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    CompanyPositionCDS: TClientDataSet;
    CompanyPositionDS: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    FCompanyPositionID: integer;
    procedure SetCompanyPositionID(const Value: integer);
    { Private declarations }
  public
    property CompanyPositionID : integer read FCompanyPositionID write SetCompanyPositionID;
    { Public declarations }
  end;

var
  HOSxPCheckupCompanyPositionManagerMainEntryForm: THOSxPCheckupCompanyPositionManagerMainEntryForm;

implementation

uses BMSCheckupDMU, HOSxPDMU;

{$R *.dfm}

procedure THOSxPCheckupCompanyPositionManagerMainEntryForm.cxButton1Click(
  Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupCompanyPositionManagerMainEntryForm.cxButton2Click(
  Sender: TObject);
begin
    if CompanyPositionCDS.State in [dsinsert,dsedit] then
     CompanyPositionCDS.Post;

 if CompanyPositionCDS.ChangeCount > 0 then
    hosxp_updatedelta(CompanyPositionCDS.Delta,'select * from ckup_comp_position '+
    ' where ckup_comp_position_id = '''+inttostr(FCompanyPositionID)+''' ');

 Close;
end;

procedure THOSxPCheckupCompanyPositionManagerMainEntryForm.cxButton3Click(
  Sender: TObject);
begin
    if MessageDlg('ท่านต้องการลบใช่หรือไม่ ? ',mtWarning,mbOKCancel,0) = mrCancel then
     Exit;

 if CompanyPositionCDS.State in [dsinsert,dsedit] then
     CompanyPositionCDS.cancel;

 if CompanyPositionCDS.RecordCount > 0 then
     CompanyPositionCDS.Delete;

 if CompanyPositionCDS.ChangeCount > 0 then
    hosxp_updatedelta(CompanyPositionCDS.Delta,'select * from ckup_comp_position '+
    ' where ckup_comp_position_id = '''+inttostr(FCompanyPositionID)+''' ');

 Close;
end;

procedure THOSxPCheckupCompanyPositionManagerMainEntryForm.FormClose(
  Sender: TObject; var Action: TCloseAction);
begin
   Action := cafree;
end;

procedure THOSxPCheckupCompanyPositionManagerMainEntryForm.SetCompanyPositionID(
  const Value: integer);
begin
   FCompanyPositionID := Value;
  if FCompanyPositionID = 0 then
    repeat
       FCompanyPositionID:= GetSerialNumber('ckup_comp_position_id');
    until getsqldata('select count(*) from ckup_comp_position '+
    ' where ckup_comp_position_id = '''+IntToStr(FCompanyPositionID )+''' ') = 0 ;

  CompanyPositionCDS.Data := hosxp_getdataset('select * from ckup_comp_position '+
  ' where ckup_comp_position_id = '''+IntToStr(FCompanyPositionID)+''' ');

  if CompanyPositionCDS.RecordCount > 0 then
     CompanyPositionCDS.Edit
  else begin
   CompanyPositionCDS.Append;
   CompanyPositionCDS.FieldByName('ckup_comp_position_id').AsInteger  :=
       FCompanyPositionID
  end;
end;
  initialization
THOSxPCheckupCompanyPositionManagerMainEntryForm.classname;
end.
