unit HOSxPCheckupSearchDiaglogFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, Menus, DBClient, StdCtrls, cxButtons, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxTextEdit, cxLabel, dxGDIPlusClasses, cxImage, cxGroupBox, ExtCtrls,
  cxNavigator, frmshape, dxBevel, dxScreenTip, AdvAppStyler, siComp, siLangRT,
  cxRadioGroup , Siauto, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupSearchDiaglogForm = class(TForm)
    SearchICD10CDS: TClientDataSet;
    SearchICD10DS: TDataSource;
    cxImage1: TcxImage;
    cxTextEdit1: TcxTextEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    siLangRT1: TsiLangRT;
    cxRadioButton1: TcxRadioButton;
    cxRadioButton2: TcxRadioButton;
    cxRadioButton3: TcxRadioButton;
    cxRadioButton4: TcxRadioButton;
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxTextEdit2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cxRadioButton2Click(Sender: TObject);
    procedure cxRadioButton3Click(Sender: TObject);
    procedure cxGrid1DBTableView1EditKeyPress(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Char);
    procedure cxTextEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FCodeSearch: string;

    FfieldCode: string;
    FfieldName: string;
    FTableSearch: string;
    procedure SetCodeSearch(const Value: string);
    procedure SetfieldCode(const Value: string);
    procedure SetfieldName(const Value: string);
    procedure SetTableSearch(const Value: string);
    { Private declarations }
    procedure SearchRefresh;
  public
    { Public declarations }
    xfItemName : string;
    property fieldName : string  read FfieldName write SetfieldName;
    property fieldCode : string read FfieldCode write SetfieldCode;
    property TableSearch : string read FTableSearch write SetTableSearch;
    property CodeSearch : string read FCodeSearch write SetCodeSearch;

    procedure CreateParams(var Params: TCreateParams); override;
  end;

var
  HOSxPCheckupSearchDiaglogForm: THOSxPCheckupSearchDiaglogForm;

implementation
uses HOSxPDMU, ApplicationLanguageModuleUnit;

{$R *.dfm}

procedure THOSxPCheckupSearchDiaglogForm.CreateParams(
  var Params: TCreateParams);
begin
   inherited ;
   Params.Style := WS_POPUP or WS_THICKFRAME or WS_BORDER;
   ParentBackground := false;
   ParentColor := false;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxButton1Click(Sender: TObject);
begin
  FCodesearch := '';
  close;
  ModalResult := mrClose;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxButton2Click(Sender: TObject);
begin
     FCodesearch := searchicd10CDS.FieldByName('scode').AsString;
     xfItemName :=  SearchICD10CDS.FieldByName('sname').AsString;
     close;
     ModalResult := mrOk;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
 //  cxLabSearchICD10CDS searchicd10CDS.FieldByName('code').AsString+' : '+SearchICD10CDS.FieldByName('full_name').AsString;
 SiMain.LogDebug('full_name =['+SearchICD10CDS.FieldByName('sname').AsString);
end;

procedure THOSxPCheckupSearchDiaglogForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
    Atext := inttostr(Arecord.Index+1);
end;

