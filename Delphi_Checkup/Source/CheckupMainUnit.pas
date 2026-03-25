// v. 20140506 edit screen bps/bpd
// v. 20140514 insert setting function inputalldepcode;
// v. 20140521 edit screen, eye, ear screen
// v. 20140612 insert checkup result and result recommend
// v. 20140905 edit form company, ear chart, screen
// v. 20141021 edit from choice program
// v. 20141110 edit form open visit company

// v. 20151001 edit form screen. insert option order lab and xray
// v. 20150212 edit order lab insert table pre_lab_order
// v. 20150225 insert cancel package edit xray
// v. 20150327 insert function split detail package in opitemrece
// v. 20150528 edit lab order lost
// v. 20150804 edit flow nurse and doctor workbench and package fx support
// v. 20150817 insert fx dynamic get version bpl and Cancel package at nurse form

unit CheckupMainUnit;

interface

uses
  Windows, Messages, SysUtils,DBClient, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,
  siLangRT, HOSxPCheckupManagerMainFormUnit, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsDefaultPainters, siComp, dxCustomTileControl, cxClasses,
  dxTileControl, Menus, StdCtrls, cxButtons, dxSkinsCore;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
   TCheckupMainForm = class(TForm)
    dxTileControl1: TdxTileControl;
    dxTileControl1Group1: TdxTileControlGroup;
    dxTileControl1Group2: TdxTileControlGroup;
    dxTileControl1Group3: TdxTileControlGroup;
    dxTileControl1Item1: TdxTileControlItem;
    dxTileControl1Item2: TdxTileControlItem;
    dxTileControl1Item3: TdxTileControlItem;
    dxTileControl1Item5: TdxTileControlItem;
    dxTileControl1Item4: TdxTileControlItem;
    dxTileControl1Item6: TdxTileControlItem;
    dxTileControl1Item7: TdxTileControlItem;
    dxTileControl1Item8: TdxTileControlItem;
    dxTileControl1Item9: TdxTileControlItem;
    dxTileControl1Item10: TdxTileControlItem;
    dxTileControl1Item11: TdxTileControlItem;
    dxTileControl1Item12: TdxTileControlItem;
    dxTileControl1Group4: TdxTileControlGroup;
    dxTileControl1Item13: TdxTileControlItem;
    dxTileControl1Group5: TdxTileControlGroup;
    dxTileControl1Item14: TdxTileControlItem;
    siLangRT1: TsiLangRT;
    dxTileControl1Group6: TdxTileControlGroup;
    dxTileControl1Item15: TdxTileControlItem;
    dxTileControl1Item16: TdxTileControlItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure appCloseClick(Sender: TObject);
    procedure dxTileControl1Item1Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item3Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item11Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item5Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item4Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item12Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item6Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item8Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item13Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item14Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item9Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item15Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item16Click(Sender: TdxTileControlItem);
  private
    { Private declarations }
    
  public
    { Public declarations }
    class procedure DoShowForm;
    class procedure DoShowFormModal;
  end;

var
  CheckupMainForm: TCheckupMainForm;
  MenuButtonClickEvent : TNotifyEvent;
implementation

uses  HOSxPDMU,BMSApplicationUtil,BMSCheckupDMU,  ApplicationLanguageModuleUnit,
  HOSxPCheckupRegisterFormUnit,BMSApplicationConstUnit,
  HOSxPCheckupRegistryVisitCompanyFormUnit,
  HOSxPCheckupVisitListFrameUnit, HOSxPCheckupDigitalCertListFormUnit;



{$R *.dfm}

var Mainform:TForm;

procedure TCheckupMainForm.appCloseClick(Sender: TObject);
begin
  close;
end;

class procedure TCheckupMainForm.DoShowForm;
begin
  findshowform( TCheckupMainForm,'');

end;

class procedure TCheckupMainForm.DoShowFormModal;
var
  FCheckupMainForm
    : TCheckupMainForm;
  xmainform: TForm;
  p: pointer;
begin
  if FNoBPLLink then
  begin
    xmainform := TForm.Create(nil);
    xmainform.FormStyle := fsMDIForm;
    p := @application.MainForm;
    pointer(p^) := xmainform;

    xmainform.Position:=tposition.poDesigned;

    xmainform.top := 100;
    xmainform.left := 100;
    xmainform.Width:=1;
    xmainform.Height:=1;

    xmainform.Show;
  end;

  // ExecuteRTTIFunction('MainFormUnit.TMainForm','InitializeMainForm',[]);

  FCheckupMainForm :=
    TCheckupMainForm.Create(application);
  try
    FCheckupMainForm.FormStyle := fsNormal;
    FCheckupMainForm.Visible := false;
    FCheckupMainForm.Position:=tposition.poScreenCenter;
    FCheckupMainForm.ShowModal;
  finally
    FCheckupMainForm.Free;
  end;

  if FNoBPLLink then
  begin
  p := @application.MainForm;
  pointer(p^) := nil;
  xmainform.FormStyle := fsNormal;
  xmainform.Free;
  end;



end;

procedure TCheckupMainForm.dxTileControl1Item11Click(
  Sender: TdxTileControlItem);
begin
   if not (CanOfficerTaskAccess('CHECKUP_REPORT','ADD')
     or CanOfficerTaskAccess('CHECKUP_REPORT','EDIT')) then
  begin
     ShowAccessDenied;
     abort;
  end;

  THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupDepartmentMapSettingFrameUnit.THOSxPCheckupDepartmentMapSettingFrame');

end;

procedure TCheckupMainForm.dxTileControl1Item12Click(
  Sender: TdxTileControlItem);
begin
 THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupServiceListFrameUnit.THOSxPCheckupServiceListFrame');
end;

