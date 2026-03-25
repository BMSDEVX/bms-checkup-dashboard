unit HOSxPCheckupImportExcelFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, Menus, StdCtrls,
  cxButtons, ExtCtrls, cxGroupBox, JvExControls, JvNavigationPane, dxCore,
  dxCoreClasses, dxHashUtils, dxSpreadSheetCore, dxSpreadSheetCoreHistory,
  dxSpreadSheetConditionalFormatting, dxSpreadSheetConditionalFormattingRules,
  dxSpreadSheetClasses, dxSpreadSheetContainers, dxSpreadSheetFormulas,
  dxSpreadSheetHyperlinks, dxSpreadSheetFunctions, dxSpreadSheetGraphics,
  dxSpreadSheetPrinting, dxSpreadSheetTypes, dxSpreadSheetUtils,
  dxSkinscxPCPainter, comobj, dxBarBuiltInMenu, DBClient, dxSpreadSheet,
  cxLabel, Mask, JvExMask,DateUtils,
  JvToolEdit, cxProgressBar, cxTextEdit, cxMemo, dxSpreadSheetCoreStyles,
  dxSpreadSheetCoreStrs, dxSpreadSheetStyles, dxSpreadSheetCoreFormulas,
  dxSpreadSheetFormattedTextUtils, siauto;

