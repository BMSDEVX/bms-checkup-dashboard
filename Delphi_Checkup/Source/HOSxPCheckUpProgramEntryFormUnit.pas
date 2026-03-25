unit HOSxPCheckUpProgramEntryFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, JvExControls, JvNavigationPane, StdCtrls,
  cxButtons, ExtCtrls, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, DBClient, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxDBEdit,
  cxLabel, cxDropDownEdit, cxCalendar, cxMaskEdit, cxSpinEdit, cxTextEdit,
  cxGroupBox, cxDBLookupComboBox, cxSplitter, cxLookupEdit, cxDBLookupEdit,
  cxCalc, dxScreenTip, dxCustomHint, cxHint, cxCheckBox, cxNavigator,
  JvValidators, JvComponentBase, ApplicationLanguageModuleUnit, siComp, siLangRT,
  cxRadioGroup,siauto, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckUpProgramEntryForm = class(TForm)
    Panel1: TPanel;
    CloseButton: TcxButton;
    DeleteButton: TcxButton;
    SaveButton: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGroupBox1: TcxGroupBox;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    ProgramHeadCDS: TClientDataSet;
    ProgramHeadDS: TDataSource;
    ProgramDetailCDS: TClientDataSet;
    ProgramDetailDS: TDataSource;
    nondrugCDS: TClientDataSet;
    nondrugDS: TDataSource;
    roomDS: TDataSource;
    roomCDS: TClientDataSet;
    cxCurrencyEdit1: TcxCurrencyEdit;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    serviceDS: TDataSource;
    serviceCDS: TClientDataSet;
    ProgServDS: TDataSource;
    ProgServCDS: TClientDataSet;
    cxDBTextEdit2: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    cxCurrencyEdit2: TcxCurrencyEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    IncomeDS: TDataSource;
    cxButton4: TcxButton;
    cxGroupBox2: TcxGroupBox;
    Splitter1: TSplitter;
    IncomeCDS: TClientDataSet;
    JvValidators1: TJvValidators;
    JvRequiredFieldValidator1: TJvRequiredFieldValidator;
    JvRequiredFieldValidator2: TJvRequiredFieldValidator;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGroupBox3: TcxGroupBox;
    cxGrid3: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3Level1: TcxGridLevel;
    cxGrid3DBTableView1Column1: TcxGridDBColumn;
    cxGrid3DBTableView1Column2: TcxGridDBColumn;
    Splitter2: TSplitter;
    cxTextEdit1: TcxTextEdit;
    cxCheckBox1: TcxCheckBox;
    PopupItemsDelete: TPopupMenu;
    N1: TMenuItem;
    PopupService: TPopupMenu;
    N2: TMenuItem;
    siLangRT1: TsiLangRT;
    cxButton5: TcxButton;
    cxButton1: TcxButton;
    cxLabel9: TcxLabel;
    cxDBCheckBox3: TcxDBCheckBox;
    cxGrid3DBTableView1Column3: TcxGridDBColumn;
    cxDBCheckBox4: TcxDBCheckBox;
    cxGrid3DBTableView1Column4: TcxGridDBColumn;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBCheckBox2: TcxDBCheckBox;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxDBRadioGroup2: TcxDBRadioGroup;
    cxGrid3DBTableView1Column5: TcxGridDBColumn;
    alldetailTypeCDS: TClientDataSet;
    alldetailTypeDS: TDataSource;
    cxGroupBox4: TcxGroupBox;
    cxLabel8: TcxLabel;
    cxDBCheckBox5: TcxDBCheckBox;
    cxComboBox1: TcxComboBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    paidstCDS: TClientDataSet;
    paidstDS: TDataSource;
    procedure CloseButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SaveButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure cxGrid1DBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure ProgramHeadCDSBeforePost(DataSet: TDataSet);
    procedure cxCurrencyEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxButton4Click(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxDBTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxGrid3DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGrid3DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxDBCheckBox2Click(Sender: TObject);
    procedure cxDBCheckBox3PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBCheckBox5Click(Sender: TObject);
    procedure cxDBCheckBox6PropertiesChange(Sender: TObject);
  private
    FNonDrugICode : String;
    FProgramID: integer;
    procedure setProgramID(const Value: integer);
    procedure SetListBodyMedical(nondrugIcode : string);
    procedure FillterRecord;
    procedure SumPriceDetail;
    { Private declarations }
  public
    { Public declarations }
    property ProgramID : integer read FProgramID write setProgramID;

  end;

var
  HOSxPCheckUpProgramEntryForm: THOSxPCheckUpProgramEntryForm;

implementation

uses  HOSxPDMU,
   thaidate,HOSxPCheckupSelectItemsFormUnit, BMSApplicationUtil, BMSCheckupDMU;

{$R *.dfm}

{ TCheckUpProgramEntry }

procedure THOSxPCheckUpProgramEntryForm.CloseButtonClick(Sender: TObject);
begin
 close;
end;

procedure THOSxPCheckUpProgramEntryForm.DeleteButtonClick(Sender: TObject);
begin
  if ProgramDetailCDS.RecordCount = 0 then
     Exit;

 if GetSQLData('select count(*) from ckup_ovst '+
 ' where ckup_prog_id = '''+IntToStr(FProgramID)+'''') > 0 then
 begin
   MessageDlg('ไม่สามารถลบได้ มีการใช้ Package ไปแล้ว!!',mtWarning,[mbok],0);
   Exit;
 end;

 if MessageDlg('ท่านต้องการลบ ใช่หรือไม่ ? ',mtWarning,mbOKCancel,MB_OKCANCEL) = mrCancel then
   exit;


  if ProgramHeadCDS.State in [dsedit,dsinsert] then
     ProgramHeadCDS.cancel;
  if ProgramHeadCDS.RecordCount > 0 then
     ProgramHeadCDS.Delete;
  if ProgramHeadCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta(ProgramHeadCDS.Delta,'select * from ckup_prog '+
     ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ');

   while not ProgramDetailCDS.eof do
   begin
      ProgramDetailCDS.Delete;
   end;

   while not ProgServCDS.eof do
   begin
      ProgServCDS.Delete;
   end;

  if ProgramDetailCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta(ProgramDetailCDS.Delta,'select * from ckup_prog_detail '+
     ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ');

   if ProgServCDS.ChangeCount > 0 then
     HOSxP_UpdateDelta(ProgServCDS.Delta,'select * from ckup_prog_service '+
     ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ');

  close;
end;

procedure THOSxPCheckUpProgramEntryForm.SaveButtonClick(Sender: TObject);
var tc : TClientDataSet;
begin
  tc := TClientDataSet.Create(nil);
  cxTextEdit1.Text := cxDBCurrencyEdit1.Text;
  CheckSave(JvValidators1);

  if not JvValidators1.Validate then
  begin
      MessageDlg(BMSCheckupDM.JvValidationSummary1.Summaries.Text,mtError,[
        mbOK],0);
      Exit;
  end;

  if ProgramHeadCDS.State in [dsinsert,dsedit] then
     ProgramHeadCDS.Post;

  if ProgServCDS.State in [dsinsert, dsedit] then
     ProgServCDS.Post;

 {   ProgServCDS.First;
    while not ProgServCDS.eof do
    begin
       tc.Data := hosxp_getdataset('select * from ckup_service_detail sd '+
               ' where sd.ckup_service_id = '''+ProgServCDS.FieldByName('ckup_service_id').asstring+''' ' );
       tc.First;
       while not tc.Eof do
       begin

        ProgramDetailCDS.Data := HOSxP_GetDataSet('select * from ckup_prog_detail '+
                ' where ckup_prog_id = '''+inttostr(FProgramID)+''' '+
                ' and ckup_service_id = '''+trim(ProgServCDS.FieldByName('ckup_service_id').asstring)+''' '+
                ' and trim(nondrug_icode) = '''+trim(tc.FieldByName('nondrug_icode').AsString)+''' ');

         if ProgramDetailCDS.RecordCount = 0 then
         begin

               ProgramDetailCDS.Append;
               ProgramDetailCDS.FieldByName('ckup_service_id').asinteger :=
                 ProgServCDS.FieldByName('ckup_service_id').asinteger;
               ProgramDetailCDS.FieldByName('ckup_prog_id').asinteger :=
                 FprogramID;
               ProgramDetailCDS.FieldByName('nondrug_icode').AsString := tc.FieldByName(
                 'nondrug_icode').AsString;

               ProgramDetailCDS.Post;

         end;
            tc.Next;
       end;


         ProgServCDS.Next;
    end;
              }

// CanOfficerTaskAccess('','')
  ProgramDetailCDS.Filtered := false;
  if ProgramDetailCDS.State in [dsinsert,dsedit] then
     ProgramDetailCDS.Post;

  if ProgramDetailCDS.ChangeCount > 0  then
  begin
      HOSxP_UpdateDelta_log(ProgramDetailCDS,'select * from ckup_prog_detail '+
      ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ','','',FProgramID);
      ProgramDetailCDS.MergeChangeLog;
  end;

  if ProgServCDS.changeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(ProgServCDS,'select * from ckup_prog_service '+
    ' where ckup_prog_id = '''+IntToStr(FprogramID)+''' ','','',FProgramID) ;
    ProgServCDS.MergeChangeLog;
  end;

  if ProgramHeadCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(ProgramHeadCDS,'select * from ckup_prog '+
     ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ','','',FProgramID);
     ProgramHeadCDS.MergeChangeLog;
  end;

  close;
  tc.Free;
end;

procedure THOSxPCheckUpProgramEntryForm.cxButton1Click(Sender: TObject);
  var icode : string;
begin

 icode := ExecuteRTTIFunction('NonDrugItemsSearchFormUnit.TNonDrugItemsSearchForm',
 'DoShowForm',[]).AsString;
 if icode = '' then
   Exit;

 ProgramHeadCDS.FieldByName('ckup_prog_icode').AsString := icode;
 if ProgramHeadCDS.FieldByName('ckup_prog_name').AsString = '' then
     ProgramHeadCDS.FieldByName('ckup_prog_name').AsString
       := getsqldata('select name from nondrugitems '+
       ' where icode = '''+icode+''' ');

// if ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat = 0 then
    ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat := getsqldata('select price from nondrugitems '+
    ' where icode = '''+icode+''' ');
end;

procedure THOSxPCheckUpProgramEntryForm.cxButton4Click(Sender: TObject);
var roomServID : integer;
    var SID : string;
begin

  ProgServCDS.Filtered := false;
  try
   HOSxPCheckupSelectItemsForm := THOSxPCheckupSelectItemsForm.Create(application);
   HOSxPCheckupSelectItemsForm.ProgID := Fprogramid;
   HOSxPCheckupSelectItemsForm.ProgDetailCDS := ProgramDetailCDS;
   HOSxPCheckupSelectItemsForm.ProgServCDS := ProgServCDS;
   HOSxPCheckupSelectItemsForm.ShowModal;
  finally
   HOSxPCheckupSelectItemsForm.Free;
  end;

 if ProgServCDS.RecordCount = 0  then
    Exit;

  SID := '';
  ProgServCDS.First;
  while not ProgServCDS.eof do
  begin
    if ProgServCDS.RecNo = 1 then
           SID := ProgServCDS.FieldByName('ckup_service_id').AsString
    else begin
         SID := SID+','+ProgServCDS.FieldByName('ckup_service_id').AsString;
    end;
    ProgServCDS.Next;
  end;

  roomCDS.Data := hosxp_getdataset(
  ' select kp.depcode, kp.department '+
  ' from ckup_room_service rv '+
  ' left outer join kskdepartment kp on trim(rv.depcode) = trim(kp.depcode) '+
  ' where rv.ckup_service_id in ('+SID+') group by kp.depcode, kp.department ');

  SiMain.LogWarning('THOSxPCheckUpProgramEntryForm : Add ROOM items');
  roomCDS.last;
  FillterRecord;
  SumPriceDetail;

end;

procedure THOSxPCheckUpProgramEntryForm.cxButton5Click(Sender: TObject);
begin
   SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_prog","ckup_prog","ckup_prog_name","ckup_prog_icode"',
     inttostr(FProgramID)]);
end;

procedure THOSxPCheckUpProgramEntryForm.cxCheckBox1Click(Sender: TObject);
begin
 if cxCheckBox1.Checked then
 begin
     ProgramDetailCDS.Filtered := false;
 end else ProgramDetailCDS.Filtered := true;
end;

procedure THOSxPCheckUpProgramEntryForm.cxCurrencyEdit1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var perc : double;
begin
 try
  perc := cxCurrencyEdit2.Value*(cxCurrencyEdit1.Value/100);
      cxDBCurrencyEdit1.Value := cxCurrencyEdit2.Value-perc;
  if ProgramHeadCDS.State in [dsinsert,dsedit] then
     ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat
        := cxCurrencyEdit2.Value-perc;
 except

 end;
end;

procedure THOSxPCheckUpProgramEntryForm.cxDBCheckBox2Click(
  Sender: TObject);
begin
 if TcxCheckBox(Sender).Checked then
 begin
  if ProgramHeadCDS.FieldByName('ckup_split_lab_option').IsNull then
     ProgramHeadCDS.FieldByName('ckup_split_lab_option').AsString := 'DEP';
 end;

end;

procedure THOSxPCheckUpProgramEntryForm.cxDBCheckBox3PropertiesEditValueChanged(
  Sender: TObject);
begin
 cxDBRadioGroup2.Enabled := TcxCheckBox(Sender).Checked ;

end;

procedure THOSxPCheckUpProgramEntryForm.cxDBCheckBox5Click(Sender: TObject);
begin
 if not cxDBCheckBox5.Checked then
 begin

    cxComboBox1.ItemIndex:= -1;
    cxComboBox1.Enabled:=false;

 end else
    cxComboBox1.Enabled:=true;

end;

procedure THOSxPCheckUpProgramEntryForm.cxDBCheckBox6PropertiesChange(
  Sender: TObject);
begin
  cxDBLookupComboBox1.Enabled:= cxDBCheckBox6.Checked;
  if not  cxDBCheckBox6.Checked then
  cxDBLookupComboBox1.ItemIndex:=-1;
end;

procedure THOSxPCheckUpProgramEntryForm.cxDBTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
   atext := inttostr(arecordIndex+1);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
 if not ProgramDetailCDS.Active then
    Exit;
 ProgramDetailCDS.Filtered := false;

 if not ProgServCDS.Active then
    Exit;

 if ProgServCDS.RecordCount = 0 then
    Exit;

 if ProgramDetailCDS.RecordCount = 0 then
     Exit;
 try

//  ProgramDetailCDS.MoveBy(1);
  ProgramDetailCDS.Filter := ' ckup_service_id = '''+
    ProgServCDS.FieldByName('ckup_service_id').AsString+''' ';

  ProgramDetailCDS.Filtered := true;
 except

 end;
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid1DBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  if AText <> '' then
   cxCurrencyEdit2.Value := strtofloat(AText);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid2DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
   atext := inttostr(arecord.Index+1);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if not ProgServCDS.Active then
    Exit;

  ProgServCDS.Filtered := false;
 if not roomCDS.Active then
    Exit;

 if ProgServCDS.RecordCount = 0 then
    Exit;
 try
  ProgServCDS.Filter := ' ckup_service_id in ('+
     GetSQLSubQueryData('select ckup_service_id from ckup_room_service '+
     ' where trim(depcode) = '''+roomCDS.FieldByName('depcode').AsString+''' ')+') ';
  ProgServCDS.Filtered := false;
  ProgServCDS.Filtered := true;
 except

 end;
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid3DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckUpProgramEntryForm.cxGrid3DBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
 if not ProgramDetailCDS.Active then
    Exit;

  if not (ProgramDetailCDS.FieldByName('ckup_prog_detail_items_code').AsString = '') then
  begin
    if (ProgramDetailCDS.FieldByName('ckup_prog_detail_type_id').asinteger = 2)
      and (ProgramDetailCDS.FieldByName('item_link_code').AsString = getsqldata('select ecode from lab_items '+
    ' where lab_items_code = '''+ProgramDetailCDS.FieldByName('ckup_prog_detail_items_code').AsString+''' ')) then
      AAllow := false
    else if (ProgramDetailCDS.FieldByName('ckup_prog_detail_type_id').asinteger = 3)
        and (ProgramDetailCDS.FieldByName('item_link_code').AsString = getsqldata('select ecode from lab_items_sub_group '+
    ' where lab_items_sub_group_code = '''+ProgramDetailCDS.FieldByName('ckup_prog_detail_items_code').AsString+''' ')) then
      AAllow := false;
  end;
end;

procedure THOSxPCheckUpProgramEntryForm.FillterRecord;
var sid : string;
begin
 if (not ProgServCDS.Active) or (ProgServCDS.RecordCount = 0) then
    Exit;

  ProgServCDS.Filtered := false;
  while not ProgServCDS.eof do
  begin
    if ProgServCDS.RecNo = 1 then
           SID := ProgServCDS.FieldByName('ckup_service_id').AsString
    else begin
         SID := SID+','+ProgServCDS.FieldByName('ckup_service_id').AsString;
    end;
    ProgServCDS.Next;
  end;

  SiMain.LogDebug('sys_db = '+sys_db);

  if sys_db <> 'Oracle' then             //* 16.1.2018
  begin
      roomCDS.Data := hosxp_getdataset(
  ' select kp.depcode, kp.department '+
  ' from ckup_room_service rv '+
  ' left outer join kskdepartment kp on trim(rv.depcode) = trim(kp.depcode) '+
  ' where rv.ckup_service_id in ('+SID+')  and  kp.department <> '''' group by kp.depcode, kp.department ');  //edit

  end else
     begin
        roomCDS.Data := hosxp_getdataset(
        ' select kp.depcode, kp.department '+
        ' from ckup_room_service rv '+
        ' left outer join kskdepartment kp on trim(rv.depcode) = trim(kp.depcode) '+
        ' where rv.ckup_service_id in ('+SID+')  group by kp.depcode, kp.department ');  //edit
     end;



// try
//  ProgServCDS.Filter := ' ckup_service_id in ('+
//     GetSQLSubQueryData('select ckup_service_id from ckup_room_service '+
//     ' where trim(depcode) = '''+roomCDS.FieldByName('depcode').AsString+''' ')+') ';
//  ProgServCDS.Filtered := false;
//  ProgServCDS.Filtered := true;
//
//  if (not ProgramDetailCDS.Active) or (ProgramDetailCDS.RecordCount = 0)  then
//     Exit;
//
//  ProgramDetailCDS.Filter := ' ckup_service_id = '''+
//    ProgServCDS.FieldByName('ckup_service_id').AsString+''' ';
//  ProgramDetailCDS.Filtered := false;
//  ProgramDetailCDS.Filtered := true;
// except
//
// end;

end;

procedure THOSxPCheckUpProgramEntryForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := cafree;
end;

procedure THOSxPCheckUpProgramEntryForm.FormCreate(Sender: TObject);
begin
  nondrugCDS.Data := HOSxP_GetDataSet('select * from nondrugitems where istatus = ''Y''');
  serviceCDS.Data := HOSxP_GetDataSet('select * from ckup_service');
  IncomeCDS.Data := hosxp_getdataset('select * from income');
  paidstCDS.Data := hosxp_getdataset('select * from paidst');
  BMSCheckupDM.KSKDepCDS.Data := hosxp_getdataset('select * from kskdepartment');

  alldetailTypeCDS.Data := hosxp_getdataset('select lab_items_name as newname ,concat(2,''_'',lab_items_code)as code from lab_items '+
   ' union select lab_items_sub_group_name as newname ,concat(3,''_'',lab_items_sub_group_code) as code from lab_items_sub_group '+
   ' union select xray_items_name as newname ,concat(4,''_'',xray_items_code) as code from xray_items ');
end;

procedure THOSxPCheckUpProgramEntryForm.N1Click(Sender: TObject);
var servid : integer;
begin
  if ProgramDetailCDS.RecordCount = 0 then
      Exit;

      if MessageDlg('Delete detail record ?',mtWarning,mbOKCancel,0) = mrCancel then
       Exit;

      servid := ProgramDetailCDS.FieldByName('ckup_service_id').AsInteger;
      if ProgramDetailCDS.RecordCount > 0 then
          ProgramDetailCDS.Delete;

      if ProgramDetailCDS.RecordCount = 0 then
      begin
           ProgServCDS.Filtered := false;
           ProgServCDS.Filter := ' ckup_service_id = '''+IntToStr(servid)+''' ';
           ProgServCDS.Filtered := true;
           ProgServCDS.Delete;
      end;
  FillterRecord;
  SumPriceDetail;
end;

procedure THOSxPCheckUpProgramEntryForm.N2Click(Sender: TObject);
begin

  if ProgServCDS.RecordCount = 0 then
      Exit;

  if MessageDlg('Delete service record ?',mtWarning,mbOKCancel,0) = mrCancel then
       Exit;

    if ProgramDetailCDS.RecordCount >0 then
    begin
       ProgramDetailCDS.first;
       while not ProgramDetailCDS.Eof do
       begin
           ProgramDetailCDS.Delete;
       end;
    end;

    if ProgServCDS.RecordCount > 0 then
       ProgServCDS.Delete;

    FillterRecord;
    SumPriceDetail;
end;

procedure THOSxPCheckUpProgramEntryForm.ProgramHeadCDSBeforePost(DataSet: TDataSet);
begin

   if DataSet.FieldByName('ckup_prog_active').IsNull then
       DataSet.FieldByName('ckup_prog_active').AsString := 'Y';

   if DataSet.FieldByName('ckup_prog_use_sex').asstring = 'Y' then
     DataSet.FieldByName('ckup_prog_sex_id').AsString := vartostr(cxComboBox1.ItemIndex+1)
   else DataSet.FieldByName('ckup_prog_sex_id').AsString:='';






//    DataSet.FieldByName('ckup_prog_icode').AsString := FNonDrugICode;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;

end;

procedure THOSxPCheckUpProgramEntryForm.SetListBodyMedical(nondrugIcode: string);
var price : double;
    NonUnit : string;
begin
  if nondrugIcode = '' then
  begin
    MessageDlg('ยังไม่ได้เชื่อมค่าใช้จ่าย  !! ',mtWarning,[mbOK],0);
    Exit;
  end;
    nondrugIcode := Trim(nondrugIcode);
  price := GetSQLData('select price from nondrugitems where icode = '''+nondrugIcode+''' ') ;
  NonUnit := Getsqldata('select unit from nondrugitems where icode = '''+nondrugIcode+''' ');

  ProgramDetailCDS.Append;
  ProgramDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger
    := 1;
  ProgramDetailCDS.FieldByName('nondrug_icode').AsString
    := nondrugIcode;
  ProgramDetailCDS.FieldByName('ckup_prog_detail_qty').AsFloat
    := 1;
  ProgramDetailCDS.FieldByName('ckup_prog_detail_price').AsFloat :=
      price;
  ProgramDetailCDS.FieldByName('ckup_prog_detail_unit').AsString :=
      NonUnit;

  ProgramDetailCDS.Post;
end;

procedure THOSxPCheckUpProgramEntryForm.setProgramID(const Value: integer);
var servIDList : string;
begin
  FProgramID := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;
    SiMain.LogDebug('THOSxPCheckUpProgramEntryForm.setProgramID');
  if FProgramID = 0  then
   repeat
     FProgramID := GetSerialNumber('ckup_prog_id');
   until getsqldata('select count(*) from ckup_prog '+
         ' where ckup_prog_id = '''+IntToStr(FProgramID)+''' ')=0 ;


  ProgramHeadCDS.Data := HOSxP_GetDataSet('select * from ckup_prog '+
                      ' where ckup_prog_id = '''+inttostr(FProgramID)+''' ');

  SiMain.LogDebug('sys_db = '+sys_db);
  if sys_db = 'Oracle' then
  begin

     ProgServCDS.Data := HOSxP_getdataset('select ckup_service_id,ckup_prog_id,ckup_prog_service_id, '+
    ' case when ckup_mobile_link is null then n''Y'' else ckup_mobile_link end ckup_mobile_link '+
    ' from ckup_prog_service '+   // ' from ckup_prog_service '+
    ' where ckup_prog_id = '''+IntToStr(FprogramID)+''' '+
    ' group by ckup_service_id,ckup_prog_id,ckup_prog_service_id ,ckup_mobile_link ');

  end else
   begin

     ProgServCDS.Data := HOSxP_getdataset('select ckup_service_id,ckup_prog_id,ckup_prog_service_id, '+
    ' case when ckup_mobile_link is null then ''Y'' else ckup_mobile_link end ckup_mobile_link '+
    ' from ckup_prog_service '+   // ' from ckup_prog_service '+
    ' where ckup_prog_id = '''+IntToStr(FprogramID)+''' '+
    ' group by ckup_service_id,ckup_prog_id,ckup_prog_service_id ');

   end;


  servIDList :=  GetSQLSubQueryData('select ckup_service_id '+
  ' from ckup_prog_service '+
  ' where ckup_prog_id = '''+IntToStr(FprogramID)+''' '+
  ' group by ckup_service_id,ckup_prog_id,ckup_prog_service_id  ');

  ProgramDetailCDS.Data := HOSxP_GetDataSet('select ckup_prog_detail.*,concat(ckup_prog_detail_type_id,''_'',ckup_prog_detail_items_code)as detail_item_code '+
                ' from ckup_prog_detail '+
                ' where ckup_prog_id = '''+inttostr(FProgramID)+''' '+
                ' and ckup_service_id in ('+servIDList+') ');


SiMain.LogDebug('ProgramDetailCDS ='+inttostr(ProgramDetailCDS.RecordCount));
  if ProgramDetailCDS.RecordCount > 0 then
  begin
   ProgramDetailCDS.First;
   while not ProgramDetailCDS.Eof do
   begin
    if (ProgramDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger in [2,3]) and
      ((ProgramDetailCDS.FieldByName('item_link_code').AsString = '')) then   //*not
    begin
      ProgramDetailCDS.Edit;
      ProgramDetailCDS.FieldByName('item_link_code').AsString :=
        checkProgDetailType(ProgramDetailCDS.FieldByName('nondrug_icode').AsString).LinkCode;
      ProgramDetailCDS.Post;
    end;

    ProgramDetailCDS.Next;
   end;
  end;

   try
      if ProgramHeadCDS.RecordCount > 0 then
      begin
         ProgramHeadCDS.Edit;
         FNonDrugICode := ProgramHeadCDS.FieldByName('ckup_prog_icode').AsString;

         if ProgramHeadCDS.FieldByName('ckup_prog_use_sex').AsString  = 'Y' then
         begin


             if ProgramHeadCDS.FieldByName('ckup_prog_sex_id').AsInteger>0 then
             begin
               cxComboBox1.ItemIndex:= ProgramHeadCDS.FieldByName('ckup_prog_sex_id').AsInteger-1;
               cxComboBox1.Enabled:=true;
             end else  cxComboBox1.Enabled:=false;

         end else  cxComboBox1.Enabled:=false;


         SumPriceDetail;
         try
          if ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat > 0 then
               cxCurrencyEdit1.Value :=  strtofloat(formatfloat('#.#0',((cxCurrencyEdit2.Value-
             ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat)*100)/cxCurrencyEdit2.Value));
          if cxCurrencyEdit1.Value < 0 then
             cxCurrencyEdit1.Value := 0;

         except
         end;

         roomCDS.Data := hosxp_getdataset('select rs.depcode from ckup_prog_service ps '+
                      ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '+
                      ' inner join kskdepartment kd on  trim(rs.depcode) = trim(kd.depcode) '+
                      ' where ps.ckup_prog_id = '+IntToStr(FProgramID)+'  ' +
                      'group by rs.depcode ');

        SiMain.LogWarning('TEST roomCDS.......................................................'); //edit 1.6.60  left join

      end
      else
      begin
         ProgramHeadCDS.Append;
         ProgramHeadCDS.FieldByName('ckup_prog_id').AsInteger := FProgramID;
         ProgramHeadCDS.FieldByName('ckup_prog_year').Asstring := FormatThaiDate('yyyy',DB_datetime);
         ProgramHeadCDS.FieldByName('ckup_prog_date').AsDateTime := Trunc(db_datetime);
         ProgramHeadCDS.FieldByName('ckup_receive_charge').AsString := 'N';

         roomCDS.Data := hosxp_getdataset('select rs.depcode from ckup_prog_service ps '+
                      ' inner join ckup_room_service rs on ps.ckup_service_id = rs.ckup_service_id '+
                      ' inner join kskdepartment kd on  trim(rs.depcode) = trim(kd.depcode) '+
                      ' where ps.ckup_prog_id = '''+IntToStr(FProgramID)+''' group by rs.depcode ');
      end;

   Except
   end;
  fillterrecord;

  savebutton.Enabled := GetSQLData('select count(*) from ckup_ovst '+
  ' where ckup_prog_id = '''+IntToStr(FProgramID)+''' ') = 0 ;
  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')
                        or CanOfficerTaskAccess('CHECKUP_REPORT','ADD');

  DeleteButton.Enabled :=   CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')
                          or CanOfficerTaskAccess('CHECKUP_REPORT','DELETE');
end;

procedure THOSxPCheckUpProgramEntryForm.SumPriceDetail;
var sumlist : double;
    checkLAb , cfLab : string;
begin
    sumlist := 0;
    if ProgramDetailCDS.RecordCount = 0 then
        Exit;
    ProgramDetailCDS.DisableControls;
    ProgramDetailCDS.Filtered := false;
    ProgramDetailCDS.First;
    while not ProgramDetailCDS.eof do
    begin
     sumlist := sumlist +
       ProgramDetailCDS.FieldByName('ckup_prog_detail_price').asfloat;
     ProgramDetailCDS.Next;
    end;
  cxCurrencyEdit2.Value := sumlist;
  if ProgramHeadCDS.State in [dsinsert] then
       ProgramHeadCDS.FieldByName('ckup_prog_price').AsFloat
         := cxCurrencyEdit2.Value;
   ProgramDetailCDS.EnableControls;
   ProgramDetailCDS.Filtered := true;

   SiMain.LogDebug('รวมรายการ = '+inttostr(ProgramDetailCDS.RecordCount));

//   checkLAb := 'N';              //   19.02.2018   //
//  if ProgramDetailCDS.RecordCount > 0 then
//  begin
//    ProgramDetailCDS.First;
//      while not ProgramDetailCDS.eof do
//     begin
//       if  ProgramDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger  in [2,3] then
//        begin
//          SiMain.LogDebug('[2,3]');
//          checkLAb := 'Y';
//        end else
//       begin
//          SiMain.LogDebug('not [2,3]');
//       end;
//        ProgramDetailCDS.Next;
//     end;
//  end;
//
//  if checkLAb = 'Y' then
//  begin
//    cxDBCheckBox2.Enabled := true;
//    cxDBRadioGroup1.Enabled := true;
//    cfLab := 'Y';
//  end else
//  begin
//    if cfLab <> 'Y' then
//    begin
//       cxDBCheckBox2.Enabled := false;
//       cxDBCheckBox2.Checked := false;
//         cxDBRadioGroup1.Enabled := false;
//    end;
//  end;

end;

initialization
THOSxPCheckUpProgramEntryForm.classname;
end.
