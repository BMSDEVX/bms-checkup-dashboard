unit HOSxPCheckupFindEMPFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, HOSxPCheckupStandardHOSxPXE4FormUnit, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinsDefaultPainters, cxControls,
  cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, DB, cxDBData, cxTextEdit, cxButtonEdit,
  cxMaskEdit, cxLabel, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox, StdCtrls,
  cxButtons, JvExControls, JvNavigationPane, ExtCtrls, siComp, siLangRT,
  DBClient, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupFindEMPForm = class(THOSxPCheckupStandardHOSxPXE4Form)
    Panel1: TPanel;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButton1: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3Column2: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    EmpCDS: TClientDataSet;
    EmpDS: TDataSource;
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxGridDBColumn6GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxTextEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    Fhn: string;
    procedure Sethn(const Value: string);
    procedure RefreshData;

    { Private declarations }
  public
    { Public declarations }
    property hn : string read Fhn write Sethn;
    class function CheckupFindEMP : string;
  end;

var
  HOSxPCheckupFindEMPForm: THOSxPCheckupFindEMPForm;

implementation
uses HOSxPDMU, BMSCheckupDMU ;
{$R *.dfm}

{ THOSxPCheckupStandardHOSxPXE4Form1 }

class function THOSxPCheckupFindEMPForm.CheckupFindEMP: string;
 var fform : THOSxPCheckupFindEMPForm;
begin
   result := '';
    fform := THOSxPCheckupFindEMPForm.Create(application);
    try
      fform.ShowModal;
      result := fform.hn;
    finally
      fform.Free;
    end;
end;

procedure THOSxPCheckupFindEMPForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupFindEMPForm.cxButton2Click(Sender: TObject);
begin
  RefreshData;
end;

procedure THOSxPCheckupFindEMPForm.cxButton3Click(Sender: TObject);
begin
 if not EmpCDS.Active then
    Close;

 if EmpCDS.RecordCount = 0 then
     Exit;

  Fhn := EmpCDS.FieldByName('hn').AsString;
  Close;
end;

procedure THOSxPCheckupFindEMPForm.cxGridDBColumn6GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupFindEMPForm.cxTextEdit1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_RETURN then
    RefreshData;
end;

procedure THOSxPCheckupFindEMPForm.RefreshData;
var str : string;
begin
 if trim(cxTextEdit1.Text) = '' then
     str := ' limit 100 '
 else str := ' and concat(c.ckup_patient_pname,c.ckup_patient_fname, '+
      ' ''  '',c.ckup_patient_lname) like ''%'+cxTextEdit1.Text+'%'' '+
      ' or c.patient_hn like ''%'+cxTextEdit1.Text+'%'' ';

  EmpCDS.Data := HOSxP_GetDataSet('select concat(c.ckup_patient_pname,c.ckup_patient_fname, '+
      ' ''  '',c.ckup_patient_lname)as ptname '+
      ' ,c.cid,'+AgeSQL('c.ckup_patient_birthdate')+' as age '+
      ' ,cp.ckup_comp_position_name, c.patient_hn,c.ckup_patient_comp_id '+
      ' ,c.patient_hn as hn, c.emp_id, e.emp_official_number '+
      ' from ckup_patient_comp c '+
      ' left outer join emp e on c.emp_id = e.emp_id '+
      ' left outer join ckup_comp_position cp on ' +
        ' cp.ckup_comp_position_id = c.ckup_comp_position_id  '+
      ' where c.ckup_patient_comp_active = ''Y'' '+str);
end;

procedure THOSxPCheckupFindEMPForm.Sethn(const Value: string);
begin
  Fhn := Value;
end;
 initialization
THOSxPCheckupFindEMPForm.classname;
end.
