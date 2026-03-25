unit HOSxPCheckupDocumentPrintFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, Menus, StdCtrls,
  cxButtons, ExtCtrls, cxLabel, JvExControls, JvNavigationPane, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxGroupBox, Printers, bmsApplicationUtil
  ,Rtti, DB, DBClient;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupDocumentPrintForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxLabel2: TcxLabel;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox3: TcxGroupBox;
    PrintCombo1: TcxComboBox;
    cxLabel15: TcxLabel;
    checkPrint1: TcxCheckBox;
    PrintCombo2: TcxComboBox;
    cxLabel1: TcxLabel;
    checkPrint2: TcxCheckBox;
    PrintCombo4: TcxComboBox;
    cxLabel3: TcxLabel;
    checkPrint4: TcxCheckBox;
    cxButton2: TcxButton;
    FormCombo1: TcxComboBox;
    cxLabel4: TcxLabel;
    FormCombo2: TcxComboBox;
    cxLabel5: TcxLabel;
    FormCombo4: TcxComboBox;
    cxLabel6: TcxLabel;
    cxGroupBox4: TcxGroupBox;
    PrintCombo3: TcxComboBox;
    cxLabel7: TcxLabel;
    checkPrint3: TcxCheckBox;
    FormCombo3: TcxComboBox;
    cxLabel8: TcxLabel;
    ModuleCombobox: TcxComboBox;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormCombo1PropertiesInitPopup(Sender: TObject);
    procedure FormCombo2PropertiesInitPopup(Sender: TObject);
    procedure FormCombo3PropertiesInitPopup(Sender: TObject);
    procedure FormCombo4PropertiesInitPopup(Sender: TObject);
  private
    Fcdsdata: OleVariant;
    FByFormClass: string;
    FParameter : string;
    cds : TClientDataSet;
    procedure Setcdsdata(const Value: OleVariant);
    procedure SetByFormClass(const Value: string);
    procedure UpdateTempReport;
   
    { Private declarations }
  public
    { Public declarations }
    property cdsdata : OleVariant read Fcdsdata write Setcdsdata;
    property ByFormClass : string read FByFormClass write SetByFormClass;
    class function DoShowPrintTempReport(PrintByFormClass:string; xTempReportCds:OleVariant) : boolean;
    class procedure DoShowPrint1Parameter(xParameter : string);
  end;

var
  HOSxPCheckupDocumentPrintForm: THOSxPCheckupDocumentPrintForm;

implementation
uses HOSxPDMU,BMSApplicationConstUnit;
{$R *.dfm}

procedure THOSxPCheckupDocumentPrintForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPCheckupDocumentPrintForm.cxButton2Click(Sender: TObject);
var ar:TValueArray;
  i : integer;
  TempreportID : string;
  tc : TClientDataSet;
begin

   UpdateTempReport;
   safeloadpackage('ReportBuilderPackage.bpl');

     for i := 1 to 4 do
     begin
        if Tcxcheckbox(FindComponent('checkPrint'+IntToStr(i))).Checked  then
        begin
         if TcxComboBox(FindComponent('FormCombo'+IntToStr(i))).ItemIndex = -1 then
         begin
             ShowMessage('ไม่ได้เลือกแบบ Form เอกสาร '+IntToStr(i));
             abort;
         end;

         if TcxComboBox(FindComponent('PrintCombo'+IntToStr(i))).itemindex = -1 then
         begin
             ShowMessage('ไม่ได้เลือกแบบ เครื่องพิมพ์ เอกสาร '+IntToStr(i));
             abort;
         end;
          setlength(ar,1);
          ar[0]:= tvalue.From(FByFormClass);
          ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
            [TcxComboBox(FindComponent('FormCombo'+IntToStr(i))).text,
            tvalue.From(ar),TcxComboBox(FindComponent('PrintCombo'+IntToStr(i))).text]);
        end;

     end;
   ModalResult := mrOk;
end;

class procedure THOSxPCheckupDocumentPrintForm.DoShowPrint1Parameter(
  xParameter: string);
var xform : THOSxPCheckupDocumentPrintForm;

begin
    xform := THOSxPCheckupDocumentPrintForm.Create(application);
    try
      xform.ByFormClass := xParameter;
      xform.ShowModal;
    finally
      xform.Free;
    end;


end;


