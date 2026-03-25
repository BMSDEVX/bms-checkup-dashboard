unit HOSxPCheckupRecommendSelectFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxGroupBox, cxCheckBox,
  DBClient, dxScrollbarAnnotations;

type
  THOSxPCheckupRecommendSelectForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxGroupBox2: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    RecommendCDS: TClientDataSet;
    RecommendDS: TDataSource;
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    resultrecommend:String;
  public
    { Public declarations }
    class function DoShowForm : String;
  end;

var
  HOSxPCheckupRecommendSelectForm: THOSxPCheckupRecommendSelectForm;

implementation
uses hosxpdmu,bmsapplicationutil;

{$R *.dfm}

procedure THOSxPCheckupRecommendSelectForm.cxButton1Click(Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupRecommendSelectForm.cxButton2Click(Sender: TObject);
begin
  RecommendCDS.First;
  resultrecommend:='';
 while not RecommendCDS.Eof do
 begin

    if RecommendCDS.FieldByName('chk').AsString='Y' then
    begin
        resultrecommend := resultrecommend+','+RecommendCDS.FieldByName('ckup_recommend_name').AsString;
    end;

   RecommendCDS.Next;
 end;
 Close;
end;

procedure THOSxPCheckupRecommendSelectForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText:=IntToStr(ARecord.Index+1);
end;

class function THOSxPCheckupRecommendSelectForm.DoShowForm: String;
var FHOSxPCheckupRecommendSelectForm:THOSxPCheckupRecommendSelectForm;
begin
   FHOSxPCheckupRecommendSelectForm:=THOSxPCheckupRecommendSelectForm.Create(Application);
   try
     FHOSxPCheckupRecommendSelectForm.ShowModal;
   finally
     result:= copy(FHOSxPCheckupRecommendSelectForm.resultrecommend,2,length(FHOSxPCheckupRecommendSelectForm.resultrecommend));
    FHOSxPCheckupRecommendSelectForm.Free;
   end;
end;

procedure THOSxPCheckupRecommendSelectForm.FormShow(Sender: TObject);
begin
  RecommendCDS.Data:=HOSxP_GetDataSet('select ''N''  as chk ,r.* from ckup_recommend r');
end;

initialization
THOSxPCheckupRecommendSelectForm.classname;
end.
