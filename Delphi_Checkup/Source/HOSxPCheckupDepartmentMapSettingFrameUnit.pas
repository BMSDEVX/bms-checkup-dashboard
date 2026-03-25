unit HOSxPCheckupDepartmentMapSettingFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
   dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGroupBox,
  cxDBLookupComboBox, cxVGrid, cxInplaceContainer, DBClient, cxCheckBox, siComp,
  siLangRT, cxSpinEdit, cxMemo, cxDropDownEdit, cxDBExtLookupComboBox,
  cxButtonEdit, cxCheckComboBox, cxRadioGroup, cxLabel, cxTextEdit,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupDepartmentMapSettingFrame = class(TFrame)
    Panel1: TPanel;
    cxButton2: TcxButton;
    cxGroupBox1: TcxGroupBox;
    SysVarCDS: TClientDataSet;
    SysDS: TDataSource;
    ServiceCDS: TClientDataSet;
    ServiceDS: TDataSource;
    cxVerticalGrid1: TcxVerticalGrid;
    EyeVertical: TcxEditorRow;
    ThootVertical: TcxEditorRow;
    EarVertical: TcxEditorRow;
    ScreenVertical: TcxEditorRow;
    LungVertical: TcxEditorRow;
    LeadVertical: TcxEditorRow;
    OpenServiceVertical: TcxEditorRow;
    siLangRT1: TsiLangRT;
    PositionSTDIDVertical: TcxEditorRow;
    FormListDoctorSTDVertica: TcxEditorRow;
    CheckOrderLabVertical: TcxEditorRow;
    CheckOrderXRayVertical: TcxEditorRow;
    CutProiceVertical: TcxEditorRow;
    cxVerticalGrid1CategoryRow1: TcxCategoryRow;
    cxVerticalGrid1CategoryRow2: TcxCategoryRow;
    SplitFormLabVertical: TcxEditorRow;
    UseOldVisitVertical: TcxEditorRow;
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxButton1: TcxButton;
    MobileLinkActiveVertical: TcxEditorRow;
    cxVerticalGrid1CategoryRow3: TcxCategoryRow;
    ReplaceReporterVertical: TcxEditorRow;
    ReplaceApproversVerticalGrid: TcxEditorRow;
    UseSpecializeOther: TcxEditorRow;
    ReporterOptionVertical: TcxEditorRow;
    cxGroupBox2: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxButton3: TcxButton;
    cxTextEdit1: TcxTextEdit;
    UseDoctorHPICheckbox: TcxCheckBox;
    NewVisitWithPreDate: TcxEditorRow;
    cxVerticalGrid1CategoryRow4: TcxCategoryRow;
    cxVerticalGrid1EditorRow1: TcxEditorRow;
    procedure cxButton2Click(Sender: TObject);
    procedure FormListDoctorSTDVerticaEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    { Private declarations }
    procedure SaveFormDoctorSTD(Sender:TObject);
  public
    { Public declarations }
    procedure RefreshData;
  end;

var
  HOSxPCheckupDepartmentMapSettingFrame: THOSxPCheckupDepartmentMapSettingFrame;

implementation

{$R *.dfm}
 uses HOSxPDMU, BMSCheckupDMU, ApplicationLanguageModuleUnit,
  HOSxPCheckupManagerMainFormUnit,BMSApplicationUtil;

var  xstrl : TStringList;
procedure THOSxPCheckupDepartmentMapSettingFrame.cxButton1Click(
  Sender: TObject);
begin
 THOSxPCheckupManagerMainForm.DoShowForm('HOSxPCheckupManagerMainSettingFrameUnit.THOSxPCheckupManagerMainSettingFrame');
end;

procedure THOSxPCheckupDepartmentMapSettingFrame.cxButton2Click(
  Sender: TObject);
begin

 SetHOSVariable('checkup_service_eye', vartostr(EyeVertical.Properties.Value));
 SetHOSVariable('checkup_service_tooth',
    vartostr(ThootVertical.Properties.Value));
 SetHOSVariable('checkup_service_ear', vartostr(EarVertical.Properties.Value));

 SetHOSVariable('checkup_service_screen' ,
    vartostr(ScreenVertical.Properties.Value));
 SetHOSVariable('checkup_service_lung' ,
    vartostr(LungVertical.Properties.Value));
 SetHOSVariable('checkup_service_lead' ,
    vartostr(LeadVertical.Properties.Value)) ;
 SetHOSVariable('checkup_all_depcode',  vartostr(OpenServiceVertical.Properties.Value)) ;
 FServiceAllDepcode := GetHOSVariable('checkup_all_depcode') = 'Y';

  SetHOSVariable('checkup_doctor_position_std_id',vartostr(PositionSTDIDVertical.Properties.Value));
  SetHOSVariable('checkup_form_doctor_position_std',xstrl.Text);
  SetHOSVariable('checkup_check_lab_order',VarToStr(CheckOrderLabVertical.Properties.Value));
  SetHOSVariable('checkup_check_xray_order',VarToStr(CheckOrderXRayVertical.Properties.Value));
  SetHOSVariable('checkup_cut_price_package',
   VarToStr(CutProiceVertical.Properties.Value));

  SetHOSVariable('checkup_use_old_visit',
   VarToStr(UseOldVisitVertical.Properties.Value));
  SetHOSVariable('checkup_use_mobile_link',
   VarToStr(MobileLinkActiveVertical.Properties.Value));

  SetHOSVariable('checkup_mobile_link_reporters',
   VarToStr(ReporterOptionVertical.Properties.Value));
  SetHOSVariable('checkup_replace_reporters',
   VarToStr(ReplaceReporterVertical.Properties.Value));
  SetHOSVariable('checkup_replace_approvers',
   VarToStr(ReplaceApproversVerticalGrid.Properties.Value));


   SetHOSVariable('checkup_specialize',
   VarToStr(UseSpecializeOther.Properties.Value));

   if UseDoctorHPICheckbox.Checked then
   SetHOSVariable('checkup_doctor_hpi','Y')
   else
   SetHOSVariable('checkup_doctor_hpi','N');


     SetHOSVariable('checkup_newvisit_predate',
   VarToStr(NewVisitWithPreDate.Properties.Value));



   SetHOSVariable('checkup_digital_cert_form',
   VarToStr(cxVerticalGrid1EditorRow1.Properties.Value));

 if Assigned(BMSCheckupDM) then
    BMSCheckupDM.LoadOption;

 ShowMessage(' Save Done ');

