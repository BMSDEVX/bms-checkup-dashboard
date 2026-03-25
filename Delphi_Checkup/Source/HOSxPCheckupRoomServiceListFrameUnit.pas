unit HOSxPCheckupRoomServiceListFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinsDefaultPainters, cxControls, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB,
  cxDBData, DBClient, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, StdCtrls, cxButtons,
  ExtCtrls, JvExControls, JvNavigationPane, cxContainer, cxGroupBox, siComp,
  siLangRT, cxLabel, cxTextEdit, HOSxPCheckupStandardHOSxPXE4FrameUnit,
  dxDateRanges, dxScrollbarAnnotations;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupRoomServiceListFrame = class(THOSxPCheckupStandardHOSxPXE4Frame)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    RoomServCDS: TClientDataSet;
    RoomServDS: TDataSource;
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    ItemsCDS: TClientDataSet;
    ItemsDS: TDataSource;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxTextEdit1: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxButton1: TcxButton;
    procedure cxGrid1DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure RefreshData;
  end;

var
  HOSxPCheckupRoomServiceListFrame: THOSxPCheckupRoomServiceListFrame;

implementation

uses BMSCheckupDMU, HOSxPDMU, HOSxPCheckupRoomServiceEntryFormUnit
,ApplicationLanguageModuleUnit;

{$R *.dfm}

procedure THOSxPCheckupRoomServiceListFrame.cxButton1Click(
  Sender: TObject);
begin
  RoomServCDS.Filtered := false;
  RoomServCDS.Filter := ' department like ''%'+cxTextEdit1.Text+'%'' ';
  RoomServCDS.Filtered := true;

  if cxTextEdit1.Text = '' then
     RoomServCDS.Filtered := false;
end;

procedure THOSxPCheckupRoomServiceListFrame.cxButton2Click(Sender: TObject);
begin
  if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
  begin
     ShowAccessDenied;
     Exit;
  end;
  try
      HOSxPCheckupRoomServiceEntryForm :=
        THOSxPCheckupRoomServiceEntryForm.Create(application);
      HOSxPCheckupRoomServiceEntryForm.Depcode := '';
      HOSxPCheckupRoomServiceEntryForm.ShowModal;
  finally
      HOSxPCheckupRoomServiceEntryForm.Free;
  end;
  RefreshData;
end;

procedure THOSxPCheckupRoomServiceListFrame.cxButton3Click(Sender: TObject);
begin
  if RoomServCDS.RecordCount = 0 then
     Exit;
  try
      HOSxPCheckupRoomServiceEntryForm :=
        THOSxPCheckupRoomServiceEntryForm.Create(application);
      HOSxPCheckupRoomServiceEntryForm.Depcode :=  RoomServCDS.FieldByName('depcode').AsString ;
      HOSxPCheckupRoomServiceEntryForm.ShowModal;
  finally
      HOSxPCheckupRoomServiceEntryForm.Free;
  end;
  RefreshData;
end;

procedure THOSxPCheckupRoomServiceListFrame.cxGrid1DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := inttostr(ARecordIndex+1);
end;

procedure THOSxPCheckupRoomServiceListFrame.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
   ItemsCDS.Data := hosxp_getdataset('select sv.ckup_service_name '+
          ' from ckup_room_service rs  '+
          ' left outer join ckup_service sv '+
          '     on sv.ckup_service_id = rs.ckup_service_id '+
          ' where trim(rs.depcode) = '''+
          trim(RoomServCDS.FieldByName('depcode').AsString)+''' ');
end;

procedure THOSxPCheckupRoomServiceListFrame.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure THOSxPCheckupRoomServiceListFrame.RefreshData;
begin
  AddButtonLogview(JvNavPanelHeader1,'"ckup_room_service"','');

  RoomServCDS.Data := hosxp_getdataset('select d.depcode, d.department '+
                   ' from ckup_room_service r '+
                   ' left outer join kskdepartment d on trim(r.depcode) = trim(d.depcode) '+
                   ' where d.depcode is not null '+            //เพิ่ม
                   ' group by d.depcode, d.department');
end;

initialization
THOSxPCheckupRoomServiceListFrame.classname;
end.
