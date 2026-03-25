unit HOSxPCheckupImportResultOutLabXrayFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, HOSxPCheckupStandardHOSxPXE4FormUnit, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Menus, dxSkinsCore,
  dxSkinsDefaultPainters, cxControls, cxContainer, cxEdit, Grids,
  cxGroupBox, StdCtrls, cxButtons, ExtCtrls, JvExControls,
  JvNavigationPane, siComp, siLangRT, cxLabel, Mask, JvExMask, JvToolEdit,ComObj, DB, DBClient, DBGrids, cxSplitter, cxProgressBar;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupImportResultOutLabXrayForm = class(THOSxPCheckupStandardHOSxPXE4Form)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxGroupBox1: TcxGroupBox;
    StringGrid1: TStringGrid;
    cxButton2: TcxButton;
    JvFilenameEdit1: TJvFilenameEdit;
    cxLabel1: TcxLabel;
    cxButton3: TcxButton;
    ImpCDS: TClientDataSet;
    ImpDS: TDataSource;
    DBGrid1: TDBGrid;
    cxSplitter1: TcxSplitter;
    cxProgressBar1: TcxProgressBar;
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    class procedure DoShowForm;
  end;

var
  HOSxPCheckupImportResultOutLabXrayForm: THOSxPCheckupImportResultOutLabXrayForm;

implementation

uses BMSCheckupDMU, HOSxPDMU, DateUtils;

{$R *.dfm}
procedure THOSxPCheckupImportResultOutLabXrayForm.cxButton1Click(
  Sender: TObject);
begin
 Close;
end;

procedure THOSxPCheckupImportResultOutLabXrayForm.cxButton2Click(
  Sender: TObject);
var
    i, j, Cols ,Rows, rEmp, cEmp: Integer;
    Excel, XLSheet: Variant;
