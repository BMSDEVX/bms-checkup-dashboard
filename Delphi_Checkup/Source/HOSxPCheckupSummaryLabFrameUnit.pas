unit HOSxPCheckupSummaryLabFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxGroupBox, DBClient, cxGridCardView, cxGridDBCardView,
  cxGridCustomLayoutView, cxSplitter, dxBarBuiltInMenu, cxPC, ExtCtrls,
  cxDBLookupComboBox, cxImageComboBox, ImgList, cxImageList;

type
  THOSxPCheckupSummaryLabFrame = class(TFrame)
    LabItemsCDS: TClientDataSet;
    LabItemsDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    LabGroupCDS: TClientDataSet;
    LabGroupDS: TDataSource;
    SummaryCDS: TClientDataSet;
    SummaryDS: TDataSource;
    cxGroupBox2: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBCardView1: TcxGridDBCardView;
    cxGrid1DBCardView1Row1: TcxGridDBCardViewRow;
    cxGrid1DBCardView1Row2: TcxGridDBCardViewRow;
    cxGrid1DBCardView1Row3: TcxGridDBCardViewRow;
    cxGrid1DBCardView1Row4: TcxGridDBCardViewRow;
    cxGrid1DBCardView1Row5: TcxGridDBCardViewRow;
    cxGrid1Level1: TcxGridLevel;
    Panel1: TPanel;
    cxGroupBox4: TcxGroupBox;
    cxGrid3: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1Column1: TcxGridDBColumn;
    cxGrid3DBTableView1Column2: TcxGridDBColumn;
    cxGrid3DBTableView1Column3: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    cxGroupBox3: TcxGroupBox;
    cxgrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBCardView1: TcxGridDBCardView;
    cxGridDBCardViewRow1: TcxGridDBCardViewRow;
    cxGridDBCardViewRow2: TcxGridDBCardViewRow;
    cxGridDBCardViewRow3: TcxGridDBCardViewRow;
    cxGridDBCardViewRow4: TcxGridDBCardViewRow;
    cxGridDBCardViewRow5: TcxGridDBCardViewRow;
    cxGridLevel1: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    cxSplitter2: TcxSplitter;
    LabGroupListCDS: TClientDataSet;
    LabGroupListDS: TDataSource;
    LabResultTypeCDS: TClientDataSet;
    LabResultTypeDS: TDataSource;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    cxGrid3DBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid3DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid3DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    FVN: String;
    FMedicalVisitID: integer;
    procedure SetVN(const Value: String);
    procedure DoRefreshData;
    procedure SetMedicalVisitID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property VN:String read FVN write SetVN;
    procedure DoSaveData;
    property MedicalVisitID:integer read FMedicalVisitID write SetMedicalVisitID;
  end;

  const LabFormName = 'CHECKUP';
implementation
uses hosxpdmu;

{$R *.dfm}

{ THOSxPCheckupSummaryLabFrame }
function Genchar(s: integer): string;
var g : string;
begin
  g := ' ';
  while Length(g) < s do
  begin
    g:= g+' ';
  end;
  result := g;

