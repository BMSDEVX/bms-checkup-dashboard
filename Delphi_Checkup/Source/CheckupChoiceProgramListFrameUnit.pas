unit CheckupChoiceProgramListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxDBLookupComboBox, Menus, StdCtrls, cxButtons, ExtCtrls,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxGroupBox, JvExControls,
  JvNavigationPane, DBClient, cxNavigator, cxCheckBox, cxLabel, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, Rtti, siComp,
  siLangRT, printers, HOSxPCheckupThreadUnit, cxSplitter,siauto, dxDateRanges,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TEndChoice = procedure(const aVN : string; aProgID : integer) of object;
  TCheckupChoiceProgramListFrame = class(TFrame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    RoomProgramCDS: TClientDataSet;
    RoomProgramDS: TDataSource;
    ChProgramDS: TDataSource;
    ChProgramCDS: TClientDataSet;
    cxGroupBox2: TcxGroupBox;
    cxGroupBox1: TcxGroupBox;
    cxGrid3: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    cxGroupBox3: TcxGroupBox;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    ItemsCDS: TClientDataSet;
    ItemsDS: TDataSource;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    CheckupOvstDS: TDataSource;
    CheckupOvstCDS: TClientDataSet;
    cxLabel3: TcxLabel;
    cxButton3: TcxButton;
    siLangRT1: TsiLangRT;
    cxButton1: TcxButton;
    cxSplitter1: TcxSplitter;
    cxGroupBox4: TcxGroupBox;
    cxGrid4: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1Column1: TcxGridDBColumn;
    cxGrid3DBTableView1Column2: TcxGridDBColumn;
    cxGrid3DBTableView1Column3: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    cxSplitter2: TcxSplitter;
    cxSplitter3: TcxSplitter;
    DetailCDS: TClientDataSet;
    DetailDS: TDataSource;
    cxLookupComboBox1: TcxLookupComboBox;
    LabPrintCheck: TcxCheckBox;
    XrayPrintCheck: TcxCheckBox;
    cxLabel15: TcxLabel;
    cxComboBox1: TcxComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton3Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGridDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBColumn1GetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxGrid2DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure CheckupOvstCDSBeforePost(DataSet: TDataSet);
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGridDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGrid3DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FVN: string;
    FHN: string;
    FProgramID: integer;
    FEventEndChoice: TEndChoice;
    procedure SetVN(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetProgramID(const Value: integer);

    { Private declarations }
  public
    { Public declarations }
    property VN : string read FVN write SetVN;
    property HN : string read FHN write SetHN;
    property ProgramID : integer read FProgramID write SetProgramID;
    property EventEndChoice : TEndChoice read FEventEndChoice write FEventEndChoice;
  end;

var
  CheckupChoiceProgramListFrame: TCheckupChoiceProgramListFrame;

implementation

uses HOSxPDMU, BMSCheckupDMU, BMSEncryptionUtil, ApplicationLanguageModuleUnit,
  CheckUpProgramListFrameUnit,BMSApplicationConstUnit, HOSxPCheckupCheckLabXrayOrderListFormUnit,BMSApplicationUtil;

{$R *.dfm}

procedure TCheckupChoiceProgramListFrame.CheckupOvstCDSBeforePost(
  DataSet: TDataSet);

  var ordernumber, xrayorder : integer;
begin

  if DataSet.State in [dsinsert] then
     MedicalStamp(FVN,FVN,FProgramID,'Active');

  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('patient_hn').AsString := FHN;
  DataSet.FieldByName('vstdate').AsDateTime := GetSQLData('select vstdate from ovst where vn = '''+FVN+''' ');
  DataSet.FieldByName('ckup_prog_id').Asinteger := ChProgramCDS.FieldByName('ckup_prog_id').asinteger;
  DataSet.FieldByName('staff').AsString := UserName;
  DataSet.FieldByName('last_update').AsDateTime := GetServerDateTime;
  DataSet.FieldByName('ckup_visit_status_type_id').AsInteger := 1;
  DataSet.FieldByName('pttype').AsString := vartostr(GetSQLData('select pttype from ovst where vn = '''+FVN+''' '));

 


end;

procedure TCheckupChoiceProgramListFrame.cxButton1Click(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_ovst","ckup_ovst","vstdate","vn"',
     FVN]);
end;

procedure TCheckupChoiceProgramListFrame.cxButton3Click(Sender: TObject);
var aframe : TFrame;
   ar1, ar2 : TValueArray;
  numlab ,countopi,xcountpk,i,j : Integer;
  LaborSerCDS,nondrugicodelistCDS : TClientDataSet;
  labIcode,Icode ,Ckupthread ,thread ,cklab ,ckxray : string;
  tsNondrug_icode : TStringList;
begin


     cxButton3.Enabled:=false;
     if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
     begin
           ShowAccessDenied;
           abort;
     end;
     Screen.Cursor := crHourGlass;


    if CheckupOvstCDS.State in [dsedit,dsinsert] then
       CheckupOvstCDS.Post;

    if CheckupOvstCDS.ChangeCount > 0 then
    begin
       HOSxP_UpdateDelta_log(CheckupOvstCDS,'select * from ckup_ovst '+
     ' where vn = '''+FVN+''' ','',CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString,FVN);
      CheckupOvstCDS.MergeChangeLog;
    end;

   if (FCheckLab or FCheckXRay) or (getsqldata('select ckup_check_order from ckup_prog '+
     ' where ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') = 'Y') then
   begin
      THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(
          FVN,FHN,ChProgramCDS.FieldByName('ckup_prog_icode').AsString,'Doc',
          CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger) ;
  //        Screen.Cursor := crHourGlass;

   end
   else
   begin
  //   	p.ckup_prog_id ,p.ckup_prog_name,p.ckup_prog_icode,d.ckup_prog_detail_id ,d.ckup_prog_detail_type_id,d.nondrug_icode

          nondrugicodelistCDS := TClientDataSet.create(nil);   //2018.7.5
          tsNondrug_icode := TStringList.Create;
          i := 0;
          nondrugicodelistCDS.Data := Hosxp_getdataset('select d.ckup_prog_detail_id , d.nondrug_icode ,p.ckup_prog_icode '
           +' from ckup_prog p '
           +' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '
           +' where p.ckup_prog_id = ''' + IntToStr(FProgramID) + ''' and p.ckup_prog_active = ''Y'' '
           +' order by d.ckup_prog_detail_type_id ');

          if nondrugicodelistCDS.RecordCount > 0 then
       begin
            nondrugicodelistCDS.First;
           while not nondrugicodelistCDS.Eof do
         begin

           tsNondrug_icode.Add(QuotedStr(nondrugicodelistCDS.FieldByName('nondrug_icode').AsString));
           inc(i);
           nondrugicodelistCDS.Next;
         end;

       end;
      nondrugicodelistCDS.Free;
       SiMain.LogDebug(tsNondrug_icode.CommaText);
       SiMain.LogDebug(IntToStr(i));

         cklab := '';
         ckxray := '';

      if GetSQLData('select count(*) from ckup_prog p '+
          ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id  '+
          ' where '+
          ' d.ckup_prog_detail_type_id in(2,3) '+
          ' and p.ckup_prog_active = ''Y'' '+
          ' and p.ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') > 0 then
      begin
          SiMain.LogDebug('cklab := Y');
           cklab := 'Y'
      end;

       if GetSQLData('select count(*) from ckup_prog p '+
          ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id  '+
          ' where '+
          ' d.ckup_prog_detail_type_id in(4) '+
          ' and p.ckup_prog_active = ''Y'' '+
          ' and p.ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') > 0 then
      begin
          SiMain.LogDebug('ckxray := Y');
           ckxray := 'Y'
      end;

      if (cklab = 'Y') and (ckxray = 'Y') then
      begin
       SiMain.LogDebug('go!!  cklab := Y // ckxray := Y');
         OrderLabXRayThread(FVN,FHN,ChProgramCDS.FieldByName('ckup_prog_icode').AsString,true,true
            ,'',false,false,CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger )
      end else if cklab = 'Y' then
      begin
       SiMain.LogDebug('go!!  cklab := Y');
         OrderLabXRayThread(FVN,FHN,ChProgramCDS.FieldByName('ckup_prog_icode').AsString,true,false
            ,'',false,false,CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger )
      end else if ckxray = 'Y' then
      begin
       SiMain.LogDebug('go!!  ckxray := Y');
         OrderLabXRayThread(FVN,FHN,ChProgramCDS.FieldByName('ckup_prog_icode').AsString,false,true
            ,'',false,false,CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger )
      end else
      begin
         SiMain.LogDebug('go!!  cklab := N // ckxray := N');
         OrderLabXRayThread(FVN,FHN,ChProgramCDS.FieldByName('ckup_prog_icode').AsString,false,false
            ,'',false,false,CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger )
      end;

   end;

    if XrayPrintCheck.Checked or LabPrintCheck.Checked then
   begin

      safeloadpackage('ReportBuilderPackage.bpl');
      if LabPrintCheck.Checked then
      begin
        SiMain.LogDebug('LabPrintCheck parameter:'+FVN);
        setlength(ar1,1);
        ar1[0]:= FVN;
        //tvalue.From(FVN);
        ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
          ['XE-FORM-CHECKUP-LabOrder',tvalue.From(ar1),cxComboBox1.text]);
      end;

      if xrayPrintCheck.Checked then
      begin
       SiMain.LogDebug('xrayPrintCheck parameter:'+FVN);
        setlength(ar2,1);
       ar2[0]:= FVN;
      // tvalue.From(FVN);
        ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
          ['XE-FORM-CHECKUP-XRayOrder',tvalue.From(ar2),cxComboBox1.text]);
      end;
   end;

   if (getsqldata('select ckup_split_detail from ckup_prog '+
   ' where ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') = 'Y')  and (getsqldata('select ckup_receive_charge from ckup_prog '+
   ' where ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') <> 'Y') then
   begin

     SiMain.LogColored(clRed,'in check wait LabSplitOrder and OPITEMRECE ');  //6.9.2017
      DoShowWaitingDialog;


      if (FCheckLab or FCheckXRay) or (getsqldata('select ckup_check_order from ckup_prog '+
           ' where ckup_prog_id = ''' + IntToStr(FProgramID) + ''' ') = 'Y') then
      begin
           //*
      end else
      begin
        if tsNondrug_icode.CommaText <> '' then
        begin
        j := 0;
          repeat   //2018.7.5
            Application.ProcessMessages;
            xcountpk:=0;
//            inc(j);
            xcountpk:= getsqldata('select count(hos_guid) from	opitemrece where vn = '''+VN+''' and icode in ('+tsNondrug_icode.CommaText+') ');
            simain.LogWarning('----- REPEAT w8 opitemrece -----'+IntToStr(i)+'xcountpk= '+IntToStr(xcountpk));
          until (i <= xcountpk);
        end;

      end;



//    if  (getsqldata('select ckup_split_lab_form from ckup_prog '+
//        ' where ckup_prog_id = '''+IntToStr(FProgramID)+''' and ckup_prog_active = ''Y'' ') = 'Y')  then
//    begin
//
//      repeat
//        Application.ProcessMessages;
//        simain.LogWarning('----- In REPEAT check CKUP_Finally_LabSplitOrder -----');
//        Ckupthread :=  GetHOSVariable('CKUP_Finally_LabSplitOrder');
//      until Ckupthread = 'Y';
//
//    end;
//
//

//     LaborSerCDS := TClientDataSet.create(nil);
//     numlab := 0;
//
//     LaborSerCDS.Data := Hosxp_getdataset('select lab_order_service_id,vn,icode from lab_order_service where vn ='''+VN+'''');
//     simain.LogWarning('จำนวนแถว==> '+inttostr(LaborSerCDS.RecordCount));
//     if LaborSerCDS.RecordCount > 0 then
//     begin
//       LaborSerCDS.First;
//       while not LaborSerCDS.Eof do
//       begin
//          Icode := LaborSerCDS.FieldByName('icode').AsString;
//         if labIcode = '' then
//         begin
//           labIcode := QuotedStr(Icode);
//         end else
//             begin
//               Icode := QuotedStr(Icode);
//                labIcode := labIcode +','+Icode ;
//             end;
//        inc(numlab);
//        LaborSerCDS.Next;
//       end;
//
//
//     end;
//
//    simain.LogWarning('Count Lab ==> ['+inttostr(numlab)+'] Sum_Icode ==> ['+labIcode+']');
//
//     if numlab > 0 then
//     begin
//
//        repeat
//
//          Application.ProcessMessages;
//          countopi := strtoint(vartostr(GetSQLData(' SELECT count(o1.hos_guid)  FROM 	opitemrece o1 '+
//                                                   ' LEFT OUTER JOIN opi_dispense o2 ON o2.hos_guid = o1.hos_guid '+
//                                                   ' WHERE o1.vn = '''+VN+''' and o1.icode IN('+labIcode+') ')));
//          simain.LogWarning('----- In REPEAT check ROW OPITEMRECE -----['+IntToStr(countopi)+' == '+IntToStr(numlab)+']');
//
//        until countopi = numlab;
//
//     end;

    DoHideWaitingDialog;
//    LaborSerCDS.Free;

   end;


   thread :='N'  ;
   SetHOSVariable('CKUP_Finally_LabSplitOrder',thread);

   SiMain.LogWarning('.................................... END .............................................');

//  DoShowWaitingDialog;
//        Application.ProcessMessages;
//         sleep(15000);
//        DoHideWaitingDialog;
  Application.ProcessMessages;


  MessageDlg('สั่งเรียบร้อย',mtConfirmation,[mbok],0);

 Screen.Cursor := crDefault;
 cxButton3.Enabled:=true;
 if Assigned(FEventEndChoice) then
    FEventEndChoice(FVN,FProgramID);


end;

procedure TCheckupChoiceProgramListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure TCheckupChoiceProgramListFrame.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupChoiceProgramListFrame.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
 if not RoomProgramCDS.Active then
   Exit;

 if not ChProgramCDS.Active then
   Exit;

 ItemsCDS.Data := hosxp_getdataset('select sv.ckup_service_name as name, sv.ckup_service_id '+
  ' from ckup_service sv '+
  ' left outer join ckup_room_service rs on sv.ckup_service_id = rs.ckup_service_id '+
  ' left outer join ckup_prog_service ps on sv.ckup_service_id = ps.ckup_service_id '+
  ' where trim(rs.depcode) = '''+trim(RoomProgramCDS.FieldByName(
    'depcode').AsString)+''' '+
  ' and ps.ckup_prog_id = '''+VarToStrDef(ChProgramCDS.FieldByName('ckup_prog_id').AsString,'0')+''' ');
end;

procedure TCheckupChoiceProgramListFrame.cxGrid2DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure TCheckupChoiceProgramListFrame.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if not ItemsCDS.Active then
      Exit;

  DetailCDS.Data := HOSxP_GetDataSet('select * from ckup_prog_detail '+
      ' where ckup_prog_id = '''+VarToStrDef(FProgramID,'0')+''' '+
      ' and ckup_service_id = '''+VarToStrDef(
      ItemsCDS.FieldByName('ckup_service_id').AsString,'0')+''' ');

end;

procedure TCheckupChoiceProgramListFrame.cxGrid3DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupChoiceProgramListFrame.cxGridDBColumn1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure TCheckupChoiceProgramListFrame.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  cxButton3Click(sender);
end;

procedure TCheckupChoiceProgramListFrame.cxGridDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin

  if not ChProgramCDS.Active then
     Exit;
  if ChProgramCDS.RecordCount = 0 then
     Exit;

  RoomProgramCDS.Data := HOSxP_GetDataSet('select d.depcode, d.department '+
       ' from  ckup_prog_service ps '+
       ' inner join ckup_room_service r on ps.ckup_service_id = r.ckup_service_id '+
       ' inner join kskdepartment d on trim(r.depcode) = trim(d.depcode) '+
      ' where  ps.ckup_prog_id = '''+VarToStrDef(ChProgramCDS.FieldByName(
        'ckup_prog_id').AsString,'0')+'''  group by d.depcode, d.department ') ;   //edit 1.6.60  left outer join



   ItemsCDS.Data := hosxp_getdataset('select sv.ckup_service_name as name, sv.ckup_service_id '+
  ' from ckup_service sv '+
  ' left outer join ckup_room_service rs on sv.ckup_service_id = rs.ckup_service_id '+
  ' left outer join ckup_prog_service ps on sv.ckup_service_id = ps.ckup_service_id '+
  ' where trim(rs.depcode) = '''+trim(RoomProgramCDS.FieldByName(
    'depcode').AsString)+''' '+
  ' and ps.ckup_prog_id = '''+VarToStrDef(ChProgramCDS.FieldByName(
        'ckup_prog_id').AsString,'0')+''' ');
end;

procedure TCheckupChoiceProgramListFrame.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

 Action := cafree;
end;

procedure TCheckupChoiceProgramListFrame.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TCheckupChoiceProgramListFrame.SetProgramID(
  const Value: integer);
begin
  FProgramID := Value;
end;

procedure TCheckupChoiceProgramListFrame.SetVN(const Value: string);
begin
  FVN := Value;
  siLangRT1.LangDispatcher :=
        ApplicationLanguageModule.ApplicationLangDispatcher;

  cxComboBox1.properties.items.assign(printer.Printers);
  fCheckServiceOPDFormThread := TBMSCheckupDM.CheckServiceOPDFormThread;

  cxSplitter1.State := ssClosed;

    CheckupOvstCDS.Data := hosxp_getdataset('select * from ckup_ovst '+
   ' where vn = '''+FVN+'''  '+
   ' and ckup_prog_id = '''+VarToStrDef(FProgramID,'0')+''' ');
  //  cxLookupComboBox1.EditValue := getsqldata('select ovstist from ovst where vn = '''+FVN+''' ');    //*10.1.2018

    if CheckupOvstCDS.RecordCount = 0 then
    begin
      CheckupOvstCDS.Append;
      repeat
        CheckupOvstCDS.FieldByName('ckup_ovst_id').AsInteger := GetSerialNumber('ckup_ovst_id');
      until GetSQLData('select count(*) from ckup_ovst '+
      ' where ckup_ovst_id = '''+
      CheckupOvstCDS.FieldByName('ckup_ovst_id').AsString+''' ') = 0;
      try
       if cxDBLookupComboBox2.EditValue > 0 then  //*cxLookupComboBox1
           CheckupOvstCDS.FieldByName('ckup_service_type_id').AsInteger := cxDBLookupComboBox2.EditValue;   //10.1.2018

      except

      end;
    end;
 

  ChProgramCDS.Data := HOSxP_GetDataSet('select * from ckup_prog '+
     ' where (ckup_prog_active = ''Y'' or ckup_prog_active is null) '+
     ' and ckup_prog_id = '''+IntToStr(FProgramID)+''' ');

  cxLabel3.Caption := '';
  cxLabel3.Caption := ChProgramCDS.FieldByName('ckup_prog_name').AsString;
  cxLabel3.Hint := FVN;

  RoomProgramCDS.Data := HOSxP_GetDataSet('select d.depcode, d.department '+
       ' from  ckup_prog_service ps '+
       ' inner join ckup_room_service r on ps.ckup_service_id = r.ckup_service_id '+
       ' inner join kskdepartment d on trim(r.depcode) = trim(d.depcode) '+
       ' where ps.ckup_prog_id = '''+VarToStrDef(FProgramID,'0')+''' '+
       ' group by d.depcode, d.department') ;                //Edit 1.6.60

  ItemsCDS.Data := hosxp_getdataset('select sv.ckup_service_name as name, sv.ckup_service_id '+
  ' from ckup_service sv '+
  ' left outer join ckup_room_service rs on sv.ckup_service_id = rs.ckup_service_id '+
  ' left outer join ckup_prog_service ps on sv.ckup_service_id = ps.ckup_service_id '+
  ' where trim(rs.depcode) = '''+trim(RoomProgramCDS.FieldByName(
    'depcode').AsString)+''' '+
  ' and ps.ckup_prog_id = '''+VarToStrDef(ChProgramCDS.FieldByName('ckup_prog_id').AsString,'0')+''' ');



end;
  initialization
TCheckupChoiceProgramListFrame.classname;
end.
