unit HOSxPCheckupMedicalMainFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, dxSkinscxPCPainter, cxPC, DB, DBClient,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxDBLookupComboBox, cxLabel, cxImageComboBox, dxCustomTileControl, siComp,
  siLangRT, dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupMedicalMainFrame = class(TFrame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxPageControl1: TcxPageControl;
    ScreenTabSheet: TcxTabSheet;
    MedvisitCDS: TClientDataSet;
    cxGroupBox1: TcxGroupBox;
    ProgServiceCDS: TClientDataSet;
    ProgServiceDS: TDataSource;
    cxLabel1: TcxLabel;
    StampCDS: TClientDataSet;
    StampDS: TDataSource;
    cxGrid3: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    cxGrid2DBTableView1Column3: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    cxButton1: TcxButton;
    ServiceCDS: TClientDataSet;
    ServiceDS: TDataSource;
    DateLabel: TcxLabel;
    siLangRT1: TsiLangRT;
    Panel1: TPanel;
    cxButton2: TcxButton;
    cxBTCancel: TcxButton;
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid2DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxButton2Click(Sender: TObject);
    procedure cxBTCancelClick(Sender: TObject);


  private
    FHN: string;
    FVN: string;
    fHOSxPCheckupChoiceProgramDetailFrame :TFrame;
    FProgramID, FMedVisitID,ftypeid: integer;
    FShowpanel: boolean;
    procedure SetVN(const Value: string);
    procedure SelectPackageShowFrame;
    procedure SetProgramID(const Value: integer);
    procedure SetShowpanel(const Value: boolean);
    { Private declarations }

  public
    { Public declarations }
    property VN: string read FVN write SetVN;
       constructor Create(AOwner: TComponent) ; override;
    property ProgramID : integer read FProgramID write SetProgramID;
    property Showpanel:boolean read FShowpanel write SetShowpanel;
    class procedure ShowStampPackage(xVN,xHN:string;xProgID:integer; TileItems : TdxTileControlItem;typeid:integer);
  end;


implementation

{$R *.dfm}

uses HOSxPDMU, BMSCheckupDMU, Thaidate,siauto,  ApplicationLanguageModuleUnit,
  HOSxPCheckupMedicalEntryFormUnit,HOSxPCheckupChoiceProgramGridFrameUnit,bmsapplicationutil, HOSxPCheckupChoiceProgramDetailFormUnit;

{ THOSxPCheckupMedicalForm }
 var firstVN : string;
 var fHOSxPCheckupChoiceProgramDetailForm : THOSxPCheckupChoiceProgramDetailForm;

constructor THOSxPCheckupMedicalMainFrame.Create(AOwner: TComponent);
begin
  inherited;
  FShowpanel:=true;
end;

procedure THOSxPCheckupMedicalMainFrame.cxBTCancelClick(Sender: TObject);
var ckupovstID : integer;
begin
   if not CanOfficerTaskAccess('CHECKUP_REPORT','DELETE') then
   begin
      ShowAccessDenied;
      abort;
   end;

   ckupovstID := getsqldata('select ckup_ovst_id from ckup_ovst '+
   ' where vn = '''+FVN+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' ');

   if MessageDlg('ท่านต้องการยกเลิก Package ?',mtError,mbOKCancel,0) = mrOk then
   begin


       CancelPackage(ckupovstID ,FVN,false,false);


       if ftypeid=1 then
               Screen.ActiveForm.Close
       else
       begin
         SelectPackageShowFrame;
       end;

//       SelectPackageShowFrame;
   end;
end;

procedure THOSxPCheckupMedicalMainFrame.cxButton1Click(Sender: TObject);
var    fHOSxPCheckupMedicalEntryForm : THOSxPCheckupMedicalEntryForm;
begin
//    if not cxGroupBox1.Visible then
//       Exit;

    if StampCDS.RecordCount = 0 then
       Exit;

      fHOSxPCheckupMedicalEntryForm := THOSxPCheckupMedicalEntryForm.Create(
        application);
      try
        fHOSxPCheckupMedicalEntryForm.HN := FHN;
        fHOSxPCheckupMedicalEntryForm.ServiceID :=
            StampCDS.FieldByName('ckup_service_id').AsInteger;
        fHOSxPCheckupMedicalEntryForm.ProgramID := FProgramID;
        fHOSxPCheckupMedicalEntryForm.VN := FVN;
        fHOSxPCheckupMedicalEntryForm.ShowModal;
      finally
        fHOSxPCheckupMedicalEntryForm.Free;
      end;

  if getsqldata('select count(ckup_prog_id) from ckup_ovst ' +
        ' where vn = ''' + firstVN + ''' ') = 0 then
     SetVN(FVN);

end;

procedure THOSxPCheckupMedicalMainFrame.cxButton2Click(Sender: TObject);
begin

    fHOSxPCheckupChoiceProgramDetailForm :=
      THOSxPCheckupChoiceProgramDetailForm.Create(application);
   try
    fHOSxPCheckupChoiceProgramDetailForm.VN := FVN;
    fHOSxPCheckupChoiceProgramDetailForm.ShowModal;
   finally
    fHOSxPCheckupChoiceProgramDetailForm.Free;
   end;

    self.ProgramID := StrToInt(VarToStrDef(getsqldata('select case when ckup_prog_id then 0 else ckup_prog_id end from ckup_ovst ' +
        ' where vn = ''' + FVN + ''' '),'0'));
    self.VN := FVN;

end;

procedure THOSxPCheckupMedicalMainFrame.cxGrid2DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  cxButton1Click(sender);
end;

procedure THOSxPCheckupMedicalMainFrame.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;


procedure THOSxPCheckupMedicalMainFrame.SelectPackageShowFrame;
var
     fHOSxPCheckupChoiceProgramDetailForm:Tform;
begin

    cxGroupBox1.Visible := false;
    try
     fHOSxPCheckupChoiceProgramDetailForm:=TForm(ExecuteRTTIFunction('HOSxPCheckupChoiceProgramDetailFormUnit.THOSxPCheckupChoiceProgramDetailForm',
    'create',[application]).AsObject);

     fHOSxPCheckupChoiceProgramDetailForm.Parent := Self;
     fHOSxPCheckupChoiceProgramDetailForm.Align := alClient;
     fHOSxPCheckupChoiceProgramDetailForm.BorderStyle := bsNone;
     TcxButton(fHOSxPCheckupChoiceProgramDetailForm.FindComponent('CloseButton')).Visible := false;
     SetRTTIObjectProperty(fHOSxPCheckupChoiceProgramDetailForm,'ShowGrid',true);
     SetRTTIObjectProperty(fHOSxPCheckupChoiceProgramDetailForm,'Showpanel',FShowpanel);
     SetRTTIObjectProperty(fHOSxPCheckupChoiceProgramDetailForm,'VN',FVN);

     fHOSxPCheckupChoiceProgramDetailForm.Show;
    finally
//      fHOSxPCheckupChoiceProgramDetailForm.Free;
    end;




end;

procedure THOSxPCheckupMedicalMainFrame.SetProgramID(const Value: integer);
begin
  FProgramID := Value;
end;

procedure THOSxPCheckupMedicalMainFrame.SetShowpanel(const Value: boolean);
begin
  FShowpanel := Value;
end;

procedure THOSxPCheckupMedicalMainFrame.SetVN(const Value: string);
var
  tabNew: TcxTabSheet;
  servDep,stqz : String;
  checkdate :integer;
begin
  if not Assigned(BMSCheckupDM) then
     BMSCheckupDM := TBMSCheckupDM.Create(application);

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

 Screen.Cursor := crHourGlass;
  FVN := Value;
  if FVN = '' then
     Exit;

  if FHN = '' then
      FHN := VarToStr(
      getsqldata('select hn from ovst where vn = '''+FVN+''''));

  cxButton2.Visible := FProgramID = 0;
  cxButton1.Visible := not cxButton2.Visible;
  Panel1.Visible := cxButton1.Visible;


  if FProgramID = 0 then
  begin
     FProgramID := strtointdef(VarToStrdef(getsqldata('select ckup_prog_id from ckup_ovst '+
     ' where vn = '''+FVN+''' '),'0'),0);

    Screen.Cursor := crDefault;
    SelectPackageShowFrame;

    Exit;

  end  else
  begin

     firstVN := VarToStr(getsqldata('select min(vn) from ckup_ovst where patient_hn = '''+FHN+''' '+
   ' and ckup_visit_status_type_id = 1 or ckup_visit_status_type_id = 2 '+
   ' and ckup_prog_id = '''+IntToStr(FProgramID)+''' '));

   if FProgramID= 0 then exit;

      cxLabel1.Caption := 'Package '+vartostr(getsqldata('select ckup_prog_name from ckup_prog '+
   ' where ckup_prog_id = '''+VarToStrDef(FProgramID,'0')+''' '));

  end;


  ServiceCDS.Data := hosxp_getdataset('select * from ckup_service  ');

  cxLabel1.Caption := VarToStr(getsqldata('select ckup_prog_name from ckup_prog '+
    ' where ckup_prog_id = '''+IntToStr(FProgramID)+''' '));


  try
 checkdate:= getsqldata('select vstdate from ckup_ovst '+
        ' where vn = '''+fVN+''' ');
  except checkdate:=0 end;
  if checkdate>0 then
  DateLabel.Caption := 'สั่งตรวจเมื่อ :  '+
        FormatThaiDate('dd mmmm eeee',getsqldata('select vstdate from ckup_ovst '+
        ' where vn = '''+fVN+''' ')) ;

 repeat
    if not FServiceAllDepcode then
    begin
      servDep := GetSQLSubQueryData('select ckup_service_id from ckup_room_service '+
       ' where trim(depcode) = '''+fcomputerdepcode+''' ');

      StampCDS.Data := hosxp_getdataset('select * from ckup_medical_stamp '+
     ' where ckup_medical_stamp_first_vn = '''+fvn+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' '+
     ' and ckup_service_id in ('+servDep+') ' );

    end else
    begin
      StampCDS.Data := hosxp_getdataset('select * from ckup_medical_stamp '+
     ' where ckup_medical_stamp_first_vn = '''+fvn+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' '+
     ' and ckup_service_id in ('+
       GetSQLSubQueryData('select distinct ckup_service_id from ckup_prog_service '+
           ' where ckup_prog_id ='+IntToStr(FProgramID)+' ')+') ');
    end;

    if StampCDS.RecordCount = 0 then
      MedicalStamp(fVN,fVN,FProgramID,'Active')
    else begin
      StampCDS.DisableControls;
      StampCDS.First;

      while not StampCDS.Eof do
      begin
       if getsqldata('select count(ckup_service_id) from ckup_service_detail '+
       ' where ckup_service_id = '''+StampCDS.FieldByName('ckup_service_id').AsString+''''+
       ' and ckup_prog_detail_type_id in ( 2,3 ) ') > 0 then
       begin

           if getsqldata('select count(*) from lab_head '+
        ' where lab_order_number = '''+VarToStrDef(GetSQLData('select lab_order_number from ckup_ovst '+
        ' where vn = '''+FVN+''' and ckup_prog_id = '''+IntToStr(FProgramID)+''' '),'0')+''' '+
        ' and vn = '''+FVN +'''      '+
        ' and lab_receive_number > 0 ') > 0 then
          begin
           StampCDS.Edit;
           StampCDS.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
           StampCDS.Post;
           MedicalStamp(fVN,fVN,FProgramID,'LAB');
          end;
       end else
       if getsqldata('select count(ckup_service_id) from ckup_service_detail '+
        ' where ckup_service_id = '''+StampCDS.FieldByName('ckup_service_id').AsString+''''+
        ' and ckup_prog_detail_type_id = 4 ') > 0 then
       begin

           stqz := '';
             if sys_db = 'Oracle' then   //2018.12.24
             begin
                   stqz := 'select count(*) from xray_report '+
              ' where vn = '''+FVN+''' and trim(cast(request_note as nvarchar2(250))) = ''CheckUp''  and (confirm = ''Y'' or confirm_radiology = ''Y'')  '+
              ' ' ;
             end else
             begin
                   stqz := 'select count(*) from xray_report '+
              ' where vn = '''+FVN+''' and request_note = ''CheckUp'' and (confirm = ''Y'' or confirm_radiology = ''Y'')  '+
              ' ' ;
             end;

          if getsqldata(stqz) > 0 then
          begin
            StampCDS.Edit;
            StampCDS.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
            StampCDS.Post;
            MedicalStamp(fVN,fVN,FProgramID,'XRAY')
          end;
       end else
       begin

         if getsqldata('select count(*) from opitemrece '+
         ' where vn = '''+FVN+''' '+
         ' and icode in ('+GetSQLSubQueryData('select nondrug_icode from ckup_service_detail '+
              ' where ckup_service_id = '''+StampCDS.FieldByName('ckup_service_id').AsString+'''  ')+') '+
         ' and cast(finance_number as integer) > 0 ' ) > 0 then   //8.1.2018
         begin
            StampCDS.Edit;
            StampCDS.FieldByName('ckup_medical_stamp_check').AsString := 'Y';
            StampCDS.Post;
         end;
       end;

       StampCDS.Next;
      end;
      StampCDS.EnableControls;
    end;

 until (StampCDS.RecordCount > 0) or (not FServiceAllDepcode);

// ShowMessage(IntToStr(StampCDS.RecordCount));
 Screen.Cursor := crDefault;

end;


class procedure THOSxPCheckupMedicalMainFrame.ShowStampPackage(xVN, xHN: string;
  xProgID: integer; TileItems : TdxTileControlItem;typeid:integer);
 var  xFrame : THOSxPCheckupMedicalMainFrame;
begin

   if not Assigned(TileItems.DetailOptions.DetailControl) then
      TileItems.DetailOptions.DetailControl := THOSxPCheckupMedicalMainFrame.Create(nil);


    xFrame := THOSxPCheckupMedicalMainFrame(
    TileItems.DetailOptions.DetailControl);

     TileItems.DetailOptions.DetailControl.Top := 40;
     TileItems.DetailOptions.DetailControl.Height := TileItems.TileControl.Height-50;
     TileItems.DetailOptions.DetailControl.Width := TileItems.TileControl.Width-30;
     xFrame.ftypeid:=typeid;
    xFrame.ProgramID := xProgID;
    xFrame.VN := xVN;


end;
 initialization
THOSxPCheckupMedicalMainFrame.classname;
end.
