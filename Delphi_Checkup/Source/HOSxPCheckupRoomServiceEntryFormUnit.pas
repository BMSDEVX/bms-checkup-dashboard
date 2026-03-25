unit HOSxPCheckupRoomServiceEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, JvExControls, JvNavigationPane, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinsDefaultPainters, StdCtrls,
  cxButtons, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, DB, cxDBData,
  cxLabel, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxGroupBox, DBClient,
  JvValidators, JvComponentBase, siComp, siLangRT, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupRoomServiceEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    CloseButton: TcxButton;
    DeleteButton: TcxButton;
    SaveButton: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    RoomCDS: TClientDataSet;
    RoomDS: TDataSource;
    SErviceCDS: TClientDataSet;
    ServiceDS: TDataSource;
    LabRoomCDS: TClientDataSet;
    LabRoomDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    cxLookupComboBox2: TcxLookupComboBox;
    cxLabel2: TcxLabel;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    siLangRT1: TsiLangRT;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure CloseButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1Enter(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure cxLookupComboBox1Enter(Sender: TObject);
    procedure RoomCDSBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
  private
    FRoomServID: integer;
    FDepcode: string;

    procedure SetDepcode(const Value: string);
    { Private declarations }
  public
    { Public declarations }

    property Depcode : string read FDepcode write SetDepcode;
  end;

var
  HOSxPCheckupRoomServiceEntryForm: THOSxPCheckupRoomServiceEntryForm;

implementation

uses BMSCheckupDMU, HOSxPDMU, ApplicationLanguageModuleUnit,
 BMSApplicationUtil;

{$R *.dfm}

procedure THOSxPCheckupRoomServiceEntryForm.CloseButtonClick(Sender: TObject);
begin

  Close;
end;

procedure THOSxPCheckupRoomServiceEntryForm.DeleteButtonClick(Sender: TObject);
begin
  if MessageDlg('ท่านต้องการลบใช่หรือไม่? ',mtWarning,mbOKCancel,2) = mrCancel then
      Exit;

  if RoomCDS.State in [dsedit,dsinsert] then
     RoomCDS.Cancel;

  repeat
     RoomCDS.Delete;
  until RoomCDS.RecordCount = 0 ;

  if RoomCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(RoomCDS,'select * from ckup_room_service '+
               ' where depcode = '''+FDepcode+''' ','','',FDepcode);
     RoomCDS.MergeChangeLog;
  end;

 Close;
end;

procedure THOSxPCheckupRoomServiceEntryForm.SaveButtonClick(Sender: TObject);
begin
 CheckSave(JvValidators1);
 if not JvValidators1.Validate then
 begin
   MessageDlg(BMSCheckupDM.JvValidationSummary1.Summaries.Text
    ,mtError,[mbok],0);
   Exit;
 end;

 if RoomCDS.State in [dsinsert, dsedit] then
     RoomCDS.Post;
 if RoomCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(RoomCDS,'select * from ckup_room_service '+
               ' where  depcode = '''+FDepcode+''' ','','',FDepcode);
    RoomCDS.MergeChangeLog;
 end;

 Close;
end;

procedure THOSxPCheckupRoomServiceEntryForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupRoomServiceEntryForm.cxGrid1Enter(Sender: TObject);
begin
  if RoomCDS.RecordCount = 0 then
     RoomCDS.Append;
end;

procedure THOSxPCheckupRoomServiceEntryForm.cxLookupComboBox1Enter(
  Sender: TObject);
begin
  if RoomCDS.RecordCount > 0 then
     cxLookupComboBox1.Properties.ReadOnly := true
  else begin
   cxLookupComboBox1.Properties.ReadOnly := false;
   BMSCheckupDM.KSKDepCDS.Data :=
        hosxp_getdataset('select * from kskdepartment ');
  end;

end;

procedure THOSxPCheckupRoomServiceEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := cafree;
end;

procedure THOSxPCheckupRoomServiceEntryForm.FormCreate(Sender: TObject);
begin
  LabRoomCDS.Data := hosxp_getdataset('select * from lab_room');
end;

procedure THOSxPCheckupRoomServiceEntryForm.RoomCDSBeforePost(
  DataSet: TDataSet);
begin
   if DataSet.State in [dsinsert,dsedit] then
  begin
   repeat
     FRoomServID := GetSerialNumber('ckup_room_service_id');
     DataSet.FieldByName('ckup_room_service_id').AsInteger := FRoomServID;
   until GetSQLData('select count(*) from ckup_room_service '+
         ' where ckup_room_service_id = '''+IntToStr(FRoomServID)+''' ') = 0;
  end;

  DataSet.FieldByName('depcode').AsString := getsqldata('select depcode from kskdepartment '+
  ' where department ='''+cxLookupComboBox1.Text+''' ');
end;

procedure THOSxPCheckupRoomServiceEntryForm.SetDepcode(const Value: string);
begin
  FDepcode := Value;
  FDepcode := Trim(FDepcode);

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

 SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
                    or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT');
 DeleteButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','DELETE');


  ExecuteRTTIFunction('HOSxPCheckupStandardHOSxPXE4FrameUnit.THOSxPCheckupStandardHOSxPXE4Frame',
    'AddButtonLogViewClass',[JvNavPanelHeader1,'"ckup_room_service"',FDepcode]);


  SErviceCDS.Data := hosxp_getdataset('select * from ckup_service where ' +
    'ckup_service_active = ''Y'' ');

  RoomCDS.Data := hosxp_getdataset('select * from ckup_room_service '+
               ' where rtrim(depcode) = '''+FDepcode+''' ');

  if RoomCDS.RecordCount > 0 then
  begin
      BMSCheckupDM.KSKDepCDS.Data :=
        HOSxP_GetDataSet_Cache('select * from kskdepartment '+
         ' where rtrim(depcode) = '''+FDepcode+''' ',BMSCheckupDM.KSKDepCDS );
      cxLookupComboBox1.ItemIndex := 0;
  end
  else  BMSCheckupDM.KSKDepCDS.Data :=
        HOSxP_GetDataSet_Cache('select * from kskdepartment ',BMSCheckupDM.KSKDepCDS);

end;


initialization
THOSxPCheckupRoomServiceEntryForm.classname;
end.