end;
procedure THOSxPCheckupSummaryLabFrame.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText:=IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupSummaryLabFrame.cxGrid3DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
   AText:=IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupSummaryLabFrame.cxGrid3DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
 if not LabGroupCDS.Active then    exit;

 LabGroupListCDS.Data:=HOSxP_GetDataSet(' SELECT  '
+ '   h.lab_order_number,    '
+ '   los.lab_name lab_type_name,  '
+ ' 	o.lab_items_code,  '
+ ' 	i.lab_items_name,  '
+ ' 	o.lab_order_result,  '
+ ' 	i.lab_items_unit,  '
+ ' 	i.lab_items_normal_value,   '
+ '   o.abnormal_result '
+ ' FROM  '
+ ' 	lab_head h  '
+ ' 	INNER JOIN lab_order_service los ON los.lab_order_number =   '
+ ' h.lab_order_number  '
+ ' 	INNER JOIN lab_order o ON h.lab_order_number = o.lab_order_number  '
+ ' 	INNER JOIN lab_items i ON o.lab_items_code = i.lab_items_code   '
+ ' WHERE  '
+ ' 	o.confirm = ''Y'' and los.lab_order_type = ''PROFILE'''
+ '   and h.vn='''+FVN+''''
+ '   and h.form_name like ''%' + LabFormName + '%'''
+ '   and los.lab_name = '''+LabGroupCDS.FieldByName('lab_name').AsString+''''
+ ' 	order by i.display_order asc ' );


end;


procedure THOSxPCheckupSummaryLabFrame.DoSaveData;
var ckup_sum_lab_result_id:integer;
begin

    if LabGroupCDS.RecordCount>0 then
    begin
       LabGroupCDS.First;

       while not LabGroupCDS.Eof do
       begin

            ckup_sum_lab_result_id :=0;

            try
              ckup_sum_lab_result_id:=   GetSQLData('select ckup_sum_lab_result_id '
               +' from ckup_sum_lab_result '
               +' where ckup_medical_visit_id='+IntToStr(FMedicalVisitID)
               +' and lab_order_type = ''GROUP'''
               +' and lab_code ='+LabGroupCDS.FieldByName('lab_code').AsString
               +' and lab_order_number='+LabGroupCDS.FieldByName('lab_order_number').AsString
               +' and vn = '''+FVN+'''');
            except on E: Exception do
              ckup_sum_lab_result_id :=0;
            end;

           if ckup_sum_lab_result_id=0 then
           begin
               SummaryCDS.Append;
               repeat
                SummaryCDS.FieldByName('ckup_sum_lab_result_id').AsInteger:= GetSerialNumber('ckup_sum_lab_result_id');
               until (GetSQLData('select count(*) as cc from ckup_sum_lab_result where ckup_sum_lab_result_id='
               +SummaryCDS.FieldByName('ckup_sum_lab_result_id').AsString)=0);
               SummaryCDS.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;
               SummaryCDS.FieldByName('vn').AsString := FVN;
               SummaryCDS.FieldByName('lab_order_type').AsString := 'GROUP';
               SummaryCDS.FieldByName('lab_name').AsString := LabGroupCDS.FieldByName('lab_name').AsString;
               SummaryCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger :=LabGroupCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger;
               SummaryCDS.FieldByName('lab_code').AsInteger := LabGroupCDS.FieldByName('lab_code').AsInteger;
               SummaryCDS.FieldByName('lab_order_number').AsInteger:=LabGroupCDS.FieldByName('lab_order_number').AsInteger;
               SummaryCDS.FieldByName('lab_result_note').AsString:=trim(LabGroupCDS.FieldByName('lab_result_note').AsString);
               SummaryCDS.Post;
           end else
           begin
               HOSxP_GetDataSet('update ckup_sum_lab_result '
               +' set  ckup_sum_lab_result_type_id='
               +LabGroupCDS.FieldByName('ckup_sum_lab_result_type_id').AsString
               +' where  ckup_sum_lab_result_id='+IntToStr(ckup_sum_lab_result_id));
           end;
           LabGroupCDS.Next;
       end;

    end;


    if LabItemsCDS.RecordCount>0 then
    begin
       LabItemsCDS.First;
       while not LabItemsCDS.Eof do
       begin
            ckup_sum_lab_result_id:=0;
            try
              ckup_sum_lab_result_id:= GetSQLData('select ckup_sum_lab_result_id '
              +' from ckup_sum_lab_result '
             +' where ckup_medical_visit_id='+IntToStr(FMedicalVisitID)
             +' and lab_order_type = ''ITEMS'''
             +' and lab_code ='+LabItemsCDS.FieldByName('lab_items_code').AsString
             +' and lab_order_number='+LabItemsCDS.FieldByName('lab_order_number').AsString
             +' and vn = '''+FVN+'''')
            except on E: Exception do
              ckup_sum_lab_result_id :=0;
            end;

           if ckup_sum_lab_result_id=0 then
           begin
               SummaryCDS.Append;
               repeat
                SummaryCDS.FieldByName('ckup_sum_lab_result_id').AsInteger:= GetSerialNumber('ckup_sum_lab_result_id');
               until (GetSQLData('select count(*) as cc from ckup_sum_lab_result where ckup_sum_lab_result_id='
               +SummaryCDS.FieldByName('ckup_sum_lab_result_id').AsString)=0);
               SummaryCDS.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;
               SummaryCDS.FieldByName('vn').AsString := FVN;
               SummaryCDS.FieldByName('lab_order_type').AsString := 'ITEMS';
               SummaryCDS.FieldByName('lab_name').AsString := LabItemsCDS.FieldByName('lab_items_name').AsString;
               SummaryCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger := LabItemsCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger;
               SummaryCDS.FieldByName('lab_code').AsInteger := LabItemsCDS.FieldByName('lab_items_code').AsInteger;
               SummaryCDS.FieldByName('lab_order_number').AsInteger:=LabItemsCDS.FieldByName('lab_order_number').AsInteger;
               SummaryCDS.FieldByName('lab_result_note').AsString:=trim(LabItemsCDS.FieldByName('lab_result_note').AsString);
               SummaryCDS.Post;
           end else
           begin

               HOSxP_GetDataSet('update ckup_sum_lab_result '
               +' set  ckup_sum_lab_result_type_id='
               +LabItemsCDS.FieldByName('ckup_sum_lab_result_type_id').AsString
               +' where  ckup_sum_lab_result_id='+IntToStr(ckup_sum_lab_result_id));
           end;
           LabItemsCDS.Next;
       end;

    end;

    if SummaryCDS.State in [dsinsert, dsedit] then
    begin
       SummaryCDS.Post;
    end;

    if SummaryCDS.ChangeCount > 0 then
    begin

       HOSxP_UpdateDelta_log(SummaryCDS,'select * from ckup_sum_lab_result '+
        ' where vn = '''+FVN+'''','','','');

       SummaryCDS.MergeChangeLog;
    end;
end;

procedure THOSxPCheckupSummaryLabFrame.DoRefreshData;
begin

  LabResultTypeCDS.Data:=HOSxP_GetDataSet('select * from ckup_sum_lab_result_type');
  SummaryCDS.Data:=HOSxP_GetDataSet('select * from ckup_sum_lab_result '
  +' where ckup_medical_visit_id='+IntToStr(FMedicalVisitID)
  +' and vn='''+FVN+'''');

  if SummaryCDS.RecordCount=0 then
  begin
     LabItemsCDS.Data:=HOSxP_GetDataSet(' SELECT  '
    + '   h.lab_order_number,  '
    + ' 	o.lab_items_code,  '
    + ' 	i.lab_items_name,  '
    + ' 	o.lab_order_result,  '
    + ' 	i.lab_items_unit,  '
    + ' 	i.lab_items_normal_value,'
    + '   case when o.abnormal_result =''Y'''
    + '   then 2 else  1 end  AS ckup_sum_lab_result_type_id ,'''+genchar(250)+''' as lab_result_note    '
    + ' FROM  '
    + ' 	lab_head h  '
    + ' 	INNER JOIN lab_order_service los ON los.lab_order_number =   '
    + ' h.lab_order_number  '
    + ' 	INNER JOIN lab_order o ON h.lab_order_number = o.lab_order_number and los.lab_code = o.lab_items_code '
    + ' 	INNER JOIN lab_items i ON o.lab_items_code = i.lab_items_code   '
    + ' WHERE  '
    + ' 	o.confirm = ''Y'''
    + '   and h.vn='''+FVN+''''
    + '   and los.lab_order_type = ''ITEM'''
    + '   and h.form_name like ''%' + LabFormName + '%'''
    + ' 	order by i.display_order asc' );

        LabGroupCDS.Data:=HOSxP_GetDataSet(' SELECT  '
    + '  h.lab_order_number,los.lab_name,los.lab_code,  '
    + '   0 AS ckup_sum_lab_result_type_id,'''+genchar(250)+''' as lab_result_note    '
    + ' FROM  '
    + ' 	lab_head h  '
    + ' 	INNER JOIN lab_order_service los ON los.lab_order_number =   '
    + ' h.lab_order_number  '
    + ' 	INNER JOIN lab_order o ON h.lab_order_number = o.lab_order_number  '
    + ' WHERE  '
    + ' 	o.confirm = ''Y'''
    + ' and los.lab_order_type = ''PROFILE'''
    + ' and h.vn='''+FVN+'''  and  h.form_name like ''%' + LabFormName + '%'' '
    + ' GROUP BY  h.lab_order_number,los.lab_name,los.lab_code  '
    + ' order by h.lab_order_number asc');


    if LabGroupCDS.RecordCount>0 then
    begin
       LabGroupCDS.First;
       while not LabGroupCDS.Eof do
       begin
         LabGroupCDS.Edit;
         if GetSQLData
            (' SELECT  '
            + ' 	count(*) AS cc   '
            + ' FROM  '
            + ' 	lab_order o  '
            + ' 	INNER JOIN lab_order_service los ON los.lab_order_number =   '
            + ' o.lab_order_number   '
            + ' WHERE  '
            + ' 	o.confirm = ''Y''   '
            + ' 	AND los.lab_order_type = ''PROFILE''   '
            + ' 	AND o.lab_order_number = '+LabGroupCDS.FieldByName('lab_order_number').AsString
            + ' 	AND o.abnormal_result = ''Y''  ' )= 0 then
            LabGroupCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger:=1   //ปกติ
            else
            LabGroupCDS.FieldByName('ckup_sum_lab_result_type_id').AsInteger:=2;  //ผิดปกติเล็กน้อย



            LabGroupCDS.FieldByName('lab_result_note').AsString := GetSQLStringData('select lab_result_note '+
          ' from ckup_sum_lab_result '+
          ' where vn='''+FVN+''' and lab_order_number='+LabGroupCDS.FieldByName('lab_order_number').AsString+
          ' and ckup_medical_visit_id='+IntToStr(FMedicalVisitID)+' and lab_order_type=''GROUP''');
         LabGroupCDS.Post;

         LabGroupCDS.Next;
         Application.ProcessMessages;
       end;
    end;



  end else
  begin

       LabItemsCDS.Data:=HOSxP_GetDataSet(' SELECT lr.lab_order_number, '
        + ' 	o.lab_items_code,  '
        + ' 	i.lab_items_name,  '
        + ' 	o.lab_order_result,  '
        + ' 	i.lab_items_unit,  '
        + ' 	i.lab_items_normal_value,  '
        + ' 	lr.lab_code,  '
        + ' 	lr.lab_name,  '
        + ' 	lr.ckup_sum_lab_result_type_id ,lr.lab_result_note   '
        + ' FROM  '
        + ' 	ckup_sum_lab_result lr  '
        + ' 	INNER JOIN lab_order o ON lr.lab_order_number = o.lab_order_number   '
        + ' 	AND lr.lab_code = o.lab_items_code  '
        + ' 	INNER JOIN lab_items i ON o.lab_items_code = i.lab_items_code  '
        + ' 	LEFT JOIN ckup_sum_lab_result_type lrt ON lrt.ckup_sum_lab_result_type_id   '
        + ' = lr.ckup_sum_lab_result_type_id   '
        + ' WHERE  '
        + '	lr.lab_order_type = ''ITEMS'''
        + ' AND lr.ckup_medical_visit_id='+IntToStr(FMedicalVisitID)
        + '	AND lr.vn = '''+FVN+'''');


          LabGroupCDS.Data:=HOSxP_GetDataSet(' SELECT  lr.lab_order_number,'
          + ' lr.lab_code,lr.lab_name,lrt.ckup_sum_lab_result_type_name,  '
          + ' lr.ckup_sum_lab_result_type_id,lr.lab_result_note    '
          + ' FROM  '
          + ' 	ckup_sum_lab_result lr  '
          + ' 	LEFT JOIN ckup_sum_lab_result_type lrt on lrt.ckup_sum_lab_result_type_id =   '
          + ' lr.ckup_sum_lab_result_type_id  '
          + ' WHERE lr.lab_order_type = ''GROUP'''
          + ' AND lr.ckup_medical_visit_id='+IntToStr(FMedicalVisitID)
          + '	AND lr.vn = '''+FVN+'''');



  end;





end;

procedure THOSxPCheckupSummaryLabFrame.SetMedicalVisitID(const Value: integer);
begin
  FMedicalVisitID := Value;
end;

procedure THOSxPCheckupSummaryLabFrame.SetVN(const Value: String);
begin
  FVN := Value;
  DoRefreshData;
end;

initialization
THOSxPCheckupSummaryLabFrame.classname;
end.
