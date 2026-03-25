unit HOSxPCheckupProgramListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, Menus, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, DB, cxDBData,
  DBClient, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxRadioGroup, StdCtrls, cxButtons, cxTextEdit, cxLabel, dxDateRanges,
  dxScrollbarAnnotations;

type
  THOSxPCheckupProgramListFrame = class(TFrame)
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxButton1: TcxButton;
    cxRadioGroup1: TcxRadioGroup;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    ChProgramCDS: TClientDataSet;
    ChProgramDS: TDataSource;
    procedure cxRadioGroup1PropertiesChange(Sender: TObject);
  private
    FVN: string;
    { Private declarations }
    procedure DoRefreshData;
    procedure SetVN(const Value: string);
  public
    { Public declarations }
    property VN : string read FVN write SetVN;

  end;

implementation
  uses HOSxPDMU;

{$R *.dfm}

{ THOSxPCheckupProgramListFrame }

procedure THOSxPCheckupProgramListFrame.cxRadioGroup1PropertiesChange(
  Sender: TObject);
begin
DoRefreshData;
end;

procedure THOSxPCheckupProgramListFrame.DoRefreshData;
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

procedure THOSxPCheckupProgramListFrame.SetVN(const Value: string);
begin
   FVN := Value;
   cxRadioGroup1.ItemIndex := 0;
   DoRefreshData;

end;
 initialization
THOSxPCheckupProgramListFrame.classname;
end.
