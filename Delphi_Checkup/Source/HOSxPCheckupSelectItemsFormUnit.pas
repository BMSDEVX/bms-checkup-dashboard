unit HOSxPCheckupSelectItemsFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, ExtCtrls,
  JvExControls, JvNavigationPane, cxGroupBox, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxLabel, cxTextEdit, cxCheckBox, Menus,
  StdCtrls, cxButtons, DBClient, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxSplitter, siComp, siLangRT,Siauto,
  dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupSelectItemsForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxButton2: TcxButton;
    cxButton1: TcxButton;
    ServCDS: TClientDataSet;
    ServDS: TDataSource;
    ItemsCDS: TClientDataSet;
    ItemsDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    depCDS: TClientDataSet;
    depDS: TDataSource;
    cxGroupBox2: TcxGroupBox;
    cxSplitter1: TcxSplitter;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    cxGrid2DBTableView1Column3: TcxGridDBColumn;
    siLangRT1: TsiLangRT;
    cxButton3: TcxButton;
    cxGrid2DBTableView1Column4: TcxGridDBColumn;
    allTypeCDS: TClientDataSet;
    alTypeDS: TDataSource;
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxLookupComboBox1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxButton3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FProgServCDS: TClientDataSet;
    FProgID: integer;
    FProgDetailCDS: TClientDataSet;
    procedure SetProgServCDS(const Value: TClientDataSet);
    procedure SetProgID(const Value: integer);
    procedure SetProgDetailCDS(const Value: TClientDataSet);
   
    { Private declarations }
  public
    { Public declarations }
    property ProgServCDS : TClientDataSet read FProgServCDS write SetProgServCDS;
    property ProgID : integer read FProgID write SetProgID;
    property ProgDetailCDS : TClientDataSet read FProgDetailCDS write SetProgDetailCDS;
  end;

var
  HOSxPCheckupSelectItemsForm: THOSxPCheckupSelectItemsForm;

implementation

uses BMSCheckupDMU, HOsxPdmu, ApplicationLanguageModuleUnit;

{$R *.dfm}

procedure THOSxPCheckupSelectItemsForm.cxButton1Click(Sender: TObject);
  var depp : string;

begin
 if cxLookupComboBox1.Text = '' then
    Exit;

