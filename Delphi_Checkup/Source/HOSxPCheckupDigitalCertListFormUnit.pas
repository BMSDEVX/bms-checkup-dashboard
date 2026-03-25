unit HOSxPCheckupDigitalCertListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, DB, cxDBData, cxCurrencyEdit,
  cxCheckBox, cxContainer, Menus, StdCtrls, cxButtons, cxLabel, cxTextEdit,
  cxGroupBox, JvExControls, JvNavigationPane, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, ComCtrls, dxCore, cxDateUtils, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxCalendar,
  ExtCtrls, DBClient;
 {$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupDigitalCertListForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxButton5: TcxButton;
    cxGroupBox2: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxDateEdit1: TcxDateEdit;
    cxLabel2: TcxLabel;
    cxDateEdit2: TcxDateEdit;
    cxLabel3: TcxLabel;
    DoctorCertDS: TDataSource;
    DoctorCertCDS: TClientDataSet;
    DoctorCDS: TClientDataSet;
    DoctorDS: TDataSource;
    cxLookupComboBox1: TcxLookupComboBox;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
      procedure DoRefreshData;
       Class procedure DoShowForm;
  end;

var
  HOSxPCheckupDigitalCertListForm: THOSxPCheckupDigitalCertListForm;

implementation

 uses HOSxPDMU,BMSApplicationutil;
{$R *.dfm}

procedure THOSxPCheckupDigitalCertListForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupDigitalCertListForm.cxButton5Click(Sender: TObject);
begin
 DoRefreshData;
end;

procedure THOSxPCheckupDigitalCertListForm.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
AText:= IntToStr(ARecordIndex+1);
end;

procedure THOSxPCheckupDigitalCertListForm.DoRefreshData;
var sql : string;
begin
 if vartostr(cxLookupComboBox1.EditValue)<> '' then
 sql := ' and cer.doctor_code ='''+vartostr(cxLookupComboBox1.EditValue)+'''';

 DoctorCertCDS.Data := HOSxP_GetDataSet(' SELECT   ov.vstdate,concat ( pa.pname, pa.fname,'' '', pa.lname ) ptname,  '
    + ' 	d.NAME doctorname,  '
    + ' 	o.NAME staffname,  '
    + ' 	cer.*   '
    + ' FROM  '
    + ' 	ckup_cert cer  '
    + ' 	INNER JOIN patient pa ON pa.hn = cer.hn  '
    + '   INNER JOIN ovst ov on ov.vn =  cer.vn '
    + ' 	LEFT JOIN doctor d ON d.code = cer.doctor_code  '
    + ' 	LEFT JOIN opduser o ON o.loginname = cer.ckup_staff_entry  '
    +' where cer.ckup_issue_date between '''+FormatDateTime('yyyy-mm-dd',cxDateEdit1.Date)+''''
    +' and  '''+FormatDateTime('yyyy-mm-dd',cxDateEdit2.Date)+''''+sql
    +' order by ov.vstdate desc');
end;

class procedure THOSxPCheckupDigitalCertListForm.DoShowForm;
begin
  FindShowForm(THOSxPCheckupDigitalCertListForm,'');
end;

procedure THOSxPCheckupDigitalCertListForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action:= caFree;
end;

procedure THOSxPCheckupDigitalCertListForm.FormCreate(Sender: TObject);
begin
  DoctorCDS.Data := HOSxP_GetDataSet('select * from doctor where active=''Y''');
 cxDateEdit1.Date := GetServerDate;
 cxDateEdit2.Date := GetServerDate;
end;

procedure THOSxPCheckupDigitalCertListForm.FormShow(Sender: TObject);
begin
DoRefreshData;
end;

initialization
THOSxPCheckupDigitalCertListForm.classname;
end.