end;

procedure THOSxPCheckupDepartmentMapSettingFrame.cxButton3Click(
  Sender: TObject);
  var xfn :string;
begin
   xfn := cxTextEdit1.Text;
   try
       SafeLoadPackage('HOSxPNurseEarScreenPackage.bpl');
       ExecuteRTTIFunction('HOSxPNurseEarScreenEntryFormUnit.THOSxPNurseEarScreenEntryForm','DoShowForm',[xfn]);
   except on E: Exception do  ShowMessage(e.Message);
   end;

end;

procedure THOSxPCheckupDepartmentMapSettingFrame.FormListDoctorSTDVerticaEditPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
  var xforma : TForm;
  xMemo : TcxMemo;
  xbt : TcxButton;
begin

    xforma := TForm.Create(self);
  try  xforma.Caption := 'Setting Form for Doctor position STD';
    xforma.Position := poMainFormCenter;

     xbt := TcxButton.Create(xforma);
     xbt.Caption := 'Ok';
     xbt.Parent := xforma;
     xbt.Align := alBottom;
     xbt.OnClick := SaveFormDoctorSTD;
     xMemo := TcxMemo.Create(xforma);
     xMemo.Align := alClient;
     xMemo.Parent := xforma;
     xMemo.Text := xstrl.Text;
    xforma.ShowModal;
    if xforma.ModalResult = mrOk then
    begin
     xstrl.Text := xMemo.Text;
    end;
  finally
    xforma.Free;
  end;
end;

procedure THOSxPCheckupDepartmentMapSettingFrame.RefreshData;
var xitems : TcxCheckComboBoxItems;
begin
    siLangRT1.LangDispatcher :=
      ApplicationLanguageModule.ApplicationLangDispatcher;
    ServiceCDS.Data := hosxp_getdataset('select * from ckup_service');

    EyeVertical.Properties.Value := GetHosVariable('checkup_service_eye');
    ThootVertical.Properties.Value := GetHosVariable('checkup_service_tooth');
    EarVertical.Properties.Value := GetHOSVariable('checkup_service_ear');
    ScreenVertical.Properties.Value := GetHosVariable('checkup_service_screen');
    LeadVertical.Properties.Value := GetHosVariable('checkup_service_lead');
    LungVertical.Properties.Value := GetHosVariable('checkup_service_lung');

    OpenServiceVertical.Properties.Value := GetHosVariable('checkup_all_depcode');

    PositionSTDIDVertical.Properties.Value :=GetHosVariable('checkup_doctor_position_std_id');

    CheckOrderLabVertical.Properties.Value := GetHosVariable('checkup_check_lab_order');
    CheckOrderXRayVertical.Properties.Value := GetHosVariable('checkup_check_xray_order');
    CutProiceVertical.Properties.Value := GetHosVariable('checkup_cut_price_package');
    UseOldVisitVertical.Properties.Value := GetHOSVariable('checkup_use_old_visit');
    MobileLinkActiveVertical.Properties.Value := GetHOSVariable('checkup_use_mobile_link');
    ReporterOptionVertical.Properties.Value := GetHOSVariable('checkup_mobile_link_reporters');
    ReplaceReporterVertical.Properties.Value := GetHOSVariable('checkup_replace_reporters');
    ReplaceApproversVerticalGrid.Properties.Value := GetHOSVariable('checkup_replace_approvers');

   UseSpecializeOther.Properties.Value := GetHOSVariable('checkup_specialize');

    NewVisitWithPreDate.Properties.Value := GetHOSVariable('checkup_newvisit_predate');

    cxVerticalGrid1EditorRow1.Properties.Value := GetHOSVariable('checkup_digital_cert_form');


   if GetHOSVariable('checkup_doctor_hpi')='Y' then
   UseDoctorHPICheckbox.Checked := true
   else
   UseDoctorHPICheckbox.Checked := false;


     xstrl := TStringList.Create;
     xstrl.Text := GetHosVariable('checkup_form_doctor_position_std');
end;

procedure THOSxPCheckupDepartmentMapSettingFrame.SaveFormDoctorSTD(
  Sender: TObject);
begin
  TForm(TButton(sender).Parent).Close;
  TForm(TButton(sender).Parent).ModalResult := mrOk;
end;
initialization
THOSxPCheckupDepartmentMapSettingFrame.classname;
end.
