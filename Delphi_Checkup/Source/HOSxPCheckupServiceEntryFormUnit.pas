unit HOSxPCheckupServiceEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGroupBox,
  JvExControls, JvNavigationPane, Menus, cxLabel, cxTextEdit, StdCtrls,
  cxButtons, ExtCtrls, cxDBEdit, DBClient, cxCheckBox, cxDBLookupComboBox,
  JvValidators, JvComponentBase, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, siComp, siLangRT, cxImageComboBox, siauto, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupServiceEntryForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGroupBox1: TcxGroupBox;
    Panel1: TPanel;
    CloseButton: TcxButton;
    SaveButton: TcxButton;
    DeleteButton: TcxButton;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    serviceCDS: TClientDataSet;
    ServiceDS: TDataSource;
    DetailCDS: TClientDataSet;
    DetailDS: TDataSource;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    tmpNondrugDS: TDataSource;
    cxGroupBox2: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    RoomCDS: TClientDataSet;
    RoomDS: TDataSource;
    cxTextEdit1: TcxTextEdit;
    siLangRT1: TsiLangRT;
    cxButton1: TcxButton;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    allTypeCDS: TClientDataSet;
    allTypeDS: TDataSource;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid1Enter(Sender: TObject);
    procedure DetailCDSBeforePost(DataSet: TDataSet);
    procedure CloseButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure cxGrid1DBTableView1Column3PropertiesInitPopup(Sender: TObject);
    procedure serviceCDSBeforePost(DataSet: TDataSet);
    procedure cxGrid2Enter(Sender: TObject);
    procedure RoomCDSBeforePost(DataSet: TDataSet);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1Column4PropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    FSErviceID: integer;
    FItemName : string;
    procedure SetSErviceID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }

    property SErviceID : integer read FSErviceID write SetSErviceID;

  end;

var
  HOSxPCheckupServiceEntryForm: THOSxPCheckupServiceEntryForm;

implementation
uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit,
 BMSApplicationUtil;
{$R *.dfm}