{  depp := VarToStr(getsqldata('select depcode from kskdepartment '+
  ' where department = '''+cxLookupComboBox1.Text+''' '));

  if not FRoomCDS.Locate('depcode',depp,[]) then
  begin
    FRoomCDS.Append;
    FRoomCDS.FieldByName('depcode').AsString := depp;
    FRoomCDS.Post;
  end;  }
//  ServCDS.Filtered := false;
   
      FProgServCDS.First;
      if not FProgServCDS.Locate('ckup_service_id',ServCDS.FieldByName('ckup_service_id').AsString,[]) then
      begin

         FProgServCDS.append;
         repeat
          FProgServCDS.FieldByName('ckup_prog_service_id').asinteger
              := getserialNumber('ckup_prog_service_id');
         until getsqldata('select count(*) from ckup_prog_service '+
            ' where ckup_prog_service_id ='''+
             FProgServCDS.FieldByName('ckup_prog_service_id').asstring+''' ') = 0;

        FProgServCDS.FieldByName('ckup_service_id').asinteger
          := ServCDS.FieldByName('ckup_service_id').asinteger;
        FProgServCDS.FieldByName('ckup_prog_id').asinteger := FProgID;
        FProgServCDS.FieldByName('ckup_mobile_link').AsString := 'Y';
        FProgServCDS.Post;
      end;

        itemsCDS.Filtered := false;
        itemsCDS.Filter := ' ckup_service_id = '''+
            ServCDS.FieldByName('ckup_service_id').AsString+''' ';
        itemsCDS.Filtered := true;

        FProgDetailCDS.DisableControls;
        FProgDetailCDS.Filtered := false;
              SiMain.LogDebug('ItemsCDS.RecordCount = '+inttostr(ItemsCDS.RecordCount));
        ItemsCDS.First;
        while not ItemsCDS.eof do
        begin
          SiMain.LogDebug('nondrug_icode = '+ItemsCDS.FieldByName('nondrug_icode').AsString);
          SiMain.LogDebug('chk = '+ItemsCDS.FieldByName('chk').AsString);
          if ItemsCDS.FieldByName('chk').AsString = 'Y' then
          begin
            FProgDetailCDS.First;
             if not FProgDetailCDS.Locate('nondrug_icode',ItemsCDS.FieldByName('nondrug_icode').AsString,[]) then
             begin
                FProgDetailCDS.append;
                 repeat
                  FProgDetailCDS.FieldByName('ckup_prog_detail_id').asinteger
                      := getserialNumber('ckup_prog_detail_id');
                 until getsqldata('select count(*) from ckup_prog_detail '+
                 ' where ckup_prog_detail_id = '''+
                  FProgDetailCDS.fieldbyname('ckup_prog_detail_id').asstring+''' ') = 0;

                  FProgDetailCDS.FieldByName('ckup_service_id').asinteger :=
                           ProgServCDS.FieldByName('ckup_service_id').asinteger;
                  FProgDetailCDS.FieldByName('ckup_prog_id').asinteger :=
                           FProgID;
                  FProgDetailCDS.FieldByName('nondrug_icode').AsString :=
                           ItemsCDS.FieldByName('nondrug_icode').AsString;

                  FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger
                    := itemscDS.FieldByName('ckup_prog_detail_type_id').AsInteger;
//                  FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsVariant
//                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).ItemsCode;
//                  FProgDetailCDS.FieldByName('item_link_code').AsVariant
//                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).LinkCode;

                 if FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger = 1 then
                 begin
                    FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsVariant
                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).ItemsCode;
                    FProgDetailCDS.FieldByName('item_link_code').AsVariant
                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).LinkCode;
                 end;

                  if FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger = 4 then
                 begin
                    FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsInteger
                          := itemscDS.FieldByName('ckup_service_items_code').AsInteger;
                 end;

                  if (FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger = 2) or
                  (FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger = 3)  then
                  begin

                      if (not itemscDS.FieldByName('ckup_service_items_code').IsNull) or
                       (IntToStr(itemscDS.FieldByName('ckup_service_items_code').AsInteger) <> '') then
                       begin
                          FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsInteger
                          := itemscDS.FieldByName('ckup_service_items_code').AsInteger;

                          FProgDetailCDS.FieldByName('item_link_code').AsVariant
                          := checkProgDetailTypeEcode(ItemsCDS.FieldByName('nondrug_icode').AsString,
                          IntToStr(FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger),
                          IntToStr(FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsInteger))

                       end else
                       begin

                         FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsVariant
                         := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).ItemsCode;
                         FProgDetailCDS.FieldByName('item_link_code').AsVariant
                         := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).LinkCode;

                       end;

                  end  ;

//                  else
//                  begin
//
//                    FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsVariant
//                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).ItemsCode;
//                    FProgDetailCDS.FieldByName('item_link_code').AsVariant
//                    := checkProgDetailType( ItemsCDS.FieldByName('nondrug_icode').AsString).LinkCode;
//
//                  end;

                  FProgDetailCDS.FieldByName('nondrug_icode').AsString
                    :=  ItemsCDS.FieldByName('nondrug_icode').AsString;
                  FProgDetailCDS.FieldByName('ckup_prog_detail_qty').AsFloat
                    := 1;

                  FProgDetailCDS.FieldByName('last_update').AsDateTime := DB_datetime;

                  try
                  FProgDetailCDS.FieldByName('ckup_prog_detail_price').AsFloat :=
                       ItemsCDS.FieldByName('price').AsFloat;
                  except  end;
                  FProgDetailCDS.FieldByName('ckup_prog_detail_unit').AsString :=
                       ItemsCDS.FieldByName('unit').AsString;

                 FProgDetailCDS.FieldByName('detail_item_code').asstring := IntToStr( FProgDetailCDS.FieldByName('ckup_prog_detail_type_id').AsInteger)+'_'+
                 IntToStr( FProgDetailCDS.FieldByName('ckup_prog_detail_items_code').AsInteger);

                  FProgDetailCDS.Post;
             end;

          end;
          ItemsCDS.Next;
        end;

       FProgDetailCDS.EnableControls;

  Close;
  ModalResult := mrOk;
end;

procedure THOSxPCheckupSelectItemsForm.cxButton2Click(Sender: TObject);
begin

  Close;
  ModalResult := mrClose;
end;

procedure THOSxPCheckupSelectItemsForm.cxButton3Click(Sender: TObject);
var str : string;
begin
  if TcxButton(Sender).Tag = 0 then
  begin
     str := '' ;
     TcxButton(Sender).Tag := 9;
  end
  else begin
    str := 'Y';
    TcxButton(Sender).Tag := 0;
  end;
  ItemsCDS.First;
  while not ItemsCDS.Eof do
  begin
    ItemsCDS.Edit;
    ItemsCDS.FieldByName('chk').AsString := str;
    ItemsCDS.Post;
    ItemsCDS.Next;
  end;
end;

procedure THOSxPCheckupSelectItemsForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupSelectItemsForm.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
   if not ServCDS.Active then
      Exit;

   if ItemsCDS.active then
   begin
    ItemsCDS.Filtered := false;
    ItemsCDS.Filter := ' ckup_service_id = '''+ServCDS.FieldByName('ckup_service_id').AsString+''' ';

    ItemsCDS.Filtered := true;

    if ItemsCDS.RecordCount = 0 then
       Exit;
  //  ItemsCDS.DisableControls;
  //  ItemsCDS.First;
  //  while not ItemsCDS.eof do
  //  begin
  //       ItemsCDS.Edit;
  //       ItemsCDS.FieldByName('chk').AsString := 'Y';
  //       ItemsCDS.Next;
  //  end;
  //  ItemsCDS.EnableControls;
   end;
end;

procedure THOSxPCheckupSelectItemsForm.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
   atext := inttostr(arecordIndex+1);
end;

procedure THOSxPCheckupSelectItemsForm.cxLookupComboBox1PropertiesChange(
  Sender: TObject);
  var depp : string;
begin
  depp := VarToStr(getsqldata('select depcode from kskdepartment '+
      ' where department = '''+TcxLookupComboBox(Sender).Text+''' '));

  ServCDS.Close;
  ServCDS.Data := hosxp_getdataset('select sv.ckup_service_id, sv.ckup_service_name, ''Y'' as chk '+
      ' from ckup_service sv '+
      ' left outer join ckup_room_service rs on sv.ckup_service_id = rs.ckup_service_id '+
      ' where rs.depcode = '''+depp+''' ');

  ItemsCDS.Close;
  ItemsCDS.Data := hosxp_getdataset('select n.name, d.ckup_service_id, n.icode as nondrug_icode, n.price, ''Y'' as chk '+
      ' , n.unit, d.ckup_prog_detail_type_id , d.ckup_service_items_code ,concat(d.ckup_prog_detail_type_id,''_'',d.ckup_service_items_code)as detail_item_code'+
      ' from ckup_service_detail d '+
      ' left outer join nondrugitems n on trim(d.nondrug_icode) = trim(n.icode) '+
      ' left outer join ckup_room_service rs on d.ckup_service_id = rs.ckup_service_id '+
      ' where trim(rs.depcode) = '''+depp+''' '+
      ' and n.istatus = ''Y'' ');
  ServCDS.First;
end;

procedure THOSxPCheckupSelectItemsForm.FormCreate(Sender: TObject);
begin
    allTypeCDS.Data := hosxp_getdataset('select lab_items_name as newname ,concat(2,''_'',lab_items_code)as code from lab_items '+
   ' union select lab_items_sub_group_name as newname ,concat(3,''_'',lab_items_sub_group_code) as code from lab_items_sub_group '+
   ' union select xray_items_name as newname ,concat(4,''_'',xray_items_code) as code from xray_items ');
end;

procedure THOSxPCheckupSelectItemsForm.SetProgID(const Value: integer);
begin
  FProgID := Value;
end;

procedure THOSxPCheckupSelectItemsForm.SetProgServCDS(
  const Value: TClientDataSet);
begin
  FProgServCDS := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  depCDS.Data := hosxp_getdataset('select kd.depcode, kd.department '+
  ' from kskdepartment kd ' +
  ' where kd.depcode in ('+
   GetSQLSubQueryData('select depcode from ckup_room_service '+
   '  ' ) +')');



end;

procedure THOSxPCheckupSelectItemsForm.SetProgDetailCDS(const Value: TClientDataSet);
begin
  FProgDetailCDS := Value;

end;

initialization
THOSxPCheckupSelectItemsForm.classname;

end.
