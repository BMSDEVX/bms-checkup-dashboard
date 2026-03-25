unit HOSxPCheckupVitalSignEntryFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxContainer, cxEdit,
  Menus, dxLayoutcxEditAdapters, dxLayoutControlAdapters, dxLayoutContainer,
  cxCheckBox, cxDBEdit, StdCtrls, cxButtons, cxMemo, cxLabel, cxTextEdit,
  cxCurrencyEdit, dxLayoutControl, dbClient, DB, cxClasses;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupVitalSignEntryFrame = class(TFrame)
    dxLayoutControl1: TdxLayoutControl;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    cxDBTextEdit24: TcxDBTextEdit;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    cxButton2: TcxButton;
    cxDBCheckBox17: TcxDBCheckBox;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutControl1Item2: TdxLayoutItem;
    dxLayoutItem1: TdxLayoutItem;
    dxLayoutControl1Item3: TdxLayoutItem;
    dxLayoutControl1Item4: TdxLayoutItem;
    dxLayoutControl1Item5: TdxLayoutItem;
    dxLayoutControl1Item6: TdxLayoutItem;
    dxLayoutGroup2: TdxLayoutGroup;
    dxLayoutControl1Group2: TdxLayoutGroup;
    dxLayoutControl1Item7: TdxLayoutItem;
    dxLayoutControl1Item8: TdxLayoutItem;
    dxLayoutControl1Item9: TdxLayoutItem;
    dxLayoutControl1Item10: TdxLayoutItem;
    dxLayoutControl1Item11: TdxLayoutItem;
    dxLayoutGroup3: TdxLayoutGroup;
    dxLayoutControl1Item22: TdxLayoutItem;
    dxLayoutControl1Item20: TdxLayoutItem;
    dxLayoutControl1Item23: TdxLayoutItem;
    dxLayoutControl1Item25: TdxLayoutItem;
    dxLayoutControl1Item26: TdxLayoutItem;
    ScreenDS: TDataSource;
    dxLayoutItem2: TdxLayoutItem;
    procedure cxButton2Click(Sender: TObject);
    procedure cxDBCurrencyEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit7KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit4KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit5KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit6KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBMemo1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit24KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit7PropertiesChange(Sender: TObject);
  private
    FScreenCDS: TclientDataset;
    procedure SetScreenCDS(const Value: TclientDataset);
    { Private declarations }
  public
    { Public declarations }
    property ScreenCDS : TclientDataset read FScreenCDS write SetScreenCDS;
  end;

implementation
uses HOSxPCheckupScreenBPFormUnit, HOSxPDMU , BMSCheckupDMU, Math, BMSApplicationutil;
{$R *.dfm}

{ THOSxPCheckupVitalSignEntryFrame }

procedure THOSxPCheckupVitalSignEntryFrame.cxButton2Click(Sender: TObject);
var tc : TClientDataSet;
begin
//    HOSxPCheckupScreenBPForm := THOSxPCheckupScreenBPForm.Create(application);
//  try
//
//    HOSxPCheckupScreenBPForm.vn := ScreenCDS.FieldByName('vn').AsString;
//    HOSxPCheckupScreenBPForm.ShowModal;
//    if HOSxPCheckupScreenBPForm.ModalResult = mrok then
//    begin
//      ScreenCDS.FieldByName('ckup_scr_bps').AsFloat :=
//        HOSxPCheckupScreenBPForm.bps;
//      ScreenCDS.FieldByName('ckup_scr_bpd').AsFloat :=
//        HOSxPCheckupScreenBPForm.bpd;
//    end;
//  finally
//    HOSxPCheckupScreenBPForm.Free;
//  end;

   tc := TClientDataSet.Create(nil);
   SafeLoadPackage('HOSxPDoctorWorkbenchPackage.bpl');
   ExecuteRTTIFunction('NurseWorkBenchBPEntryFormUnit.TNurseWorkBenchBPEntryForm',
     'DoShowForm',[ScreenCDS.FieldByName('vn').AsString]);

   tc.Data := HOSxP_GetDataSet('select * from opdscreen_bp '+
   ' where vn = "'+ScreenCDS.FieldByName('vn').AsString+'" order by screen_date,screen_time') ;

   ScreenCDS.FieldByName('ckup_scr_bps').AsFloat :=
        tc.FieldByName('bps').AsFloat;
   ScreenCDS.FieldByName('ckup_scr_bpd').AsFloat :=
        tc.FieldByName('bpd').AsFloat;
   ScreenCDS.FieldByName('ckup_scr_pulse').AsFloat :=
        tc.FieldByName('pulse').AsFloat;
   ScreenCDS.FieldByName('ckup_scr_temperature').AsFloat :=
        tc.FieldByName('temperature').AsFloat;

   tc.Free;

end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit1KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit2KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit3KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit4KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit5KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit6KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit7KeyPress(
  Sender: TObject; var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBCurrencyEdit7PropertiesChange(
  Sender: TObject);
  var  bmi : real;
begin
   if (cxDBCurrencyEdit1.value < 1) or (cxDBCurrencyEdit7.value < 1) then
     Exit;
  try
    bmi := cxDBCurrencyEdit1.Value/power((cxDBCurrencyEdit7.Value/100),2) ;

   if bmi > 0 then
     ScreenCDS.FieldByName('ckup_scr_bmi').AsFloat := bmi;
  except
  end;
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBMemo1KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.cxDBTextEdit24KeyPress(
  Sender: TObject; var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure THOSxPCheckupVitalSignEntryFrame.SetScreenCDS(
  const Value: TclientDataset);
begin
  FScreenCDS := Value;
  if not FScreenCDS.Active then
     Exit;
    ScreenDS.DataSet := FScreenCDS;
end;
initialization
THOSxPCheckupVitalSignEntryFrame.classname;

end.