procedure THOSxPCheckupServiceEntryForm.CloseButtonClick(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupServiceEntryForm.SaveButtonClick(Sender: TObject);
begin

 CheckSave(JvValidators1);
 if not JvValidators1.Validate then
 begin
   ShowMessage(BMSCheckupDM.JvValidationSummary1.Summaries.Text);
   Exit;
 end;

 if serviceCDS.State in [dsinsert,dsedit] then
     serviceCDS.Post;

 if serviceCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(serviceCDS,'select * from ckup_service '+
           ' where ckup_service_id = '''+IntToStr(FSErviceID)+'''  ','','',FSErviceID);
    serviceCDS.MergeChangeLog;
 end;

 if DetailCDS.State in [dsinsert,dsedit] then
     DetailCDS.Post;

 if DetailCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(DetailCDS,'select * from ckup_service_detail '+
     ' where ckup_service_id = '''+IntToStr(FSErviceID)+''' ','','',FSErviceID);
    DetailCDS.MergeChangeLog;
 end;

 if serviceCDS.State in [dsinsert,dsedit] then
     serviceCDS.Post;

 if serviceCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(serviceCDS,'select * from ckup_service '+
           ' where ckup_service_id = '''+IntToStr(FSErviceID)+'''  ','','',FSErviceID);
    serviceCDS.MergeChangeLog;
 end;

 if Roomcds.State in [dsinsert,dsedit] then
     Roomcds.Post;

 if Roomcds.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(Roomcds,'select * from ckup_room_service '+
     ' where ckup_service_id = '''+IntToStr(FSErviceID)+''' ','','',FSErviceID);
    RoomCDS.MergeChangeLog;
 end;


 Close;

end;

procedure THOSxPCheckupServiceEntryForm.DeleteButtonClick(Sender: TObject);
begin
 if MessageDlg('ท่านต้องการลบบริการตรวจ#13ใช้หรือไม่ ? ',mtWarning,mbOKCancel,0)= mrCancel then
    Exit;

 if serviceCDS.State in [dsinsert,dsedit] then
     serviceCDS.cancel;

 if serviceCDS.RecordCount > 0 then
    serviceCDS.Delete;


 if DetailCDS.State in [dsinsert,dsedit] then
     DetailCDS.cancel;

 while not DetailCDS.Eof do
 begin
     DetailCDS.Delete;
 end;

 if serviceCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(serviceCDS,'select * from ckup_service '+
           ' where ckup_service_id = '''+IntToStr(FSErviceID)+'''  ','','',FSErviceID);
    serviceCDS.MergeChangeLog;
 end;

 if DetailCDS.ChangeCount > 0 then
 begin
    HOSxP_UpdateDelta_log(DetailCDS,'select * from ckup_service_detail '+
     ' where ckup_service_id = '''+IntToStr(FSErviceID)+''' ','','',FSErviceID);
    serviceCDS.MergeChangeLog;

 end;

 Close;
end;

procedure THOSxPCheckupServiceEntryForm.cxButton1Click(Sender: TObject);
begin
   SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_service","ckup_service","ckup_service_id","ckup_service_name"',
     IntToStr(fserviceID)]);
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
   AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid1DBTableView1Column3PropertiesInitPopup(
  Sender: TObject);
  var DetailLookupCDS : TClientDataSet;
begin
     DetailLookupCDS := TClientDataSet.Create(nil);

   case  DetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger of
    1 : begin
        DetailLookupCDS.Data := HOSxP_GetDataSet('select icode, name '+
           ' from nondrugitems '+
           ' where icode is not null '+
           ' and istatus = "Y" ');
    end;
    2 :   begin
        DetailLookupCDS.Data := HOSxP_GetDataSet(' select l.icode, l.lab_items_name ' +
           ' as name from lab_items l, nondrugitems n '+
           ' where l.icode = n.icode and n.istatus = "Y"'+
           ' and n.icode is not null ');
    end;
    3 : begin
        DetailLookupCDS.Data := HOSxP_GetDataSet('select s.group_icode as icode, ' +
        ' s.lab_items_sub_group_name as name '+
        ' from lab_items_sub_group s,  nondrugitems n '+
        ' where s.group_icode = n.icode and n.istatus = "Y" '+
        ' and s.group_icode is not null ');
    end;
    4 : begin
        DetailLookupCDS.Data := HOSxP_GetDataSet('select  x.icode, ' +
        ' x.xray_items_name as name '+
        ' from xray_items x,  nondrugitems n '+
        ' where x.icode = n.icode and n.istatus = "Y" '+
        ' and x.icode is not null ');
    end;

  end;
    tmpNondrugDS.DataSet := DetailLookupCDS;
    TcxDBLookupComboBox(sender).Properties.ListSource := tmpNondrugDS;
    //DetailLookupCDS.Free;
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid1DBTableView1Column4PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  if DetailCDS.RecordCount > 0 then
  begin
    if MessageDlg('ลบรายการ ?',mtConfirmation,mbOKCancel,0) = mrOk then
       DetailCDS.Delete;
  end;
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid1DBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if AItem.Name = 'cxGrid1DBTableView1Column4' then
    if DetailCDS.RecordCount > 0 then
    begin
      if MessageDlg('ลบรายการ ?',mtConfirmation,mbOKCancel,0) = mrOk then
      if DetailCDS.State in [dsBrowse,dsedit] then
           DetailCDS.Delete;
      AAllow := false;
    end;
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid1Enter(Sender: TObject);
begin
 if DetailCDS.RecordCount = 0 then
    DetailCDS.Append
 else DetailCDS.Edit;
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupServiceEntryForm.cxGrid2Enter(Sender: TObject);
begin
  if RoomCDS.active then
     RoomCDS.Append;
end;

procedure THOSxPCheckupServiceEntryForm.cxTextEdit1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_ESCAPE then
    Exit;
    FItemName := '';
   SearchDialogShow(cxTextEdit1,Mouse.CursorPos.x,Mouse.CursorPos.Y,
    'icode','name','nondrugitems') ;

    if cxTextEdit1.Text <> '' then
    begin
       DetailCDS.Append;
       FItemName := cxTextEdit1.TextHint;
       DetailCDS.FieldByName('nondrug_icode').AsString := cxTextEdit1.Text;
       DetailCDS.Post;
    end;
    cxTextEdit1.Text := '';
    cxTextEdit1.TextHint := '';
end;

procedure THOSxPCheckupServiceEntryForm.DetailCDSBeforePost(DataSet: TDataSet);
var strlist : TStringList;
   ckTypeid : integer;
begin

 if DataSet.State in [dsinsert] then
 begin
  repeat
    DataSet.FieldByName('ckup_service_detail_id').AsInteger :=  GetSerialNumber(
      'ckup_service_detail_id');
  until getsqldata('select count(*) from ckup_service_detail '+
  ' where ckup_service_detail_id = '''+
     DataSet.FieldByName('ckup_service_detail_id').Asstring+''' ') = 0;
 end;
  ckTypeid := Null;
  DataSet.FieldByName('ckup_service_id').AsInteger := FSErviceID;
  DataSet.FieldByName('ckup_prog_detail_type_id').AsInteger := checkProgDetailType(DataSet.FieldByName(
    'nondrug_icode').AsString).DetailTypeID;

  ckTypeid := DataSet.FieldByName('ckup_prog_detail_type_id').AsInteger;
 if (ckTypeid = 2) or (ckTypeid = 3) or (ckTypeid = 4) then
  DataSet.FieldByName('ckup_service_items_code').AsInteger := StrToInt(checkProgDetailTypeCode(DataSet.FieldByName(
    'nondrug_icode').AsString,IntToStr(ckTypeid),FItemName));

  DataSet.FieldByName('detail_item_code').asstring := IntToStr( DataSet.FieldByName('ckup_prog_detail_type_id').AsInteger)+'_'+
      IntToStr( DataSet.FieldByName('ckup_service_items_code').AsInteger);
  FItemName := '';

end;

procedure THOSxPCheckupServiceEntryForm.FormCreate(Sender: TObject);
begin
   allTypeCDS.Data := hosxp_getdataset('select lab_items_name as newname ,concat(2,''_'',lab_items_code)as code from lab_items '+
   ' union select lab_items_sub_group_name as newname ,concat(3,''_'',lab_items_sub_group_code) as code from lab_items_sub_group '+
   ' union select xray_items_name as newname ,concat(4,''_'',xray_items_code) as code from xray_items ');
end;


procedure THOSxPCheckupServiceEntryForm.RoomCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
 begin
  repeat
    DataSet.FieldByName('ckup_room_service_id').AsInteger :=  GetSerialNumber(
      'ckup_room_service_id');
  until getsqldata('select count(*) from ckup_room_service '+
  ' where ckup_room_service_id = '''+
    IntToStr(DataSet.FieldByName('ckup_room_service_id').AsInteger)+'''') = 0;
 end;
  DataSet.FieldByName('ckup_service_id').AsInteger := FSErviceID;

end;

procedure THOSxPCheckupServiceEntryForm.serviceCDSBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('staff').AsString := UserName;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure THOSxPCheckupServiceEntryForm.SetSErviceID(const Value: integer);
begin
  FSErviceID := Value;

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','ADD') or
    CanOfficerTaskAccess('CHECKUP_REPORT','EDIT');
  DeleteButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','DELETE');

  if FSErviceID = 0 then
     repeat
       FSErviceID := GetSerialNumber('ckup_service_id');
     until getsqldata('select count(*) from ckup_service '+
           ' where ckup_service_id = '''+IntToStr(FSErviceID)+'''  ') = 0;

     serviceCDS.Data := hosxp_getdataset('select * from ckup_service '+
           ' where ckup_service_id = '''+IntToStr(FSErviceID)+'''  ');

     if serviceCDS.RecordCount > 0 then
         serviceCDS.Edit
     else begin
       serviceCDS.Append;
       serviceCDS.FieldByName('ckup_service_id').AsInteger := FSErviceID;
       serviceCDS.FieldByName('ckup_service_active').AsString := 'Y';
     end;

     DetailCDS.Data := hosxp_getdataset('select ckup_service_detail.*,concat(ckup_prog_detail_type_id,''_'',ckup_service_items_code)as detail_item_code from ckup_service_detail '+
     ' where ckup_service_id = '''+IntToStr(FSErviceID)+''' ');

end;
 initialization
THOSxPCheckupServiceEntryForm.classname;
end.