begin
  if JvFilenameEdit1.FileName = '' then
    Exit;

  Excel:= CreateOleObject('Excel.Application');
  Excel.Workbooks.Open(JvFilenameEdit1.FileName);
  XLSheet := Excel.Worksheets[1];
  Cols := 15;
  Rows := XLSheet.UsedRange.Rows.Count;
  cEmp := 0;

  cxProgressBar1.Properties.Max := Rows;
  cxProgressBar1.Properties.min := 0;
  ImpCDS.Data := hosxp_getdataset('select 0 pre_visit_id, vstdate pre_vstdate,' +
  ' patient_hn, 0 official_number, ckup_prog_id, vn, vstdate, ckup_lab_note out_result, '+
  ' ckup_lab_note out_type, ckup_lab_note out_note  '+
  ' from ckup_ovst where 0>1 ');
  //StringGrid1.RowCount := 0;

 try
  for i:=1 to Rows do
  begin
    cEmp := 0;
    for j:=1 to Cols do
    begin

      if vartostr(Excel.ActiveSheet.Cells[i,j].value) = '' then
         inc(cEmp);

      if cEmp = Cols then
      begin

          inc(rEmp);
          Continue;
      end;

      StringGrid1.Cells[j,i]:=Excel.ActiveSheet.Cells[i,j].value;

    end;

    if i > 1 then
    begin
      ImpCDS.Append;

      ImpCDS.FieldByName('pre_visit_id').AsInteger := strtoint(Excel.ActiveSheet.Cells[i,1].value);
      if VarToStr(Excel.ActiveSheet.Cells[i,2].value) <> '' then
      begin

           ImpCDS.FieldByName('pre_vstdate').AsDateTime := StrToDate(Excel.ActiveSheet.Cells[i,2].value);
      end;
      ImpCDS.FieldByName('patient_hn').AsString := (Excel.ActiveSheet.Cells[i,3].value);
      ImpCDS.FieldByName('official_number').AsString := (Excel.ActiveSheet.Cells[i,4].value);

      ImpCDS.FieldByName('ckup_prog_id').AsVariant := getsqldata('select ckup_prog_id '+
               ' from ckup_prog where ckup_prog_name = '''+
               vartostr(Excel.ActiveSheet.Cells[i,8].value)+''' ');

      if ImpCDS.FieldByName('ckup_prog_id').isnull then
        ImpCDS.FieldByName('ckup_prog_id').AsVariant :=  VarToStr(
        getsqldata('select o.ckup_prog_id from ckup_pre_visit v, ckup_ovst o '+
               ' where v.ckup_ovst_id = o.ckup_ovst_id '+
               ' and v.ckup_pre_visit_id = '''+
               vartostr(Excel.ActiveSheet.Cells[i,1].value)+''' '));

      ImpCDS.FieldByName('vn').AsString := VarToStr(getsqldata('select o.vn from ckup_pre_visit v, ckup_ovst o '+
               ' where v.ckup_ovst_id = o.ckup_ovst_id '+
               ' and v.ckup_pre_visit_id = '''+vartostr(Excel.ActiveSheet.Cells[i,1].value)+''' ')); //(Excel.ActiveSheet.Cells[i,2].value);

      if VarToStr(Excel.ActiveSheet.Cells[i,11].value) <> '' then
      begin
        if YearOf(StrToDate(Excel.ActiveSheet.Cells[i,11].value)) > 2500 then
           ImpCDS.FieldByName('vstdate').AsDateTime := IncYear(StrToDate(Excel.ActiveSheet.Cells[i,11].value),-543)
        else
          ImpCDS.FieldByName('vstdate').AsDateTime := StrToDate(Excel.ActiveSheet.Cells[i,11].value);
      end;
      ImpCDS.FieldByName('out_type').AsString := (Excel.ActiveSheet.Cells[i,12].value);
      ImpCDS.FieldByName('out_result').AsString := (Excel.ActiveSheet.Cells[i,13].value);
      ImpCDS.FieldByName('out_note').AsString := (Excel.ActiveSheet.Cells[i,14].value);
      ImpCDS.Post;
    end;

     cxProgressBar1.Position := i;
     Application.ProcessMessages;

    if rEmp = 5 then
       Break;




  end;

//  StringGrid1.ColCount := (j-cEmp)+1;
//  StringGrid1.RowCount := (i-rEmp)+1;

 finally
   Excel.Workbooks.Close;
 end;

 StringGrid1.RowCount := i;
 cxProgressBar1.Properties.Max := cxProgressBar1.Position;
end;

procedure THOSxPCheckupImportResultOutLabXrayForm.cxButton3Click(
  Sender: TObject);
  var OutLabXrayCDS, MedVisitCDS : TClientDataSet;
  medID : integer;
begin
  OutLabXrayCDS := TClientDataSet.Create(nil);
  MedVisitCDS := TClientDataSet.Create(nil);
  cxProgressBar1.Properties.Max := ImpCDS.RecordCount;
  cxProgressBar1.Properties.Min := 0;

  ImpCDS.First;
  while not ImpCDS.Eof do
  begin
   MedVisitCDS.Data := HOSxP_GetDataSet('select * from ckup_medical_visit '+
   ' where vn = '''+ImpCDS.FieldByName('vn').AsString+''' '+
   ' and ckup_prog_id = '''+ImpCDS.FieldByName('ckup_prog_id').AsString+''' ');

   if MedVisitCDS.RecordCount = 0 then
   begin
      MedVisitCDS.Append;
      repeat
          medID := GetSerialNumber('ckup_medical_visit_id');
      until getsqldata('select count(*) from ckup_medical_visit '+
      ' where ckup_medical_visit_id = '''+IntToStr(medID)+''' ') = 0;
      MedVisitCDS.FieldByName('ckup_medical_visit_id').AsInteger := medID;
      MedVisitCDS.FieldByName('vn').AsString := ImpCDS.FieldByName('vn').AsString;
      MedVisitCDS.FieldByName('ckup_medical_visit_date').AsDateTime := ImpCDS.FieldByName('vstdate').AsDateTime;
      MedVisitCDS.FieldByName('ckup_medical_visit_program').AsString := 'Y';
      MedVisitCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;
      MedVisitCDS.FieldByName('staff').AsString := username;
      MedVisitCDS.Post;

      if MedVisitCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(MedVisitCDS,'select * from ckup_medical_visit '+
       ' where vn = '''+ImpCDS.FieldByName('vn').AsString+''' '+
       ' and ckup_prog_id = '''+ImpCDS.FieldByName('ckup_prog_id').AsString+''' ','','','');
       MedVisitCDS.MergeChangeLog;
      end;
   end else medID := MedVisitCDS.FieldByName('ckup_medical_visit_id').AsInteger;

   OutLabXrayCDS.Data := HOSxP_GetDataSet('select * from ckup_out_lab_xray '+
   ' where vn = '''+ImpCDS.FieldByName('vn').AsString+''' '+
   ' and ckup_medical_visit_id = '''+IntToStr(medID)+''' '+
   ' and ckup_out_lab_xray_name = '''+ImpCDS.FieldByName('out_type').AsString+''' ');

   if OutLabXrayCDS.RecordCount = 0 then
   begin

      OutLabXrayCDS.Append;
      repeat
       OutLabXrayCDS.FieldByName('ckup_out_lab_xray_id').AsInteger := GetSerialNumber('ckup_out_lab_xray_id');
      until getsqldata('select count(*) from ckup_out_lab_xray '+
      ' where ckup_out_lab_xray_id = '''+OutLabXrayCDS.FieldByName('ckup_out_lab_xray_id').AsString+''' ') = 0;

      OutLabXrayCDS.FieldByName('vn').AsString := ImpCDS.FieldByName('vn').AsString;
      OutLabXrayCDS.FieldByName('ckup_medical_visit_id').AsInteger := medID;
      OutLabXrayCDS.FieldByName('ckup_out_lab_xray_date').AsDateTime := ImpCDS.FieldByName('vstdate').AsDateTime;
      OutLabXrayCDS.FieldByName('ckup_out_lab_xray_name').AsString := ImpCDS.FieldByName('out_type').AsString;
      OutLabXrayCDS.FieldByName('ckup_out_lab_xray_result').AsString := ImpCDS.FieldByName('out_result').AsString;
      OutLabXrayCDS.FieldByName('ckup_out_lab_xray_note').AsString := ImpCDS.FieldByName('out_note').AsString;
      OutLabXrayCDS.FieldByName('staff').AsString := username;
      OutLabXrayCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;
      OutLabXrayCDS.Post;

      if OutLabXrayCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta_log(OutLabXrayCDS,'select * from ckup_out_lab_xray '+
      ' where ckup_out_lab_xray_id = '''+OutLabXrayCDS.FieldByName('ckup_out_lab_xray_id').AsString+''' ','','','');
        OutLabXrayCDS.MergeChangeLog;
      end;

   end;

   if (ImpCDS.RecNo mod 10) = 0 then
       Application.ProcessMessages;

   cxProgressBar1.Position := ImpCDS.RecNo;
   ImpCDS.Next;
  end;
  MessageDlg('Import Done!!',mtInformation,[mbok],0);

end;

class procedure THOSxPCheckupImportResultOutLabXrayForm.DoShowForm;
var aForm : THOSxPCheckupImportResultOutLabXrayForm;
begin
  aForm := THOSxPCheckupImportResultOutLabXrayForm.Create(nil);
  try
    aForm.ShowModal;
  finally
    aForm.Free;
  end;
end;

procedure THOSxPCheckupImportResultOutLabXrayForm.FormShow(
  Sender: TObject);
begin
 cxSplitter1.CloseSplitter;
end;
initialization
THOSxPCheckupImportResultOutLabXrayForm.classname;
end.
