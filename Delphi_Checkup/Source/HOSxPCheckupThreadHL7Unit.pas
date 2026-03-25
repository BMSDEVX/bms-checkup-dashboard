unit HOSxPCheckupThreadHL7Unit;

interface
 uses
  Windows, Messages, SysUtils, Classes, Dialogs, DB,
  InvokeRegistry, Forms, Controls,DBAccess, MyAccess,
  cxListView, DBClient, Provider, Variants, siauto,
  diHL723, diHL7DT23,diUtil, HOSxPBaseThreadUnit;

type
  ThreadCheckupExportHL7 = class(THOSxPBaseThread)
    private
    fMainCDS : TClientDataSet;
    fStopThread: Boolean;
    fCDSData: Olevariant;
    fEventFinishThread: TNotifyEvent;
      procedure HL7_MSH(xMSG:TdiMSH_23; xPrevisitID : integer; xDatetime : TDateTime);
      procedure HL7_PID(xMSG:TdiPID_23; xHN : string; xCompID : integer; xAnonymous : Boolean);
      procedure HL7_NTE(xMSG:TdiNTE_23; xOrderNote : string);
      procedure HL7_PV1(xMSG:TdiPV1_23; xPrevisitID : integer);
      procedure HL7_ORC(xMSG:TdiORC_23; xPrevisitID : integer);
      procedure HL7_OBR(xMSG:TdiOBR_23; ORBNum, xPrevisitID : integer; xItemLinkCode : string; xDetailTypeID : integer);
      procedure HL7_OBX(xMSG:TdiORU_R01_23; xLON,xType,xLIC : string; xNumber : Integer);
      procedure HL7_OBR_VitalSign(xMSG:TdiORM_O01_23; xOrderNum, xPrevisitID : integer);
      procedure HL7_OBR_Special(xMSG:TdiORM_O01_23; xOrderNum, xPrevisitID : integer; xItemLinkCode, xLinkName : string);

      procedure HL7_EVN(xMSG:TdiEVN_23; xEvent,xdatetime : string);
      procedure HL7_OBR_BloodGroup(xMSG:TdiORM_O01_23;  xOrderNum, xPrevisitID : integer );
      function GenHL7_Package(xPreVisitID,xCompId : integer): string;
    protected
      procedure Execute; override;
    public
      property StopThread : Boolean read fStopThread write fStopThread;
      property CDSData : Olevariant read fCDSData write fCDSData;
      property EventFinishThread : TNotifyEvent read fEventFinishThread write fEventFinishThread;

   end;


implementation

{ ThreadCheckupHL7 }

procedure ThreadCheckupExportHL7.Execute;
var expHL7 : TStringList;
 fMobLinkCDS : TClientDataSet;
 xcompID : integer;
 xStream : TMemoryStream;