class function THOSxPCheckupDocumentPrintForm.DoShowPrintTempReport(
  PrintByFormClass: string; xTempReportCds: OleVariant): boolean;
  var xform : THOSxPCheckupDocumentPrintForm;
begin
  result := false;
    xform := THOSxPCheckupDocumentPrintForm.Create(application);
    try
      xform.ModalResult := mrCancel;
      xform.ByFormClass := PrintByFormClass;
      xform.cdsdata := xTempReportCds;
      xform.ShowModal;
      result := xform.ModalResult = mrok ;
    finally
      xform.Free;
    end;

end;

procedure THOSxPCheckupDocumentPrintForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
// Action := cafree;
end;

procedure THOSxPCheckupDocumentPrintForm.FormCombo1PropertiesInitPopup(
  Sender: TObject);
  var i : integer;
begin

     GetListFromTableEx4(
     TcxComboBox(sender).Properties.Items
     ,'select name from reporttemplate where module = '''+ModuleCombobox.Text+''' ');

end;

procedure THOSxPCheckupDocumentPrintForm.FormCombo2PropertiesInitPopup(
  Sender: TObject);
begin
  GetListFromTableEx4(
     TcxComboBox(sender).Properties.Items
     ,'select name from reporttemplate where module = '''+ModuleCombobox.Text+
     ''' ');
end;

procedure THOSxPCheckupDocumentPrintForm.FormCombo3PropertiesInitPopup(
  Sender: TObject);
begin
  GetListFromTableEx4(
     TcxComboBox(sender).Properties.Items
     ,'select name from reporttemplate where module = '''+ModuleCombobox.Text+
     ''' ');
end;

procedure THOSxPCheckupDocumentPrintForm.FormCombo4PropertiesInitPopup(
  Sender: TObject);
begin
  GetListFromTableEx4(
     TcxComboBox(sender).Properties.Items
     ,'select name from reporttemplate where module = '''+ModuleCombobox.Text+
     ''' ');
end;

procedure THOSxPCheckupDocumentPrintForm.FormCreate(Sender: TObject);
var i : integer;
begin
  GetListFromTableEx4( modulecombobox.Properties.Items,
   ' select module from reporttemplate group by module');
  for i := 1 to 4 do
  begin
//     GetListFromTableEx4(
//     TcxComboBox(FindComponent('FormCombo'+IntToStr(i))).Properties.Items
//     ,'select name from reporttemplate ');
     TcxComboBox(FindComponent('printCombo'+IntToStr(i))).Properties.Items.Assign(Printer.Printers);
  end;
end;

procedure THOSxPCheckupDocumentPrintForm.SetByFormClass(const Value: string);
begin
  FByFormClass := Value;
end;

procedure THOSxPCheckupDocumentPrintForm.Setcdsdata(const Value: OleVariant);
var i : integer;
    tc :TClientDataSet;
begin
  Fcdsdata := Value;

  cds := TClientDataSet.Create(nil);
  cds.Data := Fcdsdata;
  if cds.RecordCount = 0 then
  begin
     cds.Close;
     Exit;
  end;

     tc := TClientDataSet.Create(nil);
     tc.Data := hosxp_getdataset('select * from tempreport '+
     ' where id = '''+FByFormClass+''' ');

     if tc.RecordCount > 0 then
     begin
        while not tc.Eof do
        begin
          tc.Delete;
        end;
        if tc.ChangeCount > 0 then
         hosxp_updatedelta(tc.Delta,
          'select * from tempreport '+
          ' where id = '''+FByFormClass+''' ');
     end;


     tc.Free;

end;

procedure THOSxPCheckupDocumentPrintForm.UpdateTempReport;
begin
   if not Assigned(cds) then
       Exit;

   if cds.Active then
   begin
       if cds.RecordCount = 0 then
       begin
           ShowMessage('ไม่พบรายการพิมพ์!! ');
           Exit;
       end;

       cds.First;
       while not cds.Eof do
       begin
           cds.Edit;
           cds.FieldByName('name20').AsString := username;
           cds.FieldByName('date4').AsDateTime := now;
           cds.Post;
           cds.Next;
       end;
       if cds.ChangeCount > 0 then
       hosxp_updatedelta(cds.Delta,'select * from tempreport '+
          ' where id = '''+FByFormClass+''' ');

   end;
end;
 initialization
THOSxPCheckupDocumentPrintForm.classname;
end.
