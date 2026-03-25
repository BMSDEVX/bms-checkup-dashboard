unit HOSxPCheckupChoiceProgramDetailFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, siauto,
  JvComponentBase, JvFormPlacement, siComp, cxLookAndFeels,
  cxLookAndFeelPainters, cxGraphics, cxControls,
  dxSkinsDefaultPainters, Menus, cxContainer, cxEdit, siLangRT, ImgList,
  DB, DBClient, cxTextEdit, cxLabel, cxMaskEdit, cxDropDownEdit,
  cxCheckBox, StdCtrls, cxButtons, ExtCtrls, cxClasses,
  dxCustomTileControl, dxTileControl, cxImageList,
  HOSxPCheckupProgramListFrameUnit, BMSUSBBarCodeReaderUnit;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}

type
  THOSxPCheckupChoiceProgramDetailForm = class(TForm)
    ChProgramDS: TDataSource;
    ChProgramCDS: TClientDataSet;
    dxTileControl1: TdxTileControl;
    dxTileControl1Group1: TdxTileControlGroup;
    cxImageList1: TcxImageList;
    dxTileControl1Group2: TdxTileControlGroup;
    Panel1: TPanel;
    CloseButton: TcxButton;
    siLangRT1: TsiLangRT;
    NoImageIconCheck: TcxCheckBox;
    JvFormStorage1: TJvFormStorage;
    FindPackageText: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxComboBox1: TcxComboBox;
    cxLabel2: TcxLabel;
    ShowAllPackageCheck: TcxCheckBox;
    ShowFormGridCheck: TcxCheckBox;
    cxCheckBox1: TcxCheckBox;
    cxTextEdit1: TcxTextEdit;
    procedure CloseButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dxTileControl1ItemCheck(Sender: TdxCustomTileControl;
      AItem: TdxTileControlItem);
    procedure NoImageIconCheckPropertiesChange(Sender: TObject);
    procedure FindPackageTextKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxComboBox1PropertiesChange(Sender: TObject);
    procedure ShowAllPackageCheckPropertiesChange(Sender: TObject);
    procedure ShowFormGridCheckPropertiesChange(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxTextEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FVN: string;
    FHN: string;
    oldVN: string;
    ShowPackageListID: TStringList;
    typeid: integer;
    FShowGrid: boolean;
    FHOSxPCheckupMedicalMainFrame: TFrame;
    FHOSxPCheckupProgramListFrame: TFrame;
    FShowPanel: boolean;
    FBarCodeString: string;
    FonBarCodeReader: TUSBBarCodeReaderEvent;
    procedure SetVN(const Value: string);

    procedure saveData;
    procedure ShowDetailPackage(Sender: TdxTileControlItem);
    procedure ShowStampPackage(Sender: TdxTileControlItem);
    procedure FindPackage;
    procedure CheckShowForm;
    procedure DeActiveDetail(Sender: TdxTileControlItem);
    procedure DeActiveGrid(Sender: TdxTileControlItem);
    procedure SetShowGrid(const Value: boolean);
    procedure SetShowPanel(const Value: boolean);

    procedure BarCodeReader(aBarCode: string);
    { Private declarations }
  public
    { Public declarations }
    property VN: string read FVN write SetVN;
    property ShowGrid: boolean read FShowGrid write SetShowGrid;
    property ShowPanel: boolean read FShowPanel write SetShowPanel;

    procedure AfterSelectPackage(const aVN: string; aProgID: integer);
    procedure FormGridOK(Sender: TObject);
    class procedure DoShowForm(XVN: string);

  end;

var
  HOSxPCheckupChoiceProgramDetailForm: THOSxPCheckupChoiceProgramDetailForm;
  ActiveFrame: TdxTileControlItemEvent;
  PatientSex: String;

implementation

uses HOSxPDMU, BMSCheckupDMU, BMSEncryptionUtil, ApplicationLanguageModuleUnit,
  CheckupChoiceProgramListFrameUnit, BMSApplicationUtil,
  HOSxPCheckupMedicalMainFrameUnit, HOSxPCheckupChoiceProgramGridFrameUnit;

var
  fGridform: THOSxPCheckupChoiceProgramGridFrame;
{$R *.dfm}

procedure THOSxPCheckupChoiceProgramDetailForm.AfterSelectPackage
  (const aVN: string; aProgID: integer);
var
  xOwner: TWinControl;

begin

  if not Assigned(self.Parent) then
    Exit;

  xOwner := self.Parent;

  SetRTTIObjectProperty(xOwner, 'ProgramID', aProgID);
  SetRTTIObjectProperty(xOwner, 'Showpanel', false);
  SetRTTIObjectProperty(xOwner, 'VN', aVN);

  self.Free;
  // ShowFormGridCheck.Checked :=true;
  // CheckShowForm;


  // dxTileControl1.Groups[1].Items[0].OnActivateDetail :=
  // ShowStampPackage;

  // if not Assigned(FHOSxPCheckupMedicalMainFrame) then
  // begin
  // FHOSxPCheckupMedicalMainFrame := TFrame(ExecuteRTTIFunction ('HOSxPCheckupMedicalMainFrameUnit.THOSxPCheckupMedicalMainFrame'
  // ,'create',[dxTileControl1]).AsObject);
  // FHOSxPCheckupMedicalMainFrame.Parent := dxTileControl1;
  // FHOSxPCheckupMedicalMainFrame.Align := alClient;
  // end;
  // SetRTTIObjectProperty(FHOSxPCheckupMedicalMainFrame,'VN',aVN) ;
  // SetRTTIObjectProperty(FHOSxPCheckupMedicalMainFrame,'ProgramID',aProgID);

end;

procedure THOSxPCheckupChoiceProgramDetailForm.BarCodeReader(aBarCode: string);
begin

  if length(aBarCode) > 0 then
  begin
    FBarCodeString := aBarCode;
    simain.LogDebug('Chekup  : Programe id : ' + FBarCodeString);
  end;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.CheckShowForm;
begin
  simain.LogWarning(' checkup check ini ' + BMSCheckupDM.JvAppIniFileStorage1.
    IniFile.ReadString(self.Name, 'ShowFormGridCheck_Checked', 'FALSE'));

  if not ShowFormGridCheck.Checked then
  begin
    // ShowMessage('ShowFormGridCheck');
    if Assigned(fGridform) then
      fGridform.Hide;

    ShowPackageListID.DelimitedText :=
      BMSCheckupDM.JvAppIniFileStorage1.IniFile.ReadString(self.Name,
      'ShowPackageList', '-99');
    FindPackage;
    dxTileControl1.show;
    // end else dxTileControl1.Groups.Items[1].Caption.Text := '';
  end
  else
  begin
    // ShowMessage('else ShowFormGridCheck');
    dxTileControl1.Hide;

    fGridform.TileControl := dxTileControl1;
    fGridform.ChoiceOKEvent := FormGridOK;
    fGridform.VN := self.FVN;
    fGridform.show;

  end;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.CloseButtonClick
  (Sender: TObject);
begin
  if Assigned(fGridform) then
    fGridform.Free;
  Close;
  ModalResult := mrCancel;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.cxCheckBox1Click
  (Sender: TObject);
begin

  if cxCheckBox1.Checked then
  begin
    SetUserVariable('THOSxPCheckupChoiceProgramDetailForm.cxCheckBox1', 'Y');
    cxTextEdit1.Visible := true;
    ActiveControl:= cxTextEdit1;
  end
  else
  begin
    SetUserVariable('THOSxPCheckupChoiceProgramDetailForm.cxCheckBox1', 'N');
    cxTextEdit1.Text := '';
    cxTextEdit1.Visible := false;
  end;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.cxComboBox1PropertiesChange
  (Sender: TObject);
begin
  FindPackage;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.cxTextEdit1KeyDown
  (Sender: TObject; var Key: Word; Shift: TShiftState);
var
  i: integer;
  found: boolean;
begin

  found := false;
  if Key = VK_RETURN then
  begin

    simain.LogDebug('cxTextEdit1KeyDown');

    simain.LogDebug('Groups 0 count items:' +
      inttostr(dxTileControl1.Groups[0].ItemCount));
    simain.LogDebug('Groups 1 count items:' +
      inttostr(dxTileControl1.Groups[1].ItemCount));
    for i := 0 to dxTileControl1.Groups[1].ItemCount - 1 do
    begin
      simain.LogDebug('prog id:' + dxTileControl1.Groups[1].Items[i]
        .Text4.Value);
      if dxTileControl1.Groups[1].Items[i].Text4.Value = cxTextEdit1.Text then
      begin
        found := true;
        simain.LogDebug('prog id  is found:' + dxTileControl1.Groups[1].Items[i]
          .Text4.Value);
        dxTileControl1.Groups[1].Items[i].ActivateDetail;

        Break;
      end;
    end;

  end;

  if not found then
  begin
    // ActiveControl := cxTextEdit1;
    cxTextEdit1.Text := '';
    cxTextEdit1.SetFocus;

  end

end;

procedure THOSxPCheckupChoiceProgramDetailForm.DeActiveDetail
  (Sender: TdxTileControlItem);
begin
  try
    cxLabel1.Visible := true;
    FindPackageText.Visible := true
  except
  end;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.DeActiveGrid
  (Sender: TdxTileControlItem);
begin
  try
    if Assigned(fGridform) then
      fGridform.show;
  except
  end;
end;

class procedure THOSxPCheckupChoiceProgramDetailForm.DoShowForm(XVN: string);
var
  FHOSxPCheckupChoiceProgramDetailForm: THOSxPCheckupChoiceProgramDetailForm;
begin
  // ShowMessage('xxx');
  if not Assigned(BMSCheckupDM) then
    BMSCheckupDM := TBMSCheckupDM.Create(nil);

  FHOSxPCheckupChoiceProgramDetailForm :=
    THOSxPCheckupChoiceProgramDetailForm.Create(nil);
  try
    FHOSxPCheckupChoiceProgramDetailForm.typeid := 1;
    // FHOSxPCheckupChoiceProgramDetailForm.FShowPanel:=true;
    FHOSxPCheckupChoiceProgramDetailForm.VN := XVN;
    FHOSxPCheckupChoiceProgramDetailForm.ShowModal;

  finally
    FHOSxPCheckupChoiceProgramDetailForm.Free;
  end;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.dxTileControl1ItemCheck
  (Sender: TdxCustomTileControl; AItem: TdxTileControlItem);
var
  idx: integer;
begin
  if AItem.Checked then
  begin
    // AItem.Size := tcisLarge ;
    if not ShowPackageListID.Find(AItem.Text4.Value, idx) then
      ShowPackageListID.Add(AItem.Text4.Value);

  end
  else
  begin
    // AItem.Size := tcisRegular;
    if ShowPackageListID.Find(AItem.Text4.Value, idx) then
      ShowPackageListID.Delete(idx);
  end;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.FindPackage;
var
  tcprog: TClientDataSet;
  sql, progidlist: string;
  ix: integer;
begin

  if FindPackageText.Tag = 0 then
  begin
    if FHN = '' then
      FHN := vartostr(getsqldata('select hn from ovst where vn = ''' +
        FVN + ''''));

    oldVN := '';
    oldVN := GetSQLSubQueryData('select vn ' + ' from ckup_ovst ' +
      ' where patient_hn = ''' + FHN + ''' ' +
      ' and ckup_visit_status_type_id = 1 or ckup_visit_status_type_id = 2 ');

    if pos('NODATA', oldVN) > 0 then
      oldVN := '';

    progidlist := '0';
    dxTileControl1.Groups.Clear;
    dxTileControl1.CreateGroup;
    dxTileControl1.CreateGroup;
    if getsqldata('select count(*) from ckup_ovst ' + ' where patient_hn=''' +
      FHN + ''' and vn = ''' + FVN + ''' ') > 0 then
    begin

      progidlist := GetSQLSubQueryData('select ckup_prog_id from ckup_ovst ' +
        ' where vn = ''' + FVN + ''' ' + ' and ckup_visit_status_type_id <> 4');
      dxTileControl1.Groups.Items[0].Caption.Text := 'วันนี้';

      ChProgramCDS.Data := HOSxP_GetDataSet
        (' select o.vn, g.ckup_prog_id, g.ckup_prog_name,g.ckup_prog_sex_id ' +
        ' from ckup_ovst o ' +
        ' left join ckup_prog g on o.ckup_prog_id = g.ckup_prog_id ' +
        ' where o.vn = ''' + FVN + ''' ' +
        ' and o.ckup_visit_status_type_id <> 4');

    end
    else if oldVN <> '' then
    begin

      progidlist := GetSQLSubQueryData
        ('select distinct ckup_prog_id from ckup_ovst ' + ' where vn in (' +
        oldVN + ') ' + ' and ckup_visit_status_type_id <> 4');
      dxTileControl1.Groups.Items[0].Caption.Text := 'ยังทำไม่ครบ';

      ChProgramCDS.Data := HOSxP_GetDataSet
        (' select o.vn, g.ckup_prog_id, g.ckup_prog_name,g.ckup_prog_sex_id ' +
        ' from ckup_ovst o ' +
        ' left join ckup_prog g on o.ckup_prog_id = g.ckup_prog_id ' +
        ' where o.patient_hn = ''' + FHN +
        ''' and o.ckup_visit_status_type_id < 4 ');

      // 'select * from ckup_prog '+
      // ' where (ckup_prog_active = "Y" or ckup_prog_active is null) '+
      // ' and ckup_prog_id in ('+progIDList+') '
      // FVN := oldVN;

    end; { else
      begin
      dxTileControl1.Groups.Items[0].Caption.Text := ' เลือกใหม่';
      dxTileControl1.Groups.Items[0].Caption.Font.Color := clGreen;
      ChProgramCDS.Data := HOSxP_GetDataSet('select * from ckup_prog '+
      ' where ckup_prog_active = "Y" or ckup_prog_active is null '+
      ' and ckup_prog_id not in ('+
      GetSQLSubQueryData('select ckup_prog_id from ckup_ovst '+
      ' where vn = '''+FVN+''' ')+')');
      oldVN := '';
      end; }

  end;
  cxLabel1.Visible := true;
  FindPackageText.Visible := true;

  dxTileControl1.Groups[0].RemoveItems;

  if ChProgramCDS.Active then
  begin

    ChProgramCDS.First;

    while not ChProgramCDS.Eof do
    begin
      dxTileControl1.Groups[0].Add(dxTileControl1.Items.Add);
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Size :=
        TdxTileControlItemSize(cxComboBox1.ItemIndex);
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Text1.Value :=
        ChProgramCDS.FieldByName('ckup_prog_name').AsString;
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Text4.Value :=
        ChProgramCDS.FieldByName('ckup_prog_id').AsString;
      if not NoImageIconCheck.Checked then
        dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Glyph.Images :=
          cxImageList1;
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Glyph.ImageIndex :=
        random(4);
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1]
        .Text1.Font.Size := 12;
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1]
        .Text1.WordWrap := true;

      if progidlist = '''' then
      begin
        dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1]
          .Style.GradientBeginColor := clGreen;
      end
      else
      begin
        dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1]
          .Style.GradientBeginColor := clMaroon;
        dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].Text3.Value :=
          ChProgramCDS.FieldByName('vn').AsString;

        // dxTileControl1.Items.Items[ChProgramCDS.RecNo-1].Text2.Font.Color :=
        // clMaroon;
      end;
      // ActiveFrame := dxTileControl1.Items.Items[ChProgramCDS.RecNo-
      // 1].OnActivateDetail;

      // if (oldVN <> '') then
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].OnDeactivateDetail
        := DeActiveDetail;
      dxTileControl1.Groups[0].Items[ChProgramCDS.RecNo - 1].OnActivateDetail :=

        ShowStampPackage;
      // else dxTileControl1.Items.Items[ChProgramCDS.RecNo-1].OnActivateDetail :=
      // ShowDetailPackage;

      ChProgramCDS.Next;
    end;
    if ChProgramCDS.RecordCount = 0 then
      dxTileControl1.Groups[0].Visible := false
    else
      dxTileControl1.Groups[0].Visible := true;
  end;

  FindPackageText.Tag := 1;
  if FindPackageText.Text <> '' then
  begin
    sql := ' and ckup_prog_name like ''%' + FindPackageText.Text + '%'' ';

  end
  else
  begin
    sql := ' ';

  end;

  progidlist := GetSQLSubQueryData('select ckup_prog_id from ckup_ovst ' +
    ' where vn = ''' + FVN + ''' ' + ' and ckup_visit_status_type_id <> 4');

  sql := sql + ' and ckup_prog_id not in (' + progidlist + ') ';

  if ShowAllPackageCheck.Checked then
  begin
    if ShowPackageListID.CommaText <> '' then
      sql := sql + ' and ckup_prog_id  in (' +
        ShowPackageListID.CommaText + ') '
    else
      sql := sql + ' and ckup_prog_id  in (''-99'') ';
  end;

  tcprog := TClientDataSet.Create(nil);
  tcprog.Data := HOSxP_GetDataSet('select * from ckup_prog ' +
    ' where (ckup_prog_active = ''Y'' or ckup_prog_active is null) ' +
    ' ' + sql);

  dxTileControl1.Groups[1].RemoveItems;
  tcprog.First;
  while not tcprog.Eof do
  begin
    dxTileControl1.Groups[1].Add(dxTileControl1.Items.Add);
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Size :=
      TdxTileControlItemSize(cxComboBox1.ItemIndex);
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Text1.Value :=
      tcprog.FieldByName('ckup_prog_name').AsString;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Text4.Value :=
      tcprog.FieldByName('ckup_prog_id').AsString;
    if ShowPackageListID.Find(dxTileControl1.Groups[1].Items[tcprog.RecNo - 1]
      .Text4.Value, ix) and (not ShowAllPackageCheck.Checked) then
      dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Checked := true;
    if not NoImageIconCheck.Checked then
      dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Glyph.Images :=
        cxImageList1;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Glyph.ImageIndex :=
      random(4);
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Text1.Font.Size := 12;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Text1.WordWrap := true;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Style.GradientBeginColor
      := clGreen;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].Text3.Value := FVN;
    // ActiveFrame := dxTileControl1.Groups.Items[1].Items[tcprog.RecNo-
    // 1].OnActivateDetail;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].OnDeactivateDetail :=
      DeActiveDetail;
    dxTileControl1.Groups[1].Items[tcprog.RecNo - 1].OnActivateDetail :=
      ShowDetailPackage;
    tcprog.Next;
  end;
  tcprog.Free;
  Screen.Cursor := crDefault;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.FindPackageTextKeyUp
  (Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  FindPackage;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.FormClose(Sender: TObject;
  var Action: TCloseAction);

begin
  BMSCheckupDM.JvAppIniFileStorage1.IniFile.WriteString(self.Name,
    'ShowPackageList', ShowPackageListID.CommaText);
  BMSCheckupDM.JvAppIniFileStorage1.IniFile.UpdateFile;

  Action := cafree;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.FormCreate(Sender: TObject);
begin

  // ExecuteRTTIFunction('BMSUSBBarCodeReaderUnit.TUSBBarCodeReaderHelper',
  // 'DoInitBarCodeReader', []);
  // BMSUSBBarCodeReaderUnit.USBBarCodeReaderEvent := self.BarCodeReader;
  // simain.LogDebug('DoInitBarCodeReader');

  executerttifunction('BMSUSBBarCodeReaderUnit.TUSBBarCodeReaderHelper',
    'SetBarCodeReadNumberOnly', [true]);

  executerttifunction('BMSUSBBarCodeReaderUnit.TUSBBarCodeReaderHelper',
    'DoInitBarCodeReader', []);

  BMSUSBBarCodeReaderUnit.USBBarCodeReaderEvent := self.BarCodeReader;
  // simain.LogDebug('DoInitBarCodeReader');

end;

procedure THOSxPCheckupChoiceProgramDetailForm.FormGridOK(Sender: TObject);
begin

  dxTileControl1.Groups[1].Items[0].OnDeactivateDetail := DeActiveGrid;
  if TcxButton(Sender).Tag = 0 then
    dxTileControl1.Groups[1].Items[0].OnActivateDetail := ShowDetailPackage
  else
    dxTileControl1.Groups[1].Items[0].OnActivateDetail := ShowStampPackage;

  dxTileControl1.show;
  dxTileControl1.Groups[1].Items[0].ActivateDetail;
  fGridform.Hide;
  // ShowDetailPackage();
end;

procedure THOSxPCheckupChoiceProgramDetailForm.NoImageIconCheckPropertiesChange
  (Sender: TObject);
begin
  FindPackage;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.saveData;
begin

  Close;
  ModalResult := mrOk;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.SetShowGrid
  (const Value: boolean);
begin
  FShowGrid := Value;
  // ShowFormGridCheck.Checked:=FShowGrid;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.SetShowPanel
  (const Value: boolean);
begin
  FShowPanel := Value;
  Panel1.Visible := FShowPanel;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.SetVN(const Value: string);
var
  progidlist, sql: string;
  tcprog: TClientDataSet;
  FHOSxPCheckupProgramListFrame: THOSxPCheckupProgramListFrame;
begin
  // ShowMessage('THOSxPCheckupChoiceProgramDetailForm.SetVN');
  FVN := Value;
  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  cxCheckBox1.Checked := false;

  if GetUserVariable('THOSxPCheckupChoiceProgramDetailForm.cxCheckBox1')
    = 'Y' then
  begin
    cxCheckBox1.Checked := true;
    cxTextEdit1.Visible := true;
    ActiveControl := cxTextEdit1;
  end;

  if getsqldata('select count(pttype) from ovst where vn = ''' + FVN +
    ''' ') = 0 then
  begin
    MessageDlg('ผู้ป่วยยังไม่มีสิทธิการรักษา !', mtWarning, [mbok], 0);
    Close;
    abort;
  end;

  FHN := vartostr(getsqldata('select hn from ovst where vn = ''' + FVN + ''''));
  PatientSex := vartostr(getsqldata('select  sex from patient where hn = ''' +
    FHN + ''''));

  simain.LogDebug('THOSxPCheckupChoiceProgramDetailForm->HN:' + FHN);
  simain.LogDebug('THOSxPCheckupChoiceProgramDetailForm->PatientSex:' +
    PatientSex);

  if not Assigned(ShowPackageListID) then
    ShowPackageListID := TStringList.Create;

  ShowPackageListID.Duplicates := dupAccept;
  ShowPackageListID.Sorted := true;
  // if not Assigned(fGridform) then
  fGridform := THOSxPCheckupChoiceProgramGridFrame.Create(nil);
  fGridform.Parent := self;
  fGridform.Align := alClient;
  fGridform.ShowGroupBox := FShowPanel;
  // ShowFormGridCheck.Checked :=false;
  // Panel1.Visible:=false;
  CheckShowForm;


  // FHOSxPCheckupProgramListFrame := THOSxPCheckupProgramListFrame.Create(nil);
  // FHOSxPCheckupProgramListFrame.VN:=Self.VN;
  // FHOSxPCheckupProgramListFrame.Parent := self;
  // FHOSxPCheckupProgramListFrame.Align := alClient;
  //

  ModalResult := mrCancel;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.
  ShowAllPackageCheckPropertiesChange(Sender: TObject);
begin
  FindPackage;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.ShowDetailPackage
  (Sender: TdxTileControlItem);
begin

  simain.LogDebug('ShowDetailPackage');
  simain.LogDebug('select ckup_prog_use_sex from ckup_prog where ckup_prog_id='
    + vartostr(Sender.Text4.Value));

  if (getsqldata('select ckup_prog_use_sex from ckup_prog where ckup_prog_id=' +
    vartostr(Sender.Text4.Value)) = 'Y') then
  begin
    if (getsqldata
      ('select count(*) as cc from ckup_prog where ckup_prog_sex_id=''' +
      PatientSex + ''' and  ckup_prog_id=' + vartostr(Sender.Text4.Value))
      > 0) then
    begin
      if Assigned(ActiveFrame) then
        ActiveFrame(Sender);
      if not Assigned(Sender.DetailOptions.DetailControl) then
      begin
        Sender.DetailOptions.DetailControl :=
          TCheckupChoiceProgramListFrame.Create(nil);
      end;
      TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
        .Align := alTop;
      TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
        .ProgramID := strtoint(Sender.Text4.Value);
      TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
        .HN := FHN;
      TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl).VN :=
        Sender.Text3.Value;

      if not CloseButton.Visible then
        TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
          .EventEndChoice := AfterSelectPackage;
      cxLabel1.Visible := false;
      FindPackageText.Visible := false;
    end
    else
    begin

      Dialogs.MessageDlg('เพศผู้รับบริการไม่สามารถตรวจสุขภาพ package นี้ได้',
        mtInformation, [mbok], 0, mbok);
      abort;
    end;
  end
  else
  begin
    if Assigned(ActiveFrame) then
      ActiveFrame(Sender);
    if not Assigned(Sender.DetailOptions.DetailControl) then
    begin
      Sender.DetailOptions.DetailControl :=
        TCheckupChoiceProgramListFrame.Create(nil);
    end;
    TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
      .Align := alTop;
    TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl).ProgramID
      := strtoint(Sender.Text4.Value);
    TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
      .HN := FHN;
    TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl).VN :=
      Sender.Text3.Value;

    if not CloseButton.Visible then
      TCheckupChoiceProgramListFrame(Sender.DetailOptions.DetailControl)
        .EventEndChoice := AfterSelectPackage;
    cxLabel1.Visible := false;
    FindPackageText.Visible := false;
  end;

end;

procedure THOSxPCheckupChoiceProgramDetailForm.ShowFormGridCheckPropertiesChange
  (Sender: TObject);
begin

  CheckShowForm;
end;

procedure THOSxPCheckupChoiceProgramDetailForm.ShowStampPackage
  (Sender: TdxTileControlItem);
begin

  // if Assigned(ActiveFrame) then
  // ActiveFrame(Sender);

  simain.LogDebug('ShowStampPackage');
  simain.LogDebug('select ckup_prog_use_sex from ckup_prog where ckup_prog_id='
    + vartostr(Sender.Text4.Value));

  if (getsqldata('select ckup_prog_use_sex from ckup_prog where ckup_prog_id=' +
    vartostr(Sender.Text4.Value)) = 'Y') then
  begin
    if (getsqldata
      ('select count(*) as cc from ckup_prog where ckup_prog_sex_id=''' +
      PatientSex + ''' and  ckup_prog_id=' + vartostr(Sender.Text4.Value))
      > 0) then
    begin
      if Assigned(fGridform) then
        fGridform.Hide;
      cxLabel1.Visible := false;
      FindPackageText.Visible := false;
      THOSxPCheckupMedicalMainFrame.ShowStampPackage(Sender.Text3.Value, FHN,
        strtoint(Sender.Text4.Value), Sender, typeid);
    end
    else
    begin
      Dialogs.MessageDlg('เพศผู้รับบริการไม่สามารถตรวจสุขภาพ package นี้ได้',
        mtInformation, [mbok], 0, mbok);
      abort;
    end;

  end
  else
  begin
    if Assigned(fGridform) then
      fGridform.Hide;
    cxLabel1.Visible := false;
    FindPackageText.Visible := false;
    THOSxPCheckupMedicalMainFrame.ShowStampPackage(Sender.Text3.Value, FHN,
      strtoint(Sender.Text4.Value), Sender, typeid);

  end;

end;
// initialization
initialization
THOSxPCheckupChoiceProgramDetailForm.classname;
end.