begin
//  inherited;

 try
  InitConnection;
  fMainCDS := TClientDataSet.Create(nil);
  fMobLinkCDS := TClientDataSet.Create(nil);
  expHL7 := TStringList.Create;
  xStream := TMemoryStream.Create;

  fMainCDS.Data := fCDSData;
  simain.LogWarning('Checkup HL7 Generate: '+IntToStr(fMainCDS.RecordCount));
  fMainCDS.First;
  while not fMainCDS.Eof do
  begin
   fMobLinkCDS.Data := HOSxP_GetDataset('select * from ckup_mobile_link_list '+
   ' where ckup_mobile_link_list_id = '''+fMainCDS.FieldByName('ckup_mobile_link_list_id').AsString+''' '+
   ' and link_success = ''Y'' ');

//    if FileExists(ExtractFilePath(paramstr(0))+'ckup_tmp_hl7.hl7') then
//      DeleteFile(ExtractFilePath(paramstr(0))+'ckup_tmp_hl7.hl7');

   try
     xcompID := getsqldata('select ckup_comp_id from ckup_patient_comp '+
      ' where ckup_patient_comp_id = '''+fMainCDS.FieldByName('ckup_patient_comp_id').AsString+''' ');
   except
     xcompID := 0;
   end;

   xStream.Clear;
   if fMainCDS.FieldByName('ckup_pre_visit_id').AsInteger > 0 then
   begin
     try
      expHL7.Text := EscapedHexToStr(GenHL7_Package(fMainCDS.FieldByName('ckup_pre_visit_id').AsInteger,
        xcompID));

       SiMain.LogWarning('expHL7.Text [EscapedHexToStr] ==> '+VarToStr(expHL7.Text));
  //    expHL7.SaveToFile(ExtractFilePath(paramstr(0))+'ckup_tmp_hl7.hl7');
        expHL7.SaveToStream(xStream);
     except on e:Exception do
      begin
       SiMain.LogFatal('Checkup GenHL7 Error :'+e.Message);
      end;
     end;

     if fMobLinkCDS.RecordCount > 0 then
     begin
       fMobLinkCDS.Edit;
  //     TBlobField(fMobLinkCDS.FieldByName('send_hl7_file')).LoadFromFile(ExtractFilePath(paramstr(0))+'ckup_tmp_hl7.hl7');
       TBlobField(fMobLinkCDS.FieldByName('send_hl7_file')).LoadFromStream(xStream);
       fMobLinkCDS.FieldByName('transfer_track').AsString := 'NEW';
       fMobLinkCDS.FieldByName('transfer_action').AsString := 'BMS';

       fMobLinkCDS.Post;
       if fMobLinkCDS.ChangeCount > 0 then
       begin
          HOSxP_UpdateDelta(fMobLinkCDS.Delta,'select * from ckup_mobile_link_list '+
         ' where ckup_mobile_link_list_id = '''+fMainCDS.FieldByName('ckup_mobile_link_list_id').AsString+''' ')
       end;
     end;
   end;
    fMainCDS.Next;
  end;

  Synchronize(procedure begin
    if Assigned(fEventFinishThread) then
       fEventFinishThread(fMainCDS);
  end);
 finally
  expHL7.Free;
  fMobLinkCDS.Free;
  fMainCDS.Free;
  DestroyConnection;
 end;
end;
  var xx : string;
function ThreadCheckupExportHL7.GenHL7_Package(xPreVisitID,xCompId: integer) : string;
var progID : integer;
   pretc, progtc : TClientDataSet;
   fMSG : TdiORM_O01_23;
   fOBXvalue : TdiST_23;
   OBRidx, OBXidx : integer;
   BGroup, NoSendServ : string;
begin
  try
   pretc := TClientDataSet.Create(nil);
   progtc := TClientDataSet.Create(nil);

   pretc.Data := HOSxP_GetDataset('select * from ckup_pre_visit '+
   ' where ckup_pre_visit_id = '''+IntToStr(xPreVisitID)+''' ');
   progID := pretc.FieldByName('ckup_pre_visit_prog_id').AsInteger;

   NoSendServ := GetSQLSubQueryData('select ckup_service_id from ckup_prog_service '+
   ' where ckup_mobile_link = ''N'' '+
   ' and ckup_prog_id ='+IntToStr(progID));

   fMSG := TdiORM_O01_23.Create;
   HL7_MSH(fMSG.MSH,xPreVisitID,pretc.FieldByName('ckup_pre_visit_vstdate').AsDateTime
              +pretc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);
   HL7_PID(fMSG.PATIENT.PID,pretc.FieldByName('patient_hn').AsString,xCompId,false);
   HL7_PV1(fMSG.PATIENT.PATIENT_VISIT.PV1,xPreVisitID);
   HL7_ORC(fMSG.ORDER[fMSG.ORDERRepCount].ORC,xPreVisitID);
   HL7_OBR_VitalSign(fMSG,fMSG.ORDERRepCount,xPreVisitID);
   HL7_OBR_BloodGroup(fMSG,fMSG.ORDERRepCount,xPreVisitID);

   if getsqldata('select count(*) from ckup_prog_detail '+
   ' where ckup_prog_id = '''+IntToStr(progID)+''' '+
   ' and ckup_prog_detail_type_id = 4 ') > 0 then
   begin
     HL7_OBR_Special(fMSG,fMSG.ORDERRepCount,xPreVisitID,'LUNG','¼ÅµÃÇ¨»Í´');
   end;

   progtc.Data := HOSxP_GetDataset('select * from ckup_prog_detail '+
   ' where ckup_prog_id = '''+IntToStr(progID)+''' '+
   ' and ckup_service_id not in ('+NoSendServ+') '+
   ' order by ckup_prog_detail_type_id');

   progtc.First;
   while not progtc.Eof do
   begin
    OBRidx := fMSG.ORDERRepCount;
//    if progtc.FieldByName('ckup_prog_detail_type_id').AsInteger = 1 then
//        HL7_OBR(fMSG.ORDER[OBRidx].ORDER_DETAIL.OBR,OBRidx,xPreVisitID,
//        progtc.FieldByName('ckup_prog_detail_id').AsInteger,
//        progtc.FieldByName('ckup_prog_detail_type_id').AsInteger)
//    else
      HL7_OBR(fMSG.ORDER[OBRidx].ORDER_DETAIL.OBR,OBRidx,xPreVisitID,
        progtc.FieldByName('item_link_code').AsString,
        progtc.FieldByName('ckup_prog_detail_type_id').AsInteger);

    progtc.Next;
   end;

   result := fMSG.AsString;
      SiMain.LogWarning('result := fMSG.AsString ==> '+VarToStr(fMSG.AsString));

//   xx := fMSG.AsString;
//   Synchronize(procedure begin ShowMessage(xx) end);
//   fMSG.SaveToFile(ExtractFilePath(paramstr(0))+'ckup_tmp_hl7.hl7');
  finally
   pretc.Free;
   progtc.Free;
  end;
end;

procedure ThreadCheckupExportHL7.HL7_EVN(xMSG: TdiEVN_23; xEvent,
  xdatetime: string);
begin

end;

procedure ThreadCheckupExportHL7.HL7_MSH(xMSG: TdiMSH_23; xPrevisitID: Integer;
  xDatetime: TDateTime);
begin
  if fStopThread then Exit;
  try
    xMSG.SendingApplication.NamespaceID.AsString := 'HIS';
    xMSG.ReceivingApplication.NamespaceID.AsString := 'Mobile Checkup';
    xMSG.SendingFacility.NamespaceID.AsString := 'BMSHOSxP';
    xMSG.ReceivingFacility.NamespaceID.AsString := 'SUPREME';//_getLISCompanyName(GWCompanyID);
    xMSG.DateTimeofMessage.TimeOfAnEvent.AsString := FormatDateTime('yyyymmddhhnnss',xDatetime);
    xMSG.MessageType.MessageType.AsString := 'ORM';
    xMSG.MessageType.TriggerEvent.AsString := 'O01';
//    xMSG.MessageControlID.AsString := '';//_getmsgcontrol(xLon,'ex');
    xMSG.VersionID.AsString:= '2.3';
    xMSG.PrincipalLanguageofMessage.Identifier.AsString := ' '; //for full msh segment
  except on e : Exception do
//    _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_MSH Error => '+e.Message);
  end;
end;

procedure ThreadCheckupExportHL7.HL7_NTE(xMSG: TdiNTE_23; xOrderNote: string);
begin
  if fStopThread then Exit;
  try
    xMSG.SetIDNotesandComments.AsString := '1';
    xMSG.Comment[0].AsString:= xOrderNote;
  except on e : Exception do
//    _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_NTE Error => '+e.Message);
  end;
end;

procedure ThreadCheckupExportHL7.HL7_OBR(xMSG: TdiOBR_23; ORBNum,
   xPrevisitID : integer;
   xItemLinkCode : string; xDetailTypeID : integer);
  var tc,tc2 : TClientDataSet;
  qstr,department,specimen : string;
  xprogID : integer;
begin
  if StopThread then Exit;
  tc := TClientDataSet.Create(nil);
  tc2 := TClientDataSet.Create(nil);
  xprogID := GetSQLData('select ckup_pre_visit_prog_id from ckup_pre_visit '+
  ' where ckup_pre_visit_id = '''+IntToStr(xPrevisitID)+''' ');
  try
    try
//      qstr := '';
//      if xDetailTypeID = 1 then
         qstr := 'select d.item_link_code lic, n.name lin, n.price from ckup_prog_detail d '+
         ' left join nondrugitems n on d.nondrug_icode = n.icode '+
         ' where d.item_link_code = '''+xItemLinkCode+''' '+
         ' and d.ckup_prog_id = '''+IntToStr(xprogID)+''' ';
//      else if xDetailTypeID = 2 then qstr := 'select item_link_code lic, i.lab_items_name lin, i.service_price as price '+
//        ' from ckup_prog_detail d '+
//        ' left join lab_items on d.ckup_prog_detail_items_code = l.lab_items_code '+
//        ' where d.item_link_code = "'+IntToStr(xItemLinkCode)+'"'
//      else if xDetailTypeID = 3 then
//        qstr := 'select lisg.lab_items_sub_group_code lic,lisg.lab_items_sub_group_name lin,lisg.ecode,'
//        + ' lig.lab_items_group_name lgn,"" lsgc,"" lsgn, lisg.group_price as price '+
//          ' from lab_items_sub_group lisg '
//        + ' left outer join lab_items_group lig on lisg.lab_items_group_code = lig.lab_items_group_code'
//        + ' where lisg.lab_items_sub_group_code = "'+IntToStr(xItemLinkCode)+'"'
//      else if xDetailTypeID = 4 then
//        qstr := 'select xray_items_code lic, xray_items_name lin, service_price as price '+
//        ' from  xray_items  '+
//        ' where xray_items_code = "'+IntToStr(xItemLinkCode)+'"';

      tc2.Data := HOSxP_GetDataSet('select * from ckup_pre_visit '+
      ' where ckup_pre_visit_id = '''+IntToStr(xPrevisitID)+''' ');
      tc.Data := HOSxP_GetDataSet(qstr);
      if tc.RecordCount > 0 then
      begin
//        try
//          if tc2.FieldByName('department').AsString = 'IPD' then
//            department := getorderdepartment(tc2.FieldByName('department').AsString,
//              tc2.FieldByName('vn').AsString)
//          else department := _getorderdepartment(tc2.FieldByName('department').AsString,
//            tc2.FieldByName('order_department').AsString);
//
//          if xType = 'PROFILE' then specimen := _getspecimencodegroup(xLON,xLIC)
//          else if xType = 'ITEM' then specimen := _getspecimencode(xLON,xLIC);
//          except
//        end;

        xMSG.SetIDObservationRequest.AsString := IntToStr(ORBNum-1);
        xMSG.PlacerOrderNumber[0].EntityIdentifier.AsString := IntToStr(xPrevisitID);
        xMSG.FillerOrderNumber.EntityIdentifier.AsString := tc2.FieldByName('ckup_pre_visit_prog_id').AsString;
//        xMSG.UniversalServiceIdentifier.Identifier.AsString := tc.FieldByName('lic').AsString;
//        xMSG.UniversalServiceIdentifier.Text.AsString := tc.FieldByName('lin').AsString;
        xMSG.UniversalServiceIdentifier.Identifier.AsString := xItemLinkCode;
        xMSG.UniversalServiceIdentifier.Text.AsString := tc.FieldByName('lin').AsString;
        xMSG.UniversalServiceIdentifier.NameOfCodingSystem.AsString := ' ';//tc2.FieldByName('form_name').AsString;
        xMSG.UniversalServiceIdentifier.AlternateIdentifier.AsString := IntToStr(xDetailTypeID);
        xMSG.UniversalServiceIdentifier.AlternateText.AsString :=
                getsqldata('select ckup_prog_detail_type_name from ckup_prog_detail_type '+
                ' where ckup_prog_detail_type_id = '''+IntToStr(xDetailTypeID)+''' ');

//            xMSG.UniversalServiceIdentifier.NameOfAlternateCodingSystem.AsString :=
//                getsqldata('select ckup_prog_detail_type_name from ckup_prog_detail_type '+
//                ' where ckup_prog_detail_type_id = '''+IntToStr(xDetailTypeID)+''' ');

//        end;
//        xMSG.Priority.AsString := _getpriority(tc2.FieldByName('lab_priority_id').AsString);

        xMSG.RequestedDateTime.TimeOfAnEvent.AsString := FormatDateTime('yyyymmdd',tc2.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
            FormatDateTime('hhnnss',tc2.FieldByName('ckup_pre_visit_vsttime').AsDateTime);

//        xMSG.RelevantClinicalInformation.AsString := VarToStr(GetSQLData(
//          'select name from clinic where clinic = "'+tc2.FieldByName('clinic').AsString+'"'));

        xMSG.OrderingProvider[0].IDNumber.AsString := tc2.FieldByName('ckup_pre_visit_doctor').AsString;
        xMSG.OrderingProvider[0].FamilyName.AsString := VarToStr(GetSQLData(
          'select name from doctor where code = "'+tc2.FieldByName('ckup_pre_visit_doctor').AsString+'"'));

//        xMSG.PlacerField1.AsString  := department;
//        if ChangeAndToHat and (specimen <> '') then
//          xMSG.SpecimenSource.SpecimenSourceNameOrCode.Identifier.AsString := specimen+'^'+
//            VarToStr(GetSQLData('select specimen_name from lab_specimen_items where ecode = "' + specimen + '"'))
//        else
//        begin
//          xMSG.SpecimenSource.SpecimenSourceNameOrCode.Identifier.AsString := specimen;
//          if specimen <> '' then
//            xMSG.SpecimenSource.SpecimenSourceNameOrCode.Text.AsString :=
//              VarToStr(GetSQLData('select specimen_name from lab_specimen_items where ecode = "' + specimen + '"'));
//        end;
//        xMSG.SpecimenSource.SpecimenSourceNameOrCode.Text.AsString :=
//          VarToStr(xHOSxP_GetSQLData('select specimen_name from lab_specimen_items where ecode = "' + specimen + '"'));

//        if UseSendPrice then
        xMSG.ChargeToPractice.DollarAmount.Quantity.AsString := tc.FieldByName('price').AsString;

        xMSG.EscortRequired.AsString := ' ';   //for full obr segment
       //else _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_OBR not found data LON['+xLON+'] Type['+xType+'] LIC['+xLIC+']');
    end;
    finally
      tc.Free;
      tc2.Free;
    end;
  except on e : Exception do
      simain.LogFatal('Checkup HL7 Error:ORB:'+e.Message);
//    _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_OBR Error => '+e.Message);
  end;
end;

procedure ThreadCheckupExportHL7.HL7_OBR_BloodGroup(xMSG:TdiORM_O01_23; xOrderNum,
  xPrevisitID: integer);
  var OBXidx, progID : integer;
  BGroup : string;
  pretc : TClientDataSet;
begin
   pretc := TClientDataSet.Create(nil);
 try
   pretc.Data := HOSxP_GetDataset('select * from ckup_pre_visit '+
   ' where ckup_pre_visit_id = '''+IntToStr(xPrevisitID)+''' ');
   progID := pretc.FieldByName('ckup_pre_visit_prog_id').AsInteger;

   with xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBR do
   begin
     SetIDObservationRequest.AsString
        := '1';
     PlacerOrderNumber[0].EntityIdentifier.AsString
            := IntToStr(xPrevisitID);
     FillerOrderNumber.EntityIdentifier.AsString
            := IntToStr(progID);
     UniversalServiceIdentifier.Identifier.AsString
            := 'BG';
     UniversalServiceIdentifier.Text.AsString
            := 'Blood Group';
  //      UniversalServiceIdentifier.NameOfCodingSystem.AsString
  //          := ' ';
  //      UniversalServiceIdentifier.AlternateIdentifier.AsString
  //          := '0';
  //      UniversalServiceIdentifier.AlternateText.AsString
  //          := 'Blood Group';

     RequestedDateTime.TimeOfAnEvent.AsString
            := FormatDateTime('yyyymmdd',pretc.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
            FormatDateTime('hhnnss',pretc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);

     OrderingProvider[0].IDNumber.AsString
            := pretc.FieldByName('ckup_pre_visit_doctor').AsString;
     OrderingProvider[0].FamilyName.AsString
            := VarToStr(GetSQLData(
          'select name from doctor where code = "'+pretc.FieldByName('ckup_pre_visit_doctor').AsString+'"'));

    //    ChargeToPractice.DollarAmount.Quantity.AsString
    //        := tc.FieldByName('price').AsString;

     EscortRequired.AsString := ' ';
   end;

    OBXidx := xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATIONRepCount;
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.SetIDOBX.AsString := '1';
    try
      BGroup := VarToStr(GetSQLData('select concat(bloodgrp,bloodgroup_rh) as bgrp from patient '+
          ' where hn = '''+pretc.FieldByName('patient_hn').AsString+''' '));
    except on e:Exception do
      simain.LogFatal('Checkup HL7:Bloodgroup '+e.Message);
    end;

    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ValueType.AsString := 'NM';

    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.Identifier.AsString := '890-4';
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.Text.AsString := 'Blood Group';
//     xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.NameOfAlternateCodingSystem
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationSubID.AsString :=  BGroup;
//    TdiST_23(xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationValue[0]).AsString :=  BGroup;
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.Units.Identifier.AsString := '-';
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservResultStatus.AsString := 'F';
    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ResponsibleObserver.IDNumber.AsString := ' '; //for full obx segment

 finally
  pretc.Free;
 end;

end;

procedure ThreadCheckupExportHL7.HL7_OBR_Special(xMSG: TdiORM_O01_23;
  xOrderNum, xPrevisitID: integer; xItemLinkCode, xLinkName: string);
var OBXidx, progID : integer;
  BGroup : string;
  pretc : TClientDataSet;
begin
   pretc := TClientDataSet.Create(nil);
 try
   pretc.Data := HOSxP_GetDataset('select * from ckup_pre_visit '+
   ' where ckup_pre_visit_id = '''+IntToStr(xPrevisitID)+''' ');
   progID := pretc.FieldByName('ckup_pre_visit_prog_id').AsInteger;

   with xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBR do
   begin
     SetIDObservationRequest.AsString
        := '0';
     PlacerOrderNumber[0].EntityIdentifier.AsString
            := IntToStr(xPrevisitID);
     FillerOrderNumber.EntityIdentifier.AsString
            := IntToStr(progID);
     UniversalServiceIdentifier.Identifier.AsString
            := xItemLinkCode;
     UniversalServiceIdentifier.Text.AsString
            := xLinkName;
  //      UniversalServiceIdentifier.NameOfCodingSystem.AsString
  //          := ' ';
  //      UniversalServiceIdentifier.AlternateIdentifier.AsString
  //          := '0';
  //      UniversalServiceIdentifier.AlternateText.AsString
  //          := 'Blood Group';

     RequestedDateTime.TimeOfAnEvent.AsString
            := FormatDateTime('yyyymmdd',pretc.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
            FormatDateTime('hhnnss',pretc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);

     OrderingProvider[0].IDNumber.AsString
            := pretc.FieldByName('ckup_pre_visit_doctor').AsString;
     OrderingProvider[0].FamilyName.AsString
            := VarToStr(GetSQLData(
          'select name from doctor where code = "'+pretc.FieldByName('ckup_pre_visit_doctor').AsString+'"'));

    //    ChargeToPractice.DollarAmount.Quantity.AsString
    //        := tc.FieldByName('price').AsString;

     EscortRequired.AsString := ' ';
   end;

 finally
  pretc.Free;
 end;

end;

procedure ThreadCheckupExportHL7.HL7_OBX(xMSG: TdiORU_R01_23; xLON, xType,
  xLIC: string; xNumber: Integer);
begin

end;

procedure ThreadCheckupExportHL7.HL7_OBR_VitalSign(xMSG: TdiORM_O01_23;
  xOrderNum, xPrevisitID : integer);
var OBXidx, progID : integer;
  BGroup : string;
  pretc : TClientDataSet;
begin
   pretc := TClientDataSet.Create(nil);
 try
   pretc.Data := HOSxP_GetDataset('select * from ckup_pre_visit '+
   ' where ckup_pre_visit_id = '''+IntToStr(xPrevisitID)+''' ');
   progID := pretc.FieldByName('ckup_pre_visit_prog_id').AsInteger;

   with xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBR do
   begin
     SetIDObservationRequest.AsString
        := '0';
     PlacerOrderNumber[0].EntityIdentifier.AsString
            := IntToStr(xPrevisitID);
     FillerOrderNumber.EntityIdentifier.AsString
            := IntToStr(progID);
     UniversalServiceIdentifier.Identifier.AsString
            := 'VS';
     UniversalServiceIdentifier.Text.AsString
            := 'Vital Sign';
  //      UniversalServiceIdentifier.NameOfCodingSystem.AsString
  //          := ' ';
  //      UniversalServiceIdentifier.AlternateIdentifier.AsString
  //          := '0';
  //      UniversalServiceIdentifier.AlternateText.AsString
  //          := 'Blood Group';

     RequestedDateTime.TimeOfAnEvent.AsString
            := FormatDateTime('yyyymmdd',pretc.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
            FormatDateTime('hhnnss',pretc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);

     OrderingProvider[0].IDNumber.AsString
            := pretc.FieldByName('ckup_pre_visit_doctor').AsString;
     OrderingProvider[0].FamilyName.AsString
            := VarToStr(GetSQLData(
          'select name from doctor where code = "'+pretc.FieldByName('ckup_pre_visit_doctor').AsString+'"'));

    //    ChargeToPractice.DollarAmount.Quantity.AsString
    //        := tc.FieldByName('price').AsString;

     EscortRequired.AsString := ' ';
   end;

//    OBXidx := xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATIONRepCount;
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.SetIDOBX.AsString := '1';
//    try
//      BGroup := VarToStr(GetSQLData('select concat(bloodgrp,bloodgroup_rh) as bgrp from patient '+
//          ' where hn = '''+pretc.FieldByName('patient_hn').AsString+''' '));
//    except on e:Exception do
//      simain.LogFatal('Checkup HL7:Bloodgroup '+e.Message);
//    end;
//
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ValueType.AsString := 'NM';
//
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.Identifier.AsString := '890-4';
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.Text.AsString := 'Blood Group';
////     xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationIdentifier.NameOfAlternateCodingSystem
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationSubID :=  BGroup;
////    TdiST_23(xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservationValue[0]).AsString :=  BGroup;
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.Units.Identifier.AsString := '-';
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ObservResultStatus.AsString := 'F';
//    xMSG.ORDER[xOrderNum].ORDER_DETAIL.OBSERVATION[OBXidx].OBX.ResponsibleObserver.IDNumber.AsString := ' '; //for full obx segment

 finally
  pretc.Free;
 end;

end;

procedure ThreadCheckupExportHL7.HL7_ORC(xMSG: TdiORC_23; xPrevisitID : integer);
var tc : TClientDataSet;
  doctor : string;
begin
  if StopThread then Exit;
  try

    tc := TClientDataSet.Create(nil);
    try
      tc.Data := HOSxP_GetDataSet('select * '+
      ' from ckup_pre_visit where ckup_pre_visit_id = "'+IntToStr(xPrevisitID)+'"');
      doctor := tc.FieldByName('ckup_pre_visit_doctor').AsString;
      xMSG.OrderControl.AsString := 'NW';
      xMSG.PlacerOrderNumber[0].EntityIdentifier.AsString := IntToStr(xPrevisitID);
      xMSG.FillerOrderNumber.EntityIdentifier.AsString := tc.FieldByName('ckup_pre_visit_prog_id').AsString;
      xMSG.FillerOrderNumber.NamespaceID.AsString := VarToStr(getsqldata('select ckup_prog_name from ckup_prog '+
      ' where ckup_prog_id = '''+tc.FieldByName('ckup_pre_visit_prog_id').AsString+''' '));
      xMSG.OrderingProvider[0].IDNumber.AsString := tc.FieldByName('ckup_pre_visit_doctor').AsString;
      xMSG.OrderingProvider[0].FamilyName.AsString :=
          VarToStr(GetSQLData('select name from doctor '+
          ' where code = "'+tc.FieldByName('ckup_pre_visit_doctor').AsString+'"'));

       xMSG.DateTimeofTransaction.TimeOfAnEvent.AsString :=
          FormatDateTime('yyyymmdd',tc.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
          FormatDateTime('hhnnss',tc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);

      xMSG.ActionBy.IDNumber.AsString := ' '; //for full msh segment
    finally
      tc.Free;
    end;
  except on e : Exception do
     simain.LogFatal('Checkup HL7 Error: ORC:'+e.Message);

//    _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_ORC Error => '+e.Message);
  end;
end;

procedure ThreadCheckupExportHL7.HL7_PID(xMSG: TdiPID_23; xHN: string; xCompID : integer;
  xAnonymous: Boolean);
var tc : TClientDataSet;
  cid,fname,pname,lname,dob,sex,address,chw,amp,tmb,zip,
  phone1,newname,FormatBirthday : string;
  function _getSex(str : string):string;
  begin
    if str = '1' then Result := 'M'
    else if str = '2' then Result := 'F'
    else Result := 'U';
  end;
begin
//  _UpdateListView(IntToStr(ThreadID),'','','Create Message HL7 PID');
  if fStopThread then Exit;

  tc := TClientDataSet.Create(nil);
  try
    try
      tc.Data := HOSxP_GetDataSet('select * from patient where hn = "'+xHN+'"');

      cid := tc.FieldByName('cid').AsString;
      fname := tc.FieldByName('fname').AsString;
      pname := tc.FieldByName('pname').AsString;
      lname := tc.FieldByName('lname').AsString;

      if FormatBirthday = '' then
      begin
        FormatBirthday := 'yyyymmdd';

      end;

      dob := FormatDateTime(FormatBirthday,tc.FieldByName('birthday').AsDateTime+tc.FieldByName('birthtime').AsDateTime);
      sex := tc.FieldByName('sex').AsString;

      address := tc.FieldByName('addrpart').AsString;
      if not tc.FieldByName('moopart').IsNull then
        address := address+' ËÁÙè '+ tc.FieldByName('moopart').AsString;
      if not tc.FieldByName('road').IsNull then
        address := address+ ' ¶¹¹ '+tc.FieldByName('road').AsString ;

      chw := vartostr(GetSQLData('select name from thaiaddress '+
            'where chwpart = "'+tc.FieldByName('chwpart').AsString+'" and codetype = ''1'' '));

      amp :=  vartostr(GetSQLData('select name from thaiaddress '+
            'where chwpart = "'+tc.FieldByName('chwpart').AsString+'" '+
            'and amppart = "'+tc.FieldByName('amppart').AsString+'" and codetype = ''2'' '));

      tmb := vartostr(GetSQLData('select name from thaiaddress '+
            'where chwpart = "'+tc.FieldByName('chwpart').AsString+'" '+
            'and amppart = "'+tc.FieldByName('amppart').AsString+'" '+
            'and tmbpart = "'+tc.FieldByName('tmbpart').AsString+'" and codetype = ''3'' '));

      zip := tc.FieldByName('po_code').AsString;
      try
        phone1 := IntToStr(tc.FieldByName('hometel').AsInteger);
      except
      end;

      xMSG.SetIDPatientID.AsString := '1';
      xMSG.PatientID1[0].ID.AsString := xHN;
      xMSG.Sex.AsString := _getSex(sex);
      xMSG.Race.AsString := '2028-9';
      xMSG.DateofBirth.TimeOfAnEvent.AsString := dob;

      if not xAnonymous then
      begin
//        newname := FormatPatientName;
//        newname := _ReplaceStr(newname,'fname',fname);
//        newname := _ReplaceStr(newname,'lname',lname);
//        newname := _ReplaceStr(newname,'pname',pname);

        xMSG.AlternatePatientID.ID.AsString := cid;
//        xMSG.PatientName.FamilyName.AsString := newname;

//        if GWCompanyID = '21' then
//        begin
//          xMSG.PatientName.FamilyName.AsString := pname;
//          xMSG.PatientName.GivenName.AsString := fname;
//          xMSG.PatientName.MiddleInitialOrName.AsString := lname;
//        end
//        else
//        begin
          xMSG.PatientName.FamilyName.AsString := lname;
          xMSG.PatientName.GivenName.AsString := fname;
//          xMSG.PatientName.Suffix.AsString := pname;
          xMSG.PatientName.Prefix.AsString := pname;
//        end;
//        xMSG.
        xMSG.PatientAddress[0].StreetAddress.AsString := address;
        xMSG.PatientAddress[0].OtherDesignation.AsString := tmb;
        xMSG.PatientAddress[0].City.AsString := amp;
        xMSG.PatientAddress[0].StateOrProvince.AsString := chw;
        xMSG.PatientAddress[0].ZipOrPostalCode.AsString := zip;
        xMSG.PatientAddress[0].AddressType.AsString := IntToStr(xCompID);
        xMSG.PatientAddress[0].OtherGeographicDesignation.AsString :=
             VarToStr(getsqldata('select ckup_comp_name from ckup_comp '+
                    ' where ckup_comp_id = '''+VarToStrDef(xCompID,'0')+''' '));
        xMSG.PhoneNumberHome[0].TelephoneNumber.AsString := phone1;
        xMSG.MothersMaidenName.FamilyName.AsString := tc.FieldByName('motherlname').AsString;
        xMSG.MothersMaidenName.GivenName.AsString := tc.FieldByName('mathername').AsString;
      end
      else xMSG.PatientName.FamilyName.AsString := '»¡»Ô´';
      xMSG.PatientDeathIndicator.AsString := ' ';  //for full pid segment
    except on e : Exception do
     simain.LogFatal('Checkup HL7 Error: PID '+e.Message);
//      _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_PID Error => '+e.Message);
    end;
  finally
    tc.Free;
  end;

end;

procedure ThreadCheckupExportHL7.HL7_PV1(xMSG: TdiPV1_23; xPrevisitID : integer);
var tc : TClientDataSet;
  AsPoint,AsRoom,AsBed,an,VDocID,VDocName,TemPoint,TemRoom,{TemBed,}ADocID,
  ADocName,pttype,vn,ADatetime,DDatetime : string;
  aType,aID : string;
begin
  if fStopThread then Exit;

  try
    tc := TClientDataSet.Create(nil);
    try
      tc.Data := HOSxP_GetDataSet('select * from ckup_pre_visit '+
      ' where ckup_pre_visit_id = "'+IntToStr(xPrevisitID)+'"');

      aType := 'OPD';
      aID := tc.FieldByName('ckup_pre_visit_id').AsString;

      if aType = 'IPD' then
      begin
        tc.Data := HOSxP_GetDataSet('select ipt.an,bedno,roomno,ward,admdoctor,'
          + 'regdate,regtime,ipt.pttype,dchdate,dchtime,ovst.staff,ovst.vn from ipt '
          + 'left outer join iptadm on ipt.an = iptadm.an '
          + 'left outer join ovst on ipt.an = ovst.an '
          + 'where ipt.an = "'+aID+'" order by ovst.vstdate desc,ovst.vsttime desc');
        if tc.RecordCount = 0 then Exit;

        AsPoint := tc.FieldByName('ward').AsString;
        AsRoom := tc.FieldByName('roomno').AsString;
        AsBed := tc.FieldByName('bedno').AsString;
        an := aID;
        VDocID := VarToStr(GetSQLData('select doctorcode from opduser where loginname = "'+tc.FieldByName('staff').AsString+'"'));
        VDocName := VarToStr(GetSQLData('select name from doctor where code = "'+VDocID+'"'));
        TemPoint := tc.FieldByName('ward').AsString;
        TemRoom := VarToStr(GetSQLData('select name from ward where ward = "'+TemPoint+'"'));
        ADocID := tc.FieldByName('admdoctor').AsString;
        ADocName := VarToStr(GetSQLData('select name from doctor where code = "'+ADocID+'"'));
        pttype := tc.FieldByName('pttype').AsString;
        vn := tc.FieldByName('vn').AsString;
        ADatetime := FormatDateTime('yyyymmdd',tc.FieldByName('regdate').AsDateTime)+
          FormatDateTime('hhnnss',tc.FieldByName('regtime').AsDateTime);
        DDatetime := FormatDateTime('yyyymmdd',tc.FieldByName('dchdate').AsDateTime)+
          FormatDateTime('hhnnss',tc.FieldByName('dchtime').AsDateTime);
      end
      else
      begin

        AsPoint := tc.FieldByName('ckup_pre_visit_depcode').AsString;

//        if DepartmentType = 'cur_dep' then AsRoom := tc.FieldByName('cur_dep').AsString
//        else if DepartmentType = 'main_dep' then AsRoom := tc.FieldByName('main_dep').AsString
//        else if DepartmentType = 'order_department' then    setting getdepcode;
//        AsRoom := VarToStr(
//          GetSQLData('select order_department from lab_head where lab_order_number = "'+xLON+'"'));

        AsBed := '';
        an := '';
        VDocID := VarToStr(GetSQLData('select doctorcode from opduser where loginname = "'+tc.FieldByName('staff').AsString+'"'));
        VDocName := VarToStr(GetSQLData('select name from doctor where code = "'+VDocID+'"'));
        TemPoint := AsRoom;
        TemRoom := VarToStr(GetSQLData('select department from kskdepartment '+
        ' where depcode = "'+tc.FieldByName('ckup_pre_visit_depcode').AsString+'"'));
        ADocID := tc.FieldByName('ckup_pre_visit_doctor').AsString;
        ADocName := VarToStr(GetSQLData('select name from doctor where code = "'+ADocID+'"'));
        pttype := tc.FieldByName('pttype').AsString;
        vn := aID;
        ADatetime := FormatDateTime('yyyymmdd',tc.FieldByName('ckup_pre_visit_vstdate').AsDateTime)+
          FormatDateTime('hhnnss',tc.FieldByName('ckup_pre_visit_vsttime').AsDateTime);
        DDatetime := '';
      end;

      xMSG.SetIDPatientVisit.AsString := '1';
      xMSG.PatientClass.AsString := Copy(aType,1,1);
      xMSG.AssignedPatientLocation.PointOfCare.AsString := AsPoint;
      xMSG.AssignedPatientLocation.Room.AsString := AsRoom;
      xMSG.AssignedPatientLocation.Bed.AsString := AsBed;
      xMSG.PreadmitNumber.ID.AsString := an;
      xMSG.AttendingDoctor.IDNumber.AsString := VDocID;
      xMSG.AttendingDoctor.FamilyName.AsString := VDocName;
      xMSG.HospitalService.AsString := ''; //FGWHospcode;
      xMSG.TemporaryLocation.PointOfCare.AsString := TemPoint;
      xMSG.TemporaryLocation.Room.AsString := TemRoom;
  //    xMSG.TemporaryLocation.Bed.AsString := '';
      xMSG.AdmittingDoctor.IDNumber.AsString := ADocID;
      xMSG.AdmittingDoctor.FamilyName.AsString := ADocName;
      xMSG.PatientType.AsString := pttype;
      xMSG.VisitNumber.ID.AsString := vn;
      xMSG.AdmitDateTime.TimeOfAnEvent.AsString := ADatetime;
      xMSG.DischargeDateTime.TimeOfAnEvent.AsString := DDatetime;
      xMSG.VisitIndicator.AsString := ' '; //for full pv1 segment

      if 'HOSxPVersion' = '3' then
      begin
        xMSG.PriorPatientLocation.PointOfCare.AsString := AsPoint;
        xMSG.PriorPatientLocation.Room.AsString := AsRoom;
        xMSG.PriorPatientLocation.Bed.AsString := AsBed;
      end;
    finally
      tc.Free;
    end;
  except on e : Exception do
       simain.LogFatal('Checkup HL7 Error : PV1 :'+e.Message);
//    _AddLogMemo('e','Thread Export['+IntToStr(ThreadID)+'] HL7_PV1 Error => '+e.Message);
  end;
end;

end.
