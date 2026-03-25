unit HOSxPCheckupCheckLabXrayOrderListFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
   dxSkinsDefaultPainters, cxControls, dxSkinscxPCPainter, cxPC,
  StdCtrls, cxButtons, ExtCtrls, JvExControls, JvNavigationPane, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, DBClient, cxCheckBox,
  HOSxPCheckupThreadUnit, siauto, dxBarBuiltInMenu, cxContainer, ImgList,
  cxImageList, cxGroupBox, dxDateRanges, cxLabel, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupCheckLabXrayOrderListForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    CloseButton: TcxButton;
    SaveButton: TcxButton;
    cxButton1: TcxButton;
    LabCDS: TClientDataSet;
    LabDS: TDataSource;
    XrayDS: TDataSource;
    XrayCDS: TClientDataSet;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxPageControl1: TcxPageControl;
    TabLab: TcxTabSheet;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    TabXray: TcxTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    TabService: TcxTabSheet;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxImageList1: TcxImageList;
    cxLookupComboBox1: TcxLookupComboBox;
    cxLabel1: TcxLabel;
    XrayRoomDS: TDataSource;
    XrayRoomCDS: TClientDataSet;


    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGridDBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure SaveButtonClick(Sender: TObject);
    procedure CloseButtonClick(Sender: TObject);
    procedure TabLabShow(Sender: TObject);
    procedure TabXrayShow(Sender: TObject);
    procedure TabServiceShow(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxLookupComboBox1PropertiesEditValueChanged(Sender: TObject);
  private
    FProgramICODE: string;
    FHN: string;
    FVN: string;
    FStamp: string;
    progid : integer;
    FCkupOvstID: integer;

    procedure SetProgramICODE(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetVN(const Value: string);
    procedure SetStamp(const Value: string);
    procedure filter(tabIndex : integer);
    procedure SetCkupOvstID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProgramICODE : string read FProgramICODE write SetProgramICODE;
    property VN : string read FVN write SetVN;
    property HN : string read FHN write SetHN;
    property Stamp : string read FStamp write SetStamp;
    property CkupOvstID : integer read FCkupOvstID write SetCkupOvstID;
    procedure tmpUpdateProgress(tmpBoo:boolean;tmpStr:string);
    class procedure DoShowForm(xVN,xHN,xProgIcode,xStamp:string; xCkupOvstID : integer);
  end;

var
  HOSxPCheckupCheckLabXrayOrderListForm: THOSxPCheckupCheckLabXrayOrderListForm;

implementation

uses
  BMSCheckupDMU, HOSxPDMU, BMSApplicationUtil;

{$R *.dfm}

{ THOSxPCheckupCheckLabXrayOrderListForm }

procedure THOSxPCheckupCheckLabXrayOrderListForm.CloseButtonClick(
  Sender: TObject);
  var  preCDS : TClientDataSet;
  ckup_medical_stamp_id,ckup_prog_id :integer;
  procedure DeleteDeltaLog(sql : string);
  var delCDS : TClientDataSet;
 begin
     delCDS := TClientDataSet.Create(nil);
    try
     delCDS.Data := HOSxP_GetDataSet(sql);
     while not delCDS.Eof do
     begin
        delCDS.Delete;
     end;

     if delCDS.ChangeCount > 0 then
     begin
       HOSxP_UpdateDelta_log(delCDS,sql,'','','');
       delCDS.MergeChangeLog;
     end;
    finally
      delCDS.Free;
    end;

 end;
begin

 DoShowProgressDialog('กำลังปิด','กำลังปิด');
 SiMain.LogDebug('close  THOSxPCheckupCheckLabXrayOrderListForm from = '+FStamp);
 SiMain.LogDebug('test ckupovstID = '+IntToStr(FCkupOvstID));

 if FStamp = 'Doc' then
 begin

//    DeleteDeltaLog('select * from ckup_medical_stamp '+
//      ' where vn = '''+FVN+''' ');
//    DeleteDeltaLog('select * from ckup_ovst '+
//      ' where  vn = '''+FVN+''' ');

    ckup_prog_id :=  GetSQLIntegerData('select ckup_prog_id from ckup_ovst  where ckup_ovst_id='+IntToStr(FCkupOvstID));

    ckup_medical_stamp_id:=  GetSQLIntegerData(' select ckup_medical_stamp_id '
          + ' from ckup_medical_stamp  where vn = '''+FVN+''''
          + ' and ckup_prog_id ='+IntToStr(ckup_prog_id)
          + ' order by ckup_medical_stamp_id desc limit 1  ');


    DeleteDeltaLog('select * from ckup_medical_stamp '+
      ' where ckup_medical_stamp_id ='+IntToStr(ckup_medical_stamp_id));



    DeleteDeltaLog('select * from ckup_ovst '+
      ' where  ckup_ovst_id ='+IntToStr(FCkupOvstID));

 end;
 if FStamp = 'Ckup' then
 begin
    DeleteDeltaLog('select * from ckup_medical_stamp '+
      ' where vn = '''+FVN+''' ');

    //---
      DeleteDeltaLog('select * from ovst '+
      ' where vn = '''+FVN+''' ');

      DeleteDeltaLog('select * from visit_pttype '+
        ' where vn = '''+FVN+''' ');

      DeleteDeltaLog('select * from ovst_seq '+
        ' where vn = '''+FVN+''' ');

       DeleteDeltaLog('select * from opitemrece '+
        ' where vn = '''+FVN+''' ');
     //---

    DeleteDeltaLog('select * from ckup_ovst '+
      ' where  vn = '''+FVN+''' ');


 end;

 if FStamp = 'PreCkup' then
 begin
     DeleteDeltaLog('select * from ckup_medical_stamp '+
      ' where vn = '''+FVN+''' ');

    //---
      DeleteDeltaLog('select * from ovst '+
      ' where vn = '''+FVN+''' ');

      DeleteDeltaLog('select * from visit_pttype '+
        ' where vn = '''+FVN+''' ');

      DeleteDeltaLog('select * from ovst_seq '+
        ' where vn = '''+FVN+''' ');

       DeleteDeltaLog('select * from opitemrece '+
        ' where vn = '''+FVN+''' ');
     //---

    DeleteDeltaLog('select * from ckup_ovst '+
      ' where  vn = '''+FVN+''' ');

      preCDS := TClientDataSet.Create(nil);
      preCDS.Data := hosxp_getdataset('select * from ckup_pre_visit '+
      ' where ckup_ovst_id = '''+VarToStrDef(FCkupOvstID,'0')+''' ');
       if preCDS.RecordCount > 0 then
       begin
         preCDS.edit;
         preCDS.FieldByName('ckup_visit_status_type_id').AsInteger := 1;
         preCDS.FieldByName('ckup_ovst_id').AsVariant := null;
         preCDS.Post;
       end;

       if preCDS.ChangeCount > 0 then
       begin
          HOSxP_UpdateDelta_log(preCDS,'select * from ckup_pre_visit '+
        ' where ckup_ovst_id = ''0'+IntToStr(FCkupOvstID)+''' '
        ,'','','');
         preCDS.MergeChangeLog;
       end;
     preCDS.free;

 end;


 Application.ProcessMessages;
 Close;
 ModalResult := mrCancel;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxButton1Click(
  Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

//  ExecuteRTTIFunction
//    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
//    'DoShowForm',
//     ['"ckup_ovst","ckup_ovst","vstdate","vn"',
//     FVN]);

end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxButton2Click(
  Sender: TObject);
  var f : integer;
begin

   LabCDS.First;
  while not LabCDS.Eof do
  begin
    LabCDS.Edit;
    LabCDS.FieldByName('chk').AsString := 'Y';
    LabCDS.Post;
    LabCDS.Next;
  end;


end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxButton3Click(
  Sender: TObject);
  var f : integer;
begin

 LabCDS.DisableControls;

   LabCDS.First;
  while not LabCDS.Eof do
  begin
    LabCDS.Edit;
    LabCDS.FieldByName('chk').AsString := 'N';
    LabCDS.Post;
    LabCDS.Next;
  end;
 LabCDS.EnableControls;
   LabCDS.First;

end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxGridDBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.cxLookupComboBox1PropertiesEditValueChanged(
  Sender: TObject);
begin
 SetUserVariable('THOSxPCheckupCheckLabXrayOrderListForm:'+cxLookupComboBox1.Name,vartostr(cxLookupComboBox1.editvalue));
end;

class procedure THOSxPCheckupCheckLabXrayOrderListForm.DoShowForm(xVN, xHN,
  xProgIcode,xStamp: string; xCkupOvstID : integer);
  var xForm : THOSxPCheckupCheckLabXrayOrderListForm;
begin
   xForm := THOSxPCheckupCheckLabXrayOrderListForm.Create(application);
   try
     xForm.VN := xVN;
     xForm.HN := xHN;
     xForm.Stamp := xStamp;
     xForm.ProgramICODE := xProgIcode;
     xForm.CkupOvstID := xCkupOvstID;
     xForm.ShowModal;
     if xForm.ModalResult = mrCancel then
     begin
        DoHideProgressDialog;
        Screen.Cursor := crDefault;
        abort;
     end;

   finally
     xForm.Free;
   end;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.filter(tabIndex: integer);
begin
 LabCDS.Filtered := false;
 Application.ProcessMessages;
 if tabIndex = 0 then
  LabCDS.Filter := ' ckup_prog_detail_type_id in (2,3) '
 else if tabindex = 1 then
   LabCDS.Filter := ' ckup_prog_detail_type_id = 4 '
 else if tabindex = 2 then
   LabCDS.Filter := ' ckup_prog_detail_type_id = 1 ';

 LabCDS.Filtered := true;
 simain.LogWarning('Tab Show :'+IntToStr(tabIndex));
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.FormCreate(Sender: TObject);
var xrayroom:string;
begin
  XrayRoomCDS.Data := hosxp_getdataset('select * from xray_room');
  xrayroom:= GetUserVariable('THOSxPCheckupCheckLabXrayOrderListForm:'+cxLookupComboBox1.Name);
  if xrayroom<>'' then
  cxLookupComboBox1.EditValue:=xrayroom;

end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.FormShow(Sender: TObject);
begin

  SiMain.LogSeparator;
  SiMain.LogDebug('VN = '+FVN);
  SiMain.LogDebug('HN = '+FHN);
  SiMain.LogDebug('FCkupOvstID = '+IntToStr(FCkupOvstID));
  SiMain.LogDebug('FProgramICODE = '+FProgramICODE);
  SiMain.LogDebug('Stamp = '+Stamp);


 DoHideWaitingDialog;
 DoHideProgressDialog;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SaveButtonClick(
  Sender: TObject);
  var cutprice, xprice : Double;
      xGuid, xGuidProg, labForm, ptt, xrayList,xProgID,ckup_prog_use_paidst,paidst : string;
      splitDetail, FormSplit : boolean;
      labItemsCodeList,labDetailIdList,tsCode : TStringList;
      i,xcountpk,j : integer;
      tc : TClientDataSet;
   procedure setPaidst(hosGuid,paidst:string);
  var tc : TClientDataSet;
  begin
     SiMain.LogDebug('setPaidst:'+hosGuid);


     tc := TClientDataSet.Create(nil);
     tc.Data := HOSxP_GetDataSet('select * from opitemrece where hos_guid = '''+
       hosGuid+''' ') ;
     if tc.RecordCount >0 then
     begin
         tc.Edit;
         tc.FieldByName('paidst').AsString := paidst;
         tc.Post;

         if tc.ChangeCount > 0 then
         begin
            HOSxP_UpdateDelta_log(tc,'select * from opitemrece where hos_guid = '''+
           hosGuid+''' ','','','');
           tc.MergeChangeLog;
         end;
     end;

     tc.Free;
  end;
  procedure setPaidstOPI(hosGuid, xPttype:string);
  var tc : TClientDataSet;
  begin
     tc := TClientDataSet.Create(nil);
     tc.Data := HOSxP_GetDataSet('select * from opitemrece where hos_guid = '''+
       hosGuid+''' ') ;
     if tc.RecordCount >0 then
     begin
         tc.Edit;
         tc.FieldByName('paidst').AsString := vartostr(
           getsqldata('select paidst from pttype where pttype = '''+xPttype+''' '));
         tc.Post;
     end;
     if tc.ChangeCount > 0 then
     begin
        HOSxP_UpdateDelta_log(tc,'select * from opitemrece where hos_guid = '''+
       xguid+''' ','','','');
       tc.MergeChangeLog;
     end;
     tc.Free;
  end;
begin
  SaveButton.Enabled := false;
  DoShowWaitingDialog;
  Application.ProcessMessages;

  labItemsCodeList := TStringList.Create;
  labDetailIdList := TStringList.Create;
  tsCode := TStringList.Create;
  cutprice := 0;

  LabCDS.DisableControls;
  LabCDS.Filtered := true;
  LabCDS.Filtered := false;


   FormSplit :=  getsqldata('select ckup_split_lab_form from ckup_prog '+
        ' where ckup_prog_icode = '''+FProgramICODE+''' and ckup_prog_active = ''Y'' ') = 'Y';

        SiMain.LogColored(clRed,'FProgramICODE ++ >'+vartostr(FProgramICODE)); //
   splitDetail :=  vartostr(getsqldata('select ckup_split_detail from ckup_prog '+            //
        ' where ckup_prog_icode = '''+FProgramICODE+''' and ckup_prog_active = ''Y'' ')) = 'Y';

   xProgID :=  vartostr(getsqldata('select ckup_prog_id from ckup_prog '+            //  2018.9.11 fix xary_order_number
        ' where ckup_prog_icode = '''+FProgramICODE+''' and ckup_prog_active = ''Y'' '));
        SiMain.LogDebug('xProgID = '+xProgID);

   ptt := vartostr(getsqldata('select pttype from ovst '+
                      ' where vn = '''+fvn+''' ')) ;

   ckup_prog_use_paidst:=GetSQLStringData('select ckup_prog_use_paidst from ckup_prog where ckup_prog_id='+xProgID);
   SiMain.LogDebug('ckup_prog_use_paidst:'+ckup_prog_use_paidst);

   paidst:= GetSQLStringData('select paidst from ckup_prog '+
         ' where ckup_prog_id = '+xProgID);

   SiMain.LogDebug('ckup_prog>> paidst:'+paidst);

   if not splitDetail then
   begin
      SiMain.LogColored(clRed,'...if not splitDetail then...'); //
      xGuidProg := GetNewGuid;
           SiMain.LogColored(clRed,'xGuidProg ===>'+vartostr(xGuidProg)); //
      if FCutPricePackage then
      begin

         cutprice :=  getPriceByDoctorType(FVN,FProgramICODE)-cutprice ;
         CheckServiceOPDGuid(xGuidProg,FVN,FProgramICODE,1,cutprice,'');

         if ckup_prog_use_paidst = 'Y' then
          setPaidst(xGuidProg,paidst)
         else
         setPaidstOPI(xGuidProg,vartostr(getsqldata('select pttype from ovst '+
         ' where vn = '''+fvn+''' ')));

      end else
      begin


         xprice :=  getPriceByDoctorType(FVN,FProgramICODE);
         CheckServiceOPDGuid(xGuidProg,FVN,FProgramICODE,1,xprice,'');

        if ckup_prog_use_paidst = 'Y' then
          setPaidst(xGuidProg,paidst)
         else
         setPaidstOPI(xGuidProg,vartostr(getsqldata('select pttype from ovst '+
         ' where vn = '''+fvn+''' ')));
        // ShowMessage('xxxx');
      end;
   end ;
   xGuid := '';
   cutprice := 0;
   xraylist := '';
   i := 0;

   LabCDS.First;
   while not LabCDS.Eof do
   begin

             SiMain.LogDebug('LabCDS loop'); //
//        SiMain.LogColored(clRed,'...while not LabCDS.Eof do...'); //
      if LabCDS.FieldByName('chk').AsString = 'Y' then
      begin

           SiMain.LogDebug('ckup_prog_detail_type_id:'+LabCDS.FieldByName('ckup_prog_detail_type_id').AsString); //
        if LabCDS.FieldByName('ckup_prog_detail_type_id').AsInteger in [2,3] then
        begin
          simain.LogWarning('LabCDS loop: ckup_prog_detail_items_code :'+LabCDS.FieldByName('ckup_prog_detail_items_code').AsString);
          simain.LogWarning('LabCDS loop: ckup_prog_detail_id :'+LabCDS.FieldByName('ckup_prog_detail_id').AsString);

          labItemsCodeList.Add(LabCDS.FieldByName('ckup_prog_detail_items_code').AsString);
          labDetailIdList.Add(LabCDS.FieldByName('ckup_prog_detail_id').AsString);
          tsCode.Add(QuotedStr(LabCDS.FieldByName('nondrug_icode').AsString));
          inc(i);

        end
        else if LabCDS.FieldByName('ckup_prog_detail_type_id').AsInteger = 4 then
        begin
           simain.LogWarning('Checkup xray :'+
            LabCDS.FieldByName('ckup_prog_detail_items_code').AsString);
            tsCode.Add(QuotedStr(LabCDS.FieldByName('nondrug_icode').AsString));
            inc(i);
          if splitDetail then    ///*
          begin
            SiMain.LogDebug('LabCDS splitDetail'); //

            Fxrayroom:= vartostrdef(cxLookupComboBox1.EditValue,'');
            FDMUxrayroom:=Fxrayroom;

            xGuid :=  XrayRequest(FVN,FHN,
               LabCDS.FieldByName('nondrug_icode').AsString,
               '',LabCDS.FieldByName('ckup_prog_detail_items_code').AsInteger);

            SiMain.LogDebug('xGuid'+xGuid); //

            SiMain.LogDebug('LabCDS splitDetail');

            if getsqldata('select ckup_receive_charge from ckup_prog '+
                ' where ckup_prog_icode = "'+FProgramICODE+'"') <> 'Y' then
            begin
                xprice :=  getPriceByDoctorType(FVN,
                    LabCDS.FieldByName('nondrug_icode').AsString);
                CheckServiceOPDGuid(xguid,FVN,
                LabCDS.FieldByName('nondrug_icode').AsString,1,xprice,'');

                 if ckup_prog_use_paidst = 'Y' then
                   setPaidst(xGuid,paidst)
                else
                    setPaidstOPI(xGuid,ptt);

                 if xrayList = '' then
                   xrayList := '"'+xGuid+'"'
                 else xrayList := xrayList+',"'+xGuid+'"';

            end else
                begin    //for ckup_receive_charge = N
                   if xrayList = '' then
                   xrayList := xGuid
                  else xrayList := xrayList+','+xGuid;
                end;

//            SiMain.LogColored(clRed,'01..'+xrayList); //


          end else
          begin
              SiMain.LogDebug('No splitDetail');
//           SiMain.LogColored(clRed,'No splitDetail....'); //
           Fxrayroom:=vartostrdef(cxLookupComboBox1.EditValue,'');
           FDMUxrayroom:=Fxrayroom;
           xGuid:= XrayRequest(FVN,FHN,                        //*
               LabCDS.FieldByName('nondrug_icode').AsString,'',
               LabCDS.FieldByName('ckup_prog_detail_items_code').AsInteger);
//             SiMain.LogColored(clRed,'xGuid NOT splitDetail ==> '+xGuid); //  NOTsplitDetail
           if xrayList = '' then
              xrayList := '"'+xGuid+'"'
            else xrayList := xrayList+',"'+xGuid+'"';
//            SiMain.LogColored(clRed,'02..'+xrayList); //  NOTsplitDetail
          end;
        end;

        if splitDetail then
        begin

          if not (LabCDS.FieldByName('ckup_prog_detail_type_id').AsInteger in [2,3,4]) then
          begin

                 SiMain.LogDebug('splitDetail >>>>>>>>> [2,3,4])');
            xguid := GetNewGuid;
            xprice :=  getPriceByDoctorType(FVN,LabCDS.FieldByName('nondrug_icode').AsString);
            CheckServiceOPDGuid(xguid,FVN,
              LabCDS.FieldByName('nondrug_icode').AsString,1,xprice,'');
             SiMain.LogDebug('CheckServiceOPDGuid:'+LabCDS.FieldByName('nondrug_icode').AsString);
                if ckup_prog_use_paidst = 'Y' then
               setPaidst(xGuid,paidst)
               else
                setPaidstOPI(xGuid,ptt);
          end;
        end;

      end
      else begin
         cutprice := cutprice+
           LabCDS.FieldByName('ckup_prog_detail_price').AsFloat;

      end;

    Application.ProcessMessages;
    LabCDS.Next;
   end;

       SiMain.LogDebug('nondrug_icode = '+tsCode.CommaText);
       SiMain.LogDebug('LabDetailIdList = '+labDetailIdList.CommaText);

   if not FormSplit then
     if labItemsCodeList.Count > 0 then
       OrderLabSelectItemsThread(FVN,FHN,
        'CHECKUP', FProgramICODE,labItemsCodeList.CommaText,labDetailIdList.CommaText);

   if FormSplit then
     if labItemsCodeList.Count > 0 then
       OrderLabSplitThread(FVN,FHN,progid,FCkupOvstID,labItemsCodeList.CommaText,labDetailIdList.CommaText);

   if not splitDetail then
   begin
     if FCutPricePackage then
      begin
         cutprice :=  getPriceByDoctorType(FVN,FProgramICODE)-cutprice ;
        SiMain.LogColored(clRed,'cutprice ==> '+VarToStr(cutprice));

         if cutprice < 0 then
            cutprice := 0;
         CheckServiceOPDGuid(xGuidProg,FVN,FProgramICODE,1,cutprice,'');

         if ckup_prog_use_paidst = 'Y' then
          setPaidst(xGuidProg,paidst)
               else
         setPaidstOPI(xGuidProg,vartostr(getsqldata('select pttype from ovst '+
         ' where vn = '''+fvn+''' ')));
      end else
      begin

      end;
   end;

   LabCDS.EnableControls;
//   SiMain.LogColored(clRed,'NO Get XN .................................................'); //
//   SiMain.LogColored(clRed,'1..'+xrayList);

   try
     tc := TClientDataSet.Create(nil);        //  2018.9.11 fix xary_order_number
      if FckupOvstID > 0 then
      begin
       tc.Data := HOSxP_GetDataSet('select * from ckup_ovst '+
        ' where vn = '''+fvn+''' '+
        ' and ckup_prog_id = '''+
        xProgID+''' '+
        ' and ckup_ovst_id = '+IntToStr(FckupOvstID));
      end else
      begin
       tc.Data := HOSxP_GetDataSet('select * from ckup_ovst '+
        ' where vn = '''+fvn+''' '+
        ' and ckup_prog_id = '''+
        xProgID+''' ');
      end;

      if tc.RecordCount > 0 then       //  2018.9.11 fix xary_order_number
      begin
         tc.Edit;
         tc.FieldByName('xray_order_number').AsVariant :=
           getsqldata('select xray_order_number from xray_head '+
           ' where vn = '''+fvn+''' '+
           ' order by order_date_time ');
         tc.post;
      end;

      if tc.ChangeCount > 0 then         //  2018.9.11 fix xary_order_number
      begin
         hosxp_updatedelta_log(tc,'select * from ckup_ovst '+
          ' where vn = '''+fvn+''' ','','','');
        tc.MergeChangeLog;
      end;

      if not (xrayList = '') then
    begin
//    SiMain.LogColored(clGreen,'Get XN .................................................');  //
//    SiMain.LogColored(clRed,'2..'+xrayList);

            //คิดเงินเมื่อสั่ง
       if getsqldata('select ckup_receive_charge from ckup_prog '+
                ' where ckup_prog_icode = "'+FProgramICODE+'"') <> 'Y' then
                begin
                  xrayList := GetSQLCommaListText('select xn from xray_report '+
                              ' where opitemrece_guid in ('+xrayList+') ');
                end;

//      SiMain.LogColored(clRed,'GetSQLCommaListText xrayList ==> '+xrayList);

//      if xrayList ='' then   //คิดเงินเมื่อรับ *รอแก้
//       xrayList := vartostr(GetSQLdata('select xn from xray_report '+
//      ' where vn in ('''+fvn+''') and clinical_information = ''CheckUp'' '));

//      SiMain.LogColored(clRed,'..==..'+xrayList);
      if not (xrayList = '') then
         RawExecuteSQL_RS('update ckup_ovst set xray_xn_list = '''+xrayList+''' '+
          ' where ckup_ovst_id = '''+IntToStr(FCkupOvstID)+''' ');
    end;


   except on E: Exception do  SiMain.LogError('ERROR xray_xn_list ====> : '+e.Message);
   end;                                  //

   if splitDetail then  //2018.08.14
   begin

      if getsqldata('select ckup_receive_charge from ckup_prog '+
        ' where ckup_prog_id = ''' + FProgramICODE + ''' ') <> 'Y' then
      begin
           //*
      end else
      begin
          if tsCode.CommaText <> '' then
         begin
            j := 0;
           repeat   //2018.7.5
            Application.ProcessMessages;
            xcountpk:=0;
    //        inc(j);
            xcountpk:= getsqldata('select count(hos_guid) from	opitemrece where vn = '''+fvn+''' and icode in ('+tsCode.CommaText+') ');
            simain.LogWarning('----- REPEAT w8 opitemrece in okBtn ----- '+IntToStr(i)+' xcountpk= '+IntToStr(xcountpk));
          until (i <= xcountpk);

         end;

      end;
   end;


      tc := TClientDataSet.Create(nil);
      try
        SiMain.LogDebug('tsCode.CommaText:'+tsCode.CommaText);
        tc.Data:=HOSxP_GetDataSet('select * from	opitemrece where vn = '''+fvn+''' and  icode like ''3%''');
         SiMain.LogDebug('opitemrece.RecordCount:'+IntToStr(tc.RecordCount));
        if tc.RecordCount>0 then
        begin
         //
            while not tc.Eof  do
            begin
              HOSxP_GetDataSet('update opitemrece set income='''+getsqldata('select income from nondrugitems where icode='''+tc.FieldByName('icode').AsString +'''')+''''+
              ' where vn =''' + fvn + ''' and icode =''' +  tc.FieldByName('icode').AsString + ''' ');
              simain.LogDebug('Update income income:'+tc.FieldByName('icode').AsString);
              //                 tc.FieldByName('icode').AsString + ''' ');
//              tc.Edit;
//              simain.LogDebug('Update income income:'+tc.FieldByName('icode').AsString);
//              tc.FieldByName('income').AsString :=  VarToStr('select income from nondrugitems where icode='''+tc.FieldByName('icode').AsString +'''');
//
//              tc.post;
//               if tc.ChangeCount > 0 then
//               begin
//               hosxp_updatedelta(tc.Delta, 'select * from opitemrece ' +
//               ' where vn =''' + fvn + ''' and icode =''' +
//                 tc.FieldByName('icode').AsString + ''' ');
//                 simain.LogDebug('Update income done.');
//               end;
            tc.Next;
            Application.ProcessMessages;
            end;
        end;

      finally
       tc.Free;
      end;


   DoHideWaitingDialog;

   labItemsCodeList.Free;
   Close;
   ModalResult := mrOk;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SetCkupOvstID(
  const Value: integer);
begin
  FCkupOvstID := Value;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SetProgramICODE(
  const Value: string);
var str, servIDList : string;
 x : integer;
begin
  SafeLoadPackage('HOSxPMedicationOrderPackage.bpl');
  FEndOpenVisit := tmpUpdateProgress;

  FProgramICODE := Value;
  TabService.TabVisible := false;

  Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 1');

  str := '1';
  if FCheckLab then
  begin
    str := str+',2,3';
  end;

  if FCheckXRay then
  begin
    str := str+',4';
  end;

  if getsqldata('select ckup_check_order from ckup_prog '+
  ' where ckup_prog_icode = ''' + FProgramICODE + ''' '+
  ' and ckup_prog_active = ''Y'' ') = 'Y' then
  begin
     str := '1,2,3,4';
     TabService.TabVisible := true;
  end;

  DoShowProgressDialog('รอสักครู่...','');

    Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 2');

  progid := StrToIntDef(getsqldata('select ckup_prog_id from ckup_prog '+
  ' where ckup_prog_icode = '''+FProgramICODE+'''  and ckup_prog_active = ''Y'' '),0);

  if progid = 0 then
  begin
     MessageDlg('ไม่พบ Package ',mtWarning,[mbok],0);
     abort;
  end;
      Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 3');
  servIDList := GetSQLSubQueryData('select ckup_service_id from ckup_prog_service '+
  ' where ckup_prog_id ='''+IntToStr(progid)+''' ');

   LabCDS.data := hosxp_getdataset('select distinct d.nondrug_icode nicode, d.*,'+
  '  p.ckup_split_detail, p.ckup_split_lab_form '+
  ' ,l.name nd_name, cast(''Y'' as char(1)) chk '+
  ' from ckup_prog p ' +
  ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  ' inner join nondrugitems l on d.nondrug_icode = l.icode  '+
  ' where trim(p.ckup_prog_icode) = ''' + FProgramICODE + ''' '+
  ' and d.ckup_prog_detail_type_id in (1) '+
  ' and l.istatus = ''Y'' '+
  ' and p.ckup_prog_id = '''+IntToStr(progid)+''' '+
  ' and d.ckup_service_id in ('+servidLIst+') '+
  ' and p.ckup_prog_active = ''Y''  '+
  ' order by d.ckup_prog_detail_type_id,' +
  ' d.ckup_prog_detail_items_code desc ');

      Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 3');

  XrayCDS.Data := HOSxP_GetDataSet('select  d.nondrug_icode nicode, d.*, '+
  ' p.ckup_split_detail, p.ckup_split_lab_form, '+
  ' i.lab_items_name nd_name, cast(''Y'' as char(1)) chk '+
  ' from ckup_prog p '+
  ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  ' left join lab_items i on d.ckup_prog_detail_items_code = i.lab_items_code '+
  ' where trim(p.ckup_prog_icode) = ''' + FProgramICODE + ''' '+
  ' and d.ckup_prog_detail_type_id in (2) '+
  ' and (i.active_status = ''Y'' or i.active_status is null) '+
  ' and p.ckup_prog_id = '''+IntToStr(progid)+''' '+
  ' and d.ckup_service_id in ('+servidLIst+') '+
  ' and p.ckup_prog_active = ''Y''  '+
  ' order by d.ckup_prog_detail_type_id,' +
  ' d.ckup_prog_detail_items_code desc ');

      Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 4');
try
  if XrayCDS.Active and (XrayCDS.RecordCount > 0) then
  begin
    if LabCDS.Active then
      LabCDS.AppendData(XrayCDS.Data, True)
    else
      simain.LogError('LabCDS is not active.');
  end
  else
    simain.LogError('XrayCDS is not active or has no records.');
except
  on E: Exception do
    simain.LogError('Error occurred: ' + E.Message);
end;



   XrayCDS.Data := HOSxP_GetDataSet('select  d.nondrug_icode nicode, d.*,'+
  ' p.ckup_split_detail, p.ckup_split_lab_form, '+
  ' i.lab_items_sub_group_name nd_name, cast(''Y'' as char(1)) chk  '+

  ' from ckup_prog p '+
  ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  ' left join lab_items_sub_group i on d.ckup_prog_detail_items_code = i.lab_items_sub_group_code '+
  ' where trim(p.ckup_prog_icode) = ''' + FProgramICODE + ''' '+
  ' and d.ckup_prog_detail_type_id in (3) '+
//  ' and i.active_status = ''Y'' '+
  ' and p.ckup_prog_id = '''+IntToStr(progid)+''' '+
  ' and d.ckup_service_id in ('+servidLIst+') '+
  ' and p.ckup_prog_active = ''Y''  '+
  ' order by d.ckup_prog_detail_type_id,' +
  ' d.ckup_prog_detail_items_code desc ');
         Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 5');
try
  if XrayCDS.Active and (XrayCDS.RecordCount > 0) then
  begin
    if LabCDS.Active then
      LabCDS.AppendData(XrayCDS.Data, True)
    else
      simain.LogError('LabCDS is not active.');
  end
  else
    simain.LogError('XrayCDS is not active or has no records.');
except
  on E: Exception do
    simain.LogError('Error occurred: ' + E.Message);
end;

   XrayCDS.Data := HOSxP_GetDataSet('select  d.nondrug_icode nicode, d.*,'+
  ' p.ckup_split_detail, p.ckup_split_lab_form, '+
  ' i.xray_items_name nd_name, cast(''Y'' as char(1)) chk  '+
  ' from ckup_prog p '+
  ' inner join ckup_prog_detail d on p.ckup_prog_id = d.ckup_prog_id '+
  ' left join xray_items i on d.ckup_prog_detail_items_code = i.xray_items_code '+
  ' where trim(p.ckup_prog_icode) = ''' + FProgramICODE + ''' '+
  ' and d.ckup_prog_detail_type_id in (4) '+
  ' and (i.active_status = ''Y'' or i.active_status is null ) '+
  ' and p.ckup_prog_id = '''+IntToStr(progid)+''' '+
  ' and d.ckup_service_id in ('+servidLIst+') '+
  ' and p.ckup_prog_active = ''Y''  '+
  ' order by d.ckup_prog_detail_type_id,' +
  ' d.ckup_prog_detail_items_code desc ');
           Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 6');
try
  if XrayCDS.Active and (XrayCDS.RecordCount > 0) then
  begin
    if LabCDS.Active then
      LabCDS.AppendData(XrayCDS.Data, True)
    else
      simain.LogError('LabCDS is not active.');
  end
  else
    simain.LogError('XrayCDS is not active or has no records.');
except
  on E: Exception do
    simain.LogError('Error occurred: ' + E.Message);
end;

  DoHideProgressDialog;

  cxPageControl1.ActivePageIndex := 2;
   filter(0);
  if  LabCDS.RecordCount = 0 then
  begin
    filter(1);
    if LabCDS.RecordCount = 0 then
      filter(2);
    if LabCDS.RecordCount = 0 then
       SaveButton.Click;
  end;
             Simain.LogDebug('THOSxPCheckupCheckLabXrayOrderListForm 7');
  TabLab.tabVisible := FCheckLab or TabService.TabVisible;
  TabXray.TabVisible := FCheckXRay or TabService.TabVisible;
  cxPageControl1.ActivePageIndex := 0;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SetStamp(const Value: string);
begin
  FStamp := Value;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.SetVN(const Value: string);
begin
  FVN := Value;
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.TabLabShow(Sender: TObject);
begin
 filter(0);
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.TabServiceShow(
  Sender: TObject);
begin
  filter(2);
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.TabXrayShow(Sender: TObject);
begin
  filter(1);
end;

procedure THOSxPCheckupCheckLabXrayOrderListForm.tmpUpdateProgress(
  tmpBoo: boolean; tmpStr: string);
begin

end;
initialization
THOSxPCheckupCheckLabXrayOrderListForm.classname;
end.