procedure TCheckupMainForm.dxTileControl1Item13Click(
  Sender: TdxTileControlItem);
begin
   safeLoadPackage('HOSxPWaterCheckPackage.bpl');
   THOSxPCheckupManagerMainForm.DoShowForm('HOSxPWaterCheckRegisterListFrameUnit.THOSxPWaterCheckRegisterListFrame');
//    ExecuteRTTIFunction('HOSxPWaterCheckRegisterListFrameUnit.THOSxPWaterCheckRegisterListFrame'
//   ,'DoShowFrame',[Sender]);
end;

procedure TCheckupMainForm.dxTileControl1Item14Click(
  Sender: TdxTileControlItem);
begin
   safeLoadPackage('HOSxPFoodCheckPackage.bpl');
   THOSxPCheckupManagerMainForm.DoShowForm('HOSxPFoodMainMenuFrameUnit.THOSxPFoodMainMenuFrame');
//   ExecuteRTTIFunction('HOSxPFoodMainMenuFrameUnit.THOSxPFoodMainMenuFrame'
//   ,'DoShowFrame',[Sender]);
end;

procedure TCheckupMainForm.dxTileControl1Item15Click(
  Sender: TdxTileControlItem);
var fHOSxPCheckupXrayRegisterReportListForm :TForm;
begin
   SafeLoadPackage('HOSxPCheckupXrayRegisterModulePackage.bpl');
   ExecuteRTTIFunction('HOSxPCheckupXrayRegisterReportListFormUnit.THOSxPCheckupXrayRegisterReportListForm','DoShowForm',[]);
 //THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupXrayRegisterReportListFormUnit.THOSxPCheckupXrayRegisterReportListForm');
end;

procedure TCheckupMainForm.dxTileControl1Item16Click(
  Sender: TdxTileControlItem);
  var FHOSxPCheckupDigitalCertListForm : TForm;
begin
   FHOSxPCheckupDigitalCertListForm := FindshowForm(THOSxPCheckupDigitalCertListForm,'');
   try
     THOSxPCheckupDigitalCertListForm(FHOSxPCheckupDigitalCertListForm).DoRefreshData;
   finally
   end;
end;

procedure TCheckupMainForm.dxTileControl1Item1Click(Sender: TdxTileControlItem);
var fHOSxPCheckupRegisterForm : TForm;
begin

   fHOSxPCheckupRegisterForm := FindshowForm(THOSxPCheckupRegisterForm,'');
   try
     THOSxPCheckupRegisterForm(fHOSxPCheckupRegisterForm).RefreshData;
   finally
   end;


end;

procedure TCheckupMainForm.dxTileControl1Item3Click(Sender: TdxTileControlItem);
var fHOSxPCheckupRegistryVisitCompanyForm : TForm;
begin
  fHOSxPCheckupRegistryVisitCompanyForm := findshowform(THOSxPCheckupRegistryVisitCompanyForm,'');
   try
     THOSxPCheckupRegistryVisitCompanyForm(fHOSxPCheckupRegistryVisitCompanyForm).RefreshData;
   finally

   end;
end;

procedure TCheckupMainForm.dxTileControl1Item4Click(
  Sender: TdxTileControlItem);
begin
  THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupProjectListFrameUnit.THOSxPCheckupProjectListFrame');
end;

procedure TCheckupMainForm.dxTileControl1Item5Click(
  Sender: TdxTileControlItem);
begin
  THOSxPCheckupManagerMainForm.DoShowForm('CheckUpProgramListFrameUnit.TCheckUpProgramListFrame');
end;

procedure TCheckupMainForm.dxTileControl1Item6Click(
  Sender: TdxTileControlItem);
begin
 THOSxPCheckupManagerMainForm.DoShowForm('CheckupCompanyListFrameUnit.TCheckupCompanyListFrame');
end;

procedure TCheckupMainForm.dxTileControl1Item8Click(
  Sender: TdxTileControlItem);
begin
  THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupRoomServiceListFrameUnit.THOSxPCheckupRoomServiceListFrame');
end;

procedure TCheckupMainForm.dxTileControl1Item9Click(
  Sender: TdxTileControlItem);
begin
//    if not assigned(Sender.DetailOptions.DetailControl) then
//   begin
//     Sender.DetailOptions.DetailControl := THOSxPCheckupVisitListFrame.Create(nil);
//   end;
//     THOSxPCheckupVisitListFrame(Sender.DetailOptions.DetailControl).RefreshData;
   THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupVisitListFrameUnit.THOSxPCheckupVisitListFrame');
end;

procedure TCheckupMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TCheckupMainForm.FormCreate(Sender: TObject);
begin
  if not Assigned(BMSCheckupDM) then
     BMSCheckupDM := TBMSCheckupDM.Create(nil);

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;


  if (not CanOfficerTaskAccess('CHECKUP_MANAGE_PACKAGE','ADD'))  then
  begin
    dxTileControl1Group2.Visible:=false;
  end;


  if (not CanOfficerTaskAccess('CHECKUP_SETTING','ADD'))  then
  begin
      dxTileControl1Group6.Visible:=false;
  end;


  if (not CanOfficerTaskAccess('CHECKUP_SETTING_WATER','ADD'))  then
  begin
      dxTileControl1Group4.Visible:=false;
  end;



  if (not CanOfficerTaskAccess('CHECKUP_SETTING_FOOD_COURT','ADD'))  then
  begin
      dxTileControl1Group5.Visible:=false;
  end;

//    self.Caption := self.Caption+GetBPLVersion('HOSxPCheckupPackage');

end;

procedure TCheckupMainForm.FormDestroy(Sender: TObject);
begin
//   close;
end;
   initialization
TCheckupMainForm.classname;
end.