type
  THOSxPDurableGoodImportExcelForm = class(TForm)
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    Panel2: TPanel;
    cxButton1: TcxButton;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButton7: TcxButton;
    cxGroupBox2: TcxGroupBox;
    dxSpreadSheet1: TdxSpreadSheet;
    JvFilenameEdit1: TJvFilenameEdit;
    cxProgressBar1: TcxProgressBar;
    procedure JvFilenameEdit1Change(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
  private
    FImportType: String;
    FCompID: Integer;
    { Private declarations }
    function RemoveQuotes(const S: string; const QuoteChar: Char): string;
    procedure SetImportType(const Value: String);
    procedure SetCompID(const Value: Integer);
    procedure ImportExcelCategory;

  var

    ARows, ACols, count: Integer;
    Excel, XLSheet: Variant;

    procedure ImportExcelPatient;

  public
    { Public declarations }
    property ImportType: String read FImportType write SetImportType;
    property CompID: Integer read FCompID write SetCompID;
  end;

var
  HOSxPDurableGoodImportExcelForm: THOSxPDurableGoodImportExcelForm;

implementation

{$R *.dfm}

uses hosxpdmu;

{ THOSxPDurableGoodImportExcelForm }
function EncodeDateTimeFromString(const ADateString: string): Variant;
var
  TempDateString: string;
  Year, Month, Day: Word;
  YearStr, MonthStr, DayStr: string;
  DashPos: Integer;
begin
  Result := Null; // ตั้งค่าเริ่มต้นเป็น Null
  TempDateString := ADateString; // คัดลอกค่า ADateString ไปยังตัวแปรใหม่
  try
    // แยกส่วนของปี
    DashPos := Pos('-', TempDateString);
    if DashPos = 0 then Exit;
    YearStr := Copy(TempDateString, 1, DashPos - 1);

    // แยกส่วนของเดือน
    Delete(TempDateString, 1, DashPos);
    DashPos := Pos('-', TempDateString);
    if DashPos = 0 then Exit;
    MonthStr := Copy(TempDateString, 1, DashPos - 1);

    // แยกส่วนของวัน
    Delete(TempDateString, 1, DashPos);
    DayStr := TempDateString;

    // แปลงค่าจากสตริงเป็นตัวเลข
    Year := StrToInt(YearStr);
    Month := StrToInt(MonthStr);
    Day := StrToInt(DayStr);

    // สร้างค่าประเภท TDateTime
    Result := EncodeDate(Year, Month, Day);
  except
    // คืนค่า Null หากเกิดข้อผิดพลาด
    Result := Null;
  end;
end;

// ตัวอย่างการเรียกใช้
procedure TestEncodeDateTime;
var
  DateValue: TDateTime;
begin
  DateValue := EncodeDateTimeFromString('1987-04-04');
  if DateValue = 0 then
    WriteLn('Error: Invalid date format.')
  else
    WriteLn('Encoded DateTime: ', DateToStr(DateValue));
end;

procedure THOSxPDurableGoodImportExcelForm.cxButton1Click(Sender: TObject);
begin
  Close;
end;

procedure THOSxPDurableGoodImportExcelForm.cxButton7Click(Sender: TObject);
begin

  if JvFilenameEdit1.Text = '' then
    Exit;

  try
    Excel := CreateOleObject('Excel.Application');
    Excel.Workbooks.Open(RemoveQuotes(JvFilenameEdit1.Text, '"'));
    XLSheet := Excel.Worksheets[1];
    ACols := XLSheet.UsedRange.Columns.count;
    ARows := XLSheet.UsedRange.Rows.count;

    try
      if FImportType = '1' then
      begin
        ImportExcelPatient;
      end;

    except
      on E: Exception do
        ShowMessage('Import error : ' + E.Message);
    end;

  finally
    Excel.Workbooks.Close;
  end;

end;

procedure THOSxPDurableGoodImportExcelForm.ImportExcelCategory;
var
  inv_durable_good_category_id, inv_durable_good_category_name,
    inv_durable_good_category_code, inv_durable_good_category_percent,
    inv_durable_good_category_year, alert_active: String;

  CategoryCDS: TClientDataSet;
  i: Integer;
begin

  DoShowWaitingDialog;
  cxProgressBar1.Properties.Min := 0;
  cxProgressBar1.Properties.Max := ARows;

  try
    CategoryCDS := TClientDataSet.Create(nil);
    for i := 2 to ARows do
    begin

      cxProgressBar1.Position := i;
      inv_durable_good_category_id := Excel.ActiveSheet.Cells[i, 1].Value;
      inv_durable_good_category_name := Excel.ActiveSheet.Cells[i, 2].Value;
      inv_durable_good_category_code := Excel.ActiveSheet.Cells[i, 3].Value;

      inv_durable_good_category_percent :=Excel.ActiveSheet.Cells[i, 4].Value;
      inv_durable_good_category_year := Excel.ActiveSheet.Cells[i, 5].Value;
      alert_active := Excel.ActiveSheet.Cells[i, 6].Value;

      CategoryCDS.Data := HOSxP_GetDataSet
        ('select * from inv_durable_good_category where inv_durable_good_category_id ='
        + inv_durable_good_category_id);

      if CategoryCDS.RecordCount = 0 then
      begin
        CategoryCDS.Append;
        CategoryCDS.FieldByName('inv_durable_good_category_id').AsInteger :=
          StrToInt(inv_durable_good_category_id);

        CategoryCDS.FieldByName('inv_durable_good_category_name').AsString :=
          inv_durable_good_category_name;
        CategoryCDS.FieldByName('inv_durable_good_category_code').AsString :=
          inv_durable_good_category_code;
        CategoryCDS.FieldByName('inv_durable_good_category_percent').AsString :=
          inv_durable_good_category_percent;
        CategoryCDS.FieldByName('inv_durable_good_category_year').AsString :=
          inv_durable_good_category_year;
        CategoryCDS.FieldByName('alert_active').AsString := alert_active;

        CategoryCDS.Post;
        if CategoryCDS.ChangeCount > 0 then
        begin
          HOSxP_UpdateDelta(CategoryCDS.Delta,
            'select * from inv_durable_good_category where inv_durable_good_category_id ='
            + inv_durable_good_category_id);
        end;
      end
    end;

  finally
    CategoryCDS.Free;
    DoHideWaitingDialog;
    Excel.Workbooks.Close;
    ShowMessage('Successful.');
    cxProgressBar1.Position := ARows;

  end;

end;

procedure THOSxPDurableGoodImportExcelForm.ImportExcelPatient;
var
  ckup_patient_comp_active, cid, patient_hn, ckup_patient_pname,
    ckup_patient_fname, ckup_patient_lname, ckup_patient_age,
    ckup_comp_position, ckup_patient_comp_type_id,birthdayStr: String;
  ckup_patient_comp_id: Integer;

  ckup_patient_birthdate: TDate;

  PatintCDS: TClientDataSet;
  positionCDS: TClientDataSet;
  StatusCDS: TClientDataSet;
  i, postion_id, status_id, pt_id: Integer;
  yy, mm, dd: Integer;
  DateArray: Array of String;
begin

  DoShowWaitingDialog;
  cxProgressBar1.Properties.Min := 0;
  cxProgressBar1.Properties.Max := ARows;

  try
    PatintCDS := TClientDataSet.Create(nil);
    for i := 2 to ARows do
    begin

      cxProgressBar1.Position := i;
      cid := Excel.ActiveSheet.Cells[i, 1].Value;
      patient_hn := Excel.ActiveSheet.Cells[i, 2].Value;
      ckup_patient_pname := Excel.ActiveSheet.Cells[i, 3].Value;
      ckup_patient_fname := Excel.ActiveSheet.Cells[i, 4].Value;
      ckup_patient_lname := Excel.ActiveSheet.Cells[i, 5].Value;
      try

         birthdayStr:=Excel.ActiveSheet.Cells[i,6].Value;
         SiMain.LogDebug('ckup_patient_birthdate:'+birthdayStr);
          ckup_patient_birthdate := EncodeDateTimeFromString(birthdayStr);
           SiMain.LogDebug('ckup_patient_birthdate::'+FormatDateTime('yyyy-mm-dd',ckup_patient_birthdate));

      except on E: Exception do
      SiMain.LogError('ckup_patient_birthdate:error:'+e.Message);
      end;

      ckup_patient_age := Excel.ActiveSheet.Cells[i, 7].Value;
      ckup_comp_position := Excel.ActiveSheet.Cells[i, 8].Value;
      ckup_patient_comp_type_id := Excel.ActiveSheet.Cells[i, 9].Value;
      ckup_patient_comp_active := Excel.ActiveSheet.Cells[i, 10].Value;

      // repeat
      // ckup_patient_comp_id := GetSerialNumber('ckup_patient_comp_id');
      // until (GetSQLData
      // ('select count(*) as cc from ckup_patient_comp where ckup_patient_comp_id='
      // + IntToStr(ckup_patient_comp_id)) = 0);

      PatintCDS.Data := HOSxP_GetDataSet
        ('select * from ckup_patient_comp where cid =' + QuotedStr(cid)
        +' and ckup_comp_id='+IntToStr(FCompID));

      if PatintCDS.RecordCount = 0 then
      begin
        PatintCDS.Append;

        pt_id := GetSerialNumberChkExist('ckup_patient_comp_id',
          'ckup_patient_comp', 'ckup_patient_comp_id');
        PatintCDS.FieldByName('ckup_patient_comp_id').AsInteger := pt_id;
      end else PatintCDS.edit;

      PatintCDS.FieldByName('ckup_patient_comp_active').AsString :=
        ckup_patient_comp_active;
      PatintCDS.FieldByName('ckup_patient_comp_regdate').AsDateTime :=
        GetServerDate;
      PatintCDS.FieldByName('cid').AsString := cid;
      PatintCDS.FieldByName('ckup_comp_id').AsInteger := FCompID;

      if Trim(ckup_comp_position) <> '' then
      begin
        positionCDS := TClientDataSet.Create(nil);
        try
          positionCDS.Data :=
            HOSxP_GetDataSet('select * from ckup_comp_position ' +
            'where ckup_comp_position_name =' + QuotedStr(ckup_comp_position));
          if positionCDS.RecordCount > 0 then
          begin
            positionCDS.edit;
            PatintCDS.FieldByName('ckup_comp_position_id').AsInteger :=
              positionCDS.FieldByName('ckup_comp_position_id').AsInteger;

          end
          else
          begin
            positionCDS.Append;
            postion_id := GetSerialNumberChkExist('ckup_comp_position_id',
              'ckup_comp_position', 'ckup_comp_position_id');
            positionCDS.FieldByName('ckup_comp_position_id').AsInteger :=
              postion_id;
            positionCDS.FieldByName('ckup_comp_position_name').AsString :=
              ckup_comp_position;
            PatintCDS.FieldByName('ckup_comp_position_id').AsInteger :=
              postion_id;
            positionCDS.Post;
            if positionCDS.ChangeCount > 0 then
            begin
              HOSxP_UpdateDelta(positionCDS.Delta,
                'select * from ckup_comp_position where ckup_comp_position_id ='
                + IntToStr(postion_id));
            end;
          end
        finally
          positionCDS.Free;
        end;
      end;

      if Trim(ckup_patient_comp_type_id) <> '' then
      begin
        StatusCDS := TClientDataSet.Create(nil);
        try
          StatusCDS.Data := HOSxP_GetDataSet
            ('select * from ckup_patient_comp_type ' +
            'where ckup_patient_comp_type_name =' +
            QuotedStr(ckup_patient_comp_type_id));
          if StatusCDS.RecordCount > 0 then
          begin
            StatusCDS.edit;
            PatintCDS.FieldByName('ckup_patient_comp_type_id').AsInteger :=
              StatusCDS.FieldByName('ckup_patient_comp_type_id').AsInteger;

          end
          else
          begin
            StatusCDS.Append;
            status_id := GetSerialNumberChkExist('ckup_patient_comp_type_id',
              'ckup_patient_comp_type', 'ckup_patient_comp_type_id');
            StatusCDS.FieldByName('ckup_patient_comp_type_id').AsInteger :=
              status_id;
            StatusCDS.FieldByName('ckup_patient_comp_type_name').AsString :=
              ckup_patient_comp_type_id;
            PatintCDS.FieldByName('ckup_patient_comp_type_id').AsInteger :=
              status_id;
            StatusCDS.Post;
            if StatusCDS.ChangeCount > 0 then
            begin
              HOSxP_UpdateDelta(StatusCDS.Delta,
                'select * from ckup_patient_comp where cid =' + QuotedStr(cid));
            end;
          end
        finally
          StatusCDS.Free;
        end;
      end;

      // PatintCDS.FieldByName('ckup_comp_position_id').AsString := alert_active;
      PatintCDS.FieldByName('patient_hn').AsString := patient_hn;

      PatintCDS.FieldByName('last_update').AsDateTime := GetServerDate;
      PatintCDS.FieldByName('staff').AsString := flgn;

      PatintCDS.FieldByName('ckup_patient_pname').AsString :=
        ckup_patient_pname;
      PatintCDS.FieldByName('ckup_patient_fname').AsString :=
        ckup_patient_fname;
      PatintCDS.FieldByName('ckup_patient_lname').AsString :=
        ckup_patient_lname;

      // yy := StrToIntDef(copy(ckup_patient_birthdate,1,4),0);
      // mm := StrToIntDef(copy(ckup_patient_birthdate,5,2),0);
      // dd := StrToIntDef(copy(ckup_patient_birthdate,7,2),0);

      PatintCDS.FieldByName('ckup_patient_birthdate').AsDateTime :=
        ckup_patient_birthdate;
      PatintCDS.FieldByName('ckup_patient_age').AsFloat :=
        StrToFloat(ckup_patient_age);
      // SiMain.LogDebug('ckup_patient_birthdate '+ckup_patient_birthdate);

      PatintCDS.Post;
      if PatintCDS.ChangeCount > 0 then
      begin
        HOSxP_UpdateDelta(PatintCDS.Delta,
          'select * from ckup_patient_comp where ckup_patient_comp_id =' +
          IntToStr(ckup_patient_comp_id));
      end;
    end

  finally
    PatintCDS.Free;
    DoHideWaitingDialog;
    Excel.Workbooks.Close;
    ShowMessage('Successful.');
    cxProgressBar1.Position := ARows;

  end;

end;

procedure THOSxPDurableGoodImportExcelForm.JvFilenameEdit1Change
  (Sender: TObject);
begin
  if JvFilenameEdit1.Text <> '' then
  begin
    try

      DoShowWaitingDialog;
      dxSpreadSheet1.LoadFromFile(RemoveQuotes(JvFilenameEdit1.Text, '"'));
      DoHideWaitingDialog;
    except

    end;

  end;
end;

function THOSxPDurableGoodImportExcelForm.RemoveQuotes(const S: string;
  const QuoteChar: Char): string;
var
  Len: Integer;
begin
  Result := S;

  Len := Length(Result);

  if (Len < 2) then
    Exit; // Quoted text must have at least 2 chars
  if (Result[1] <> QuoteChar) then
    Exit; // Text is not quoted
  if (Result[Len] <> QuoteChar) then
    Exit; // Text is not quoted

  System.Delete(Result, Len, 1);
  System.Delete(Result, 1, 1);

  Result := StringReplace(Result, QuoteChar + QuoteChar, QuoteChar,
    [rfReplaceAll]);
end;

procedure THOSxPDurableGoodImportExcelForm.SetCompID(const Value: Integer);
begin
  FCompID := Value;
end;

procedure THOSxPDurableGoodImportExcelForm.SetImportType(const Value: String);
begin
  FImportType := Value;

end;
initialization
THOSxPDurableGoodImportExcelForm.classname;
end.
