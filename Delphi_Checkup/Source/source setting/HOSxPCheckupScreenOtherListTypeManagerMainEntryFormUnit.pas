unit HOSxPCheckupScreenOtherListTypeManagerMainEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit, cxLabel,
  cxTextEdit, cxDBEdit, StdCtrls, cxButtons, ExtCtrls, JvExControls,
  JvNavigationPane, DB, DBClient;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupScreenOtherListTypeManagerMainEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxDBTextEdit1: TcxDBTextEdit;
    label1: TcxLabel;
    serviceCDS: TClientDataSet;
    ServiceDS: TDataSource;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FServiceTypeID: integer;
    procedure SetServiceTypeID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ServiceTypeID : integer read FServiceTypeID write SetServiceTypeID;
  end;

var
  HOSxPCheckupScreenOtherListTypeManagerMainEntryForm: THOSxPCheckupScreenOtherListTypeManagerMainEntryForm;

implementation

uses BMSCheckupDMU, HOSxPDMU;
{$R *.dfm}

procedure THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.cxButton1Click(
  Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.cxButton2Click(
  Sender: TObject);
begin
 if serviceCDS.State in [dsinsert,dsedit] then
     serviceCDS.Post;

 if serviceCDS.ChangeCount > 0 then
    hosxp_updatedelta(serviceCDS.Delta,'select * from  ckup_scr_other_list_type '+
    ' where ckup_scr_other_list_type_id = '''+inttostr(FServiceTypeID)+''' ');

 Close;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.cxButton3Click(
  Sender: TObject);
begin
 if MessageDlg('ท่านต้องการลบใช่หรือไม่ ? ',mtWarning,mbOKCancel,0) = mrCancel then
     Exit;

 if serviceCDS.State in [dsinsert,dsedit] then
     serviceCDS.cancel;

 if serviceCDS.RecordCount > 0 then
     serviceCDS.Delete;

 if serviceCDS.ChangeCount > 0 then
    hosxp_updatedelta(serviceCDS.Delta,'select * from ckup_scr_other_list_type '+
    ' where ckup_scr_other_list_type_id = '''+inttostr(FServiceTypeID)+''' ');

 Close;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.FormClose(
  Sender: TObject; var Action: TCloseAction);
begin
 Action := cafree;
end;

procedure THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.SetServiceTypeID(
  const Value: integer);
begin
  FServiceTypeID := Value;
  if FServiceTypeID = 0 then
    repeat
       FServiceTypeID:= GetSerialNumber('ckup_scr_other_list_type_id');
    until getsqldata('select count(*) from  ckup_scr_other_list_type '+
    ' where ckup_scr_other_list_type_id = '''+IntToStr(FServiceTypeID )+''' ') = 0 ;

  serviceCDS.Data := hosxp_getdataset('select * from ckup_scr_other_list_type '+
                  ' where ckup_scr_other_list_type_id = '''+IntToStr(FServiceTypeID)+'''  ');

  if serviceCDS.RecordCount > 0 then
     serviceCDS.Edit
  else begin
   serviceCDS.Append;
   serviceCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger  :=
       FServiceTypeID
  end;

end;
   initialization
THOSxPCheckupScreenOtherListTypeManagerMainEntryForm.classname;
end.

