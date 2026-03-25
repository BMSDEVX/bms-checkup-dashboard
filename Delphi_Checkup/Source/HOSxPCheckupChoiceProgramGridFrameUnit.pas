unit HOSxPCheckupChoiceProgramGridFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxGroupBox, Menus, StdCtrls, cxButtons, cxTextEdit, cxLabel, DBClient,
  dxCustomTileControl,  dxTileControl, cxRadioGroup, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupChoiceProgramGridFrame = class(TFrame)
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxButton1: TcxButton;
    ChProgramCDS: TClientDataSet;
    ChProgramDS: TDataSource;
    cxRadioGroup1: TcxRadioGroup;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1Column5GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxRadioGroup1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FVN: string;
    FTileControl: TdxTileControl;
    FaOwner: TWinControl;
    FChoiceOKEvent: TNotifyEvent;
    FShowGroupBox: Boolean;
    procedure SetVN(const Value: string);
    procedure SetTileControl(const Value: TdxTileControl);

    procedure SetChoiceOKEvent(const Value: TNotifyEvent);
    procedure RefreshData;
    procedure SetShowGroupBox(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }

    property ShowGroupBox:Boolean read FShowGroupBox write SetShowGroupBox;
    property VN : string read FVN write SetVN;
    property TileControl:TdxTileControl read FTileControl write SetTileControl;
    property ChoiceOKEvent : TNotifyEvent read FChoiceOKEvent write SetChoiceOKEvent;

  end;

implementation
  uses HOSxPDMU;
{$R *.dfm}

{ THOSxPCheckupChoiceProgramGridFrame }

procedure THOSxPCheckupChoiceProgramGridFrame.cxButton1Click(
  Sender: TObject);
begin


   if ChProgramCDS.RecordCount = 0 then
    Exit;

//  cxButton1.Enabled:=false;
  TcxButton(Sender).Tag := 0;
  FTileControl.Groups[1].RemoveItems;
  FTileControl.Groups[1].Add(FTileControl.Items.Add);
  FTileControl.Groups[1].Items[0].Text1.value :=
      ChProgramCDS.FieldByName('ckup_prog_name').AsString;
  FTileControl.Groups[1].Items[0].Text4.value :=
      ChProgramCDS.FieldByName('ckup_prog_id').AsString;
  if cxRadioGroup1.ItemIndex = 0 then
     FTileControl.Groups[1].Items[0].Text3.value :=
      FVN
  else begin
   FTileControl.Groups[1].Items[0].Text3.value :=
      ChProgramCDS.FieldByName('vn').AsString;
   TcxButton(Sender).Tag := 9;  //9
  end;
  FChoiceOKEvent(Sender);

end;

procedure THOSxPCheckupChoiceProgramGridFrame.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupChoiceProgramGridFrame.cxGrid1DBTableView1Column5GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if not (AText = '') then
     AText := GetThaiDayDiffText(ARecord.Values[Sender.Index]);
end;

procedure THOSxPCheckupChoiceProgramGridFrame.cxRadioGroup1PropertiesChange(
  Sender: TObject);
begin
 RefreshData;
end;

procedure THOSxPCheckupChoiceProgramGridFrame.cxTextEdit1KeyUp(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  RefreshData;
end;

procedure THOSxPCheckupChoiceProgramGridFrame.RefreshData;
var  sql, progidlist, xhn : string;
  ix : integer;
begin
 if cxTextEdit1.Text <> '' then
 begin
     sql := ' and ckup_prog_name like ''%'+cxTextEdit1.Text+'%'' ';
 end
 else begin
     sql := ' ';

 end;

 if cxRadioGroup1.ItemIndex = 1 then
 begin
   xhn := vartostr(getsqldata('select hn from ovst where vn = '''+fvn+''' '));
   cxGrid1DBTableView1Column5.Visible := true;
   ChProgramCDS.Data := HOSxP_GetDataSet('select * from ( '+
       ' select o.vstdate,o.vn, p.* from ckup_prog p '+
       ' inner join ckup_ovst o on o.ckup_prog_id = p.ckup_prog_id '+
       ' where (p.ckup_prog_active = ''Y'' or p.ckup_prog_active is null) '+
       ' and o.patient_hn = '''+xhn+''' '+
       ' and o.ckup_visit_status_type_id <> 4 '+
       ' order by  o.vstdate desc, p.ckup_prog_name asc '+
       ' ) old_prog where 1=1 '+sql) ;

 end else  if cxRadioGroup1.ItemIndex = 0 then
 begin
   cxGrid1DBTableView1Column5.Visible := false;

  progIDList := GetSQLSubQueryData('select ckup_prog_id from ckup_ovst '+
        ' where vn = '''+FVN+''' '+
        ' and ckup_visit_status_type_id <> 4');

   sql := sql+' and ckup_prog_id not in ('+progIDList+') ';

   ChProgramCDS.Data := HOSxP_GetDataSet('select * from ckup_prog '+
         ' where (ckup_prog_active = ''Y'' or ckup_prog_active is null) '+
         ' '+sql+' order by ckup_prog_name asc ') ;
 end;


end;

procedure THOSxPCheckupChoiceProgramGridFrame.SetChoiceOKEvent(
  const Value: TNotifyEvent);
begin
  FChoiceOKEvent := Value;
end;


procedure THOSxPCheckupChoiceProgramGridFrame.SetShowGroupBox(
  const Value: Boolean);
begin
  FShowGroupBox := Value;
//  cxGroupBox1.Visible:=FShowGroupBox;
end;

procedure THOSxPCheckupChoiceProgramGridFrame.SetTileControl(
  const Value: TdxTileControl);
begin
  FTileControl := Value;
end;

procedure THOSxPCheckupChoiceProgramGridFrame.SetVN(const Value: string);
begin
   FVN := Value;
   cxRadioGroup1.ItemIndex := 0;
   RefreshData;
end;
initialization
THOSxPCheckupChoiceProgramGridFrame.classname;
end.
