unit HOSxPCheckupSpecializedFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsDefaultPainters, cxContainer, cxEdit, cxLabel,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxGroupBox, cxSplitter, ExtCtrls, cxMemo, cxDBEdit, DB,
  DBClient;

type
  THOSxPCheckupSpecializedFrame = class(TFrame)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    cxSplitter1: TcxSplitter;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox3: TcxGroupBox;
    Panel4: TPanel;
    cxLabel1: TcxLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    Panel5: TPanel;
    cxLabel3: TcxLabel;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    cxDBMemo2: TcxDBMemo;
    Panel6: TPanel;
    cxLabel5: TcxLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxLabel6: TcxLabel;
    cxDBMemo3: TcxDBMemo;
    SpecializeCDS: TClientDataSet;
    SpecializeDS: TDataSource;
    SpecializeResultCDS: TClientDataSet;
    SpecializeResultDS: TDataSource;
    SpecializeResult3CDS: TClientDataSet;
    SpecializeResult3DS: TDataSource;
    SpecializeResult2CDS: TClientDataSet;
    SpecializeResult2DS: TDataSource;
    procedure SpecializeCDSBeforePost(DataSet: TDataSet);
  private
    FVN: String;
    procedure SetVN(const Value: String);
    procedure RefreshData;
    { Private declarations }
  public
    { Public declarations }
    procedure DoSaveData;
    procedure DoDeleteData;
    property VN:String read FVN write SetVN;
  end;

implementation
uses HOSxPDMU;

{$R *.dfm}

{ THOSxPCheckupSpecializedFrame }

procedure THOSxPCheckupSpecializedFrame.DoDeleteData;
begin
   if SpecializeCDS.State in [ dsedit] then
    begin
       SpecializeCDS.Cancel;
       SpecializeCDS.Delete;
    end;

    if SpecializeCDS.ChangeCount > 0 then
    begin

       HOSxP_UpdateDelta_log(SpecializeCDS,'select * from ckup_specialize '+
        ' where vn = '''+FVN+'''','','','');

       SpecializeCDS.MergeChangeLog;
    end;
end;

procedure THOSxPCheckupSpecializedFrame.DoSaveData;
begin
    if SpecializeCDS.State in [dsinsert, dsedit] then
    begin
       SpecializeCDS.Post;
    end;

    if SpecializeCDS.ChangeCount > 0 then
    begin

       HOSxP_UpdateDelta_log(SpecializeCDS,'select * from ckup_specialize '+
        ' where vn = '''+FVN+'''','','','');

       SpecializeCDS.MergeChangeLog;
    end;
end;

procedure THOSxPCheckupSpecializedFrame.RefreshData;
begin
SpecializeResultCDS.Data:=
HOSxP_GetDataSet('select * from ckup_specialize_result where ckup_specialize_result_type_id=1');
SpecializeResult2CDS.Data:=
HOSxP_GetDataSet('select * from ckup_specialize_result where ckup_specialize_result_type_id=2');
SpecializeResult3CDS.Data:=
HOSxP_GetDataSet('select * from ckup_specialize_result where ckup_specialize_result_type_id=3');

SpecializeCDS.Data:=HOSxP_GetDataSet('select * from ckup_specialize where vn='+QuotedStr(FVN));
if SpecializeCDS.RecordCount=0 then
  SpecializeCDS.Append
else SpecializeCDS.Edit;


end;

procedure THOSxPCheckupSpecializedFrame.SetVN(const Value: String);
begin
  FVN := Value;
  RefreshData;
end;

procedure THOSxPCheckupSpecializedFrame.SpecializeCDSBeforePost(
  DataSet: TDataSet);
begin
    if DataSet.State in [dsInsert] then
    begin
       repeat
        DataSet.FieldByName('ckup_specialize_id').AsInteger:= GetSerialNumber('ckup_specialize_id');
       until (GetSQLData('select count(*) as cc from ckup_specialize where ckup_specialize_id='
       +DataSet.FieldByName('ckup_specialize_id').AsString)=0);
    end;

    DataSet.FieldByName('vn').AsString:=FVN;
end;

initialization
THOSxPCheckupSpecializedFrame.classname;
end.