procedure THOSxPCheckupSearchDiaglogForm.cxGrid1DBTableView1EditKeyPress(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Char);
begin
 if key = #13 then
      cxButton2Click(sender)
 else
 if Key = #27 then
     cxButton1Click(sender)
  else if not (Key in [#38,#40]) then
  begin
     cxTextEdit1.SetFocus;
     cxTextEdit1.SelStart := length(cxTextEdit1.text);
  end;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxRadioButton2Click(
  Sender: TObject);
begin
  SearchRefresh;


end;

procedure THOSxPCheckupSearchDiaglogForm.cxRadioButton3Click(
  Sender: TObject);
begin
 SearchRefresh;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxTextEdit1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case key of
    vk_down:
      begin
        cxGrid1.SetFocus;
        SearchICD10CDS.Next;
        cxTextEdit1.SetFocus;

        cxTextEdit1.selstart := length(cxTextEdit1.text);
        abort;
      end;
    vk_up:
      begin
        cxGrid1.SetFocus;
        SearchICD10CDS.Prior;
        cxTextEdit1.SetFocus;
        cxTextEdit1.selstart := length(cxTextEdit1.text);
        abort
      end;

  end;
end;

procedure THOSxPCheckupSearchDiaglogForm.cxTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
      if key = '"' then
          Key := #27
end;

procedure THOSxPCheckupSearchDiaglogForm.cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sqlY :string;
begin

   if key = VK_ESCAPE then
      cxButton1Click(sender);;

   if Key = VK_SPACE then
      Exit;


 { if copy(cxTextEdit1.text,1,1) = ' '  then
     sqlY := ' p.lname like "'+trim(cxTextEdit1.text)+'%" '
  else
  if pos(' ',trim(cxTextEdit1.Text)) > 0 then
  begin
     sqlY := ' concat(p.fname," ",lname) like "'+trim(cxTextEdit1.Text)+'%" ';
  end else
  begin
     sqlY := ' p.hn like "'+trim(cxTextEdit1.text)+'%" or p.cid like "'+trim(cxTextEdit1.text)+'%" '+
    ' or p.fname like "'+trim(cxTextEdit1.text)+'%" ';
    //+   ' or p.lname like "'+trim(cxTextEdit1.text)+'%" ';
  end;  }
  if not (Key in [VK_DOWN,VK_UP,VK_RETURN]) then
    SearchRefresh;


  if key = VK_RETURN then
     cxButton2Click(Sender);

end;

procedure THOSxPCheckupSearchDiaglogForm.cxTextEdit2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{    if key = VK_ESCAPE then
      close;

  searchicd10CDS.data := hosxp_getdataset('select p.hn ,concat(p.pname," ",p.fname,"  ",p.lname) as ptname '+
    ' ,concat(p.addrpart," Á.",p.moopart," ",t.full_name) as addr_name, p.cid '+
    ' from patient p  '+
    ' left outer join thaiaddress t on concat(p.chwpart,p.amppart,p.tmbpart) = t.addressid  '+
    ' where p.addrpart like "'+Trim(cxTextEdit2.Text)+'%" '+
    ' or p.moopart like "'+Trim(cxTextEdit2.Text)+'%" or t.full_name like "%'+Trim(cxTextEdit2.Text)+'%" '+
    ' order by p.addrpart limit 30');

   if key = VK_RETURN then
     cxButton2Click(Sender);  }
end;

procedure THOSxPCheckupSearchDiaglogForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
     action := cafree;

end;

procedure THOSxPCheckupSearchDiaglogForm.FormShow(Sender: TObject);
begin
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;
  cxTextEdit1.SetFocus;
  cxTextEdit1.SelStart := length(cxTextEdit1.Text);
end;

procedure THOSxPCheckupSearchDiaglogForm.SearchRefresh;
var sqly : string;
begin
    sqlY := '';

    if cxRadioButton1.Checked then
    begin
      FTableSearch := 'nondrugitems';
      FfieldName := 'name';
      FfieldCode := 'icode';
      sqlY := ' and istatus = ''Y'' ';
    end
    else if cxRadioButton2.Checked then
    begin
       FTableSearch := 'lab_items';
       FfieldName := 'lab_items_name';
       FfieldCode := 'icode';
       sqlY := ' and ( active_status = ''Y'' ) ';

    end else if cxRadioButton3.Checked then
    begin
       FTableSearch := 'lab_items_sub_group';
       FfieldName := 'lab_items_sub_group_name';
       FfieldCode := 'group_icode';
        sqlY := '  ';

    end else if cxRadioButton4.Checked then
    begin
       FTableSearch := 'xray_items';
       FfieldName := 'xray_items_name';
       FfieldCode := 'icode';
       sqlY := ' and active_status = ''Y'' ';
    end;

    if cxRadioButton1.Checked then
    begin

      SearchICD10CDS.data := hosxp_getdataset('select nt.'+FfieldName+' as sname , nt.'+FfieldCode+' as scode '+
      ' from '+FTableSearch+' nt '+
      ' left join lab_items lt on lt.icode = nt.icode '+
      ' left join lab_items_sub_group lts on lts.group_icode = nt.icode  '+
      ' left join xray_items xt on xt.icode = nt.icode '+
      ' where ( lt.lab_items_name is null ) and  ( lts.lab_items_sub_group_name is null )  and  ( xt.xray_items_name is null ) '+
      ' and ( upper('+'nt.'+FfieldCode+') like ''%'+trim(UpperCase(cxTextEdit1.Text))+'%'' '+
      ' or upper('+'nt.'+FfieldName+') like ''%'+trim(UpperCase(cxTextEdit1.Text))+'%'' ) '+sqly+
      ' limit 100 ');

    end else
    begin

      SearchICD10CDS.data := hosxp_getdataset('select '+FfieldName+' as sname , '+FfieldCode+' as scode '+
      ' from '+FTableSearch+' '+
      ' where upper('+FfieldCode+') like ''%'+trim(UpperCase(cxTextEdit1.Text))+'%'' '+
      ' or upper('+FfieldName+') like ''%'+trim(UpperCase(cxTextEdit1.Text))+'%'' '+sqly+
      ' limit 100 ');

    end;



end;

procedure THOSxPCheckupSearchDiaglogForm.SetCodeSearch(const Value: string);
begin
  FCodeSearch := Value;
  cxTextEdit1.Text := FCodeSearch;
end;

procedure THOSxPCheckupSearchDiaglogForm.SetfieldCode(const Value: string);
begin
  FfieldCode := Value;
end;

procedure THOSxPCheckupSearchDiaglogForm.SetfieldName(const Value: string);
begin
  FfieldName := Value;
end;


procedure THOSxPCheckupSearchDiaglogForm.SetTableSearch(const Value: string);
begin
  FTableSearch := Value;
end;

initialization
THOSxPCheckupSearchDiaglogForm.classname;
end.

