unit HOSxPCheckupStandardHOSxPXE4FrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, siComp, siLangRT,
  cxGridCustomPopupMenu, cxGridPopupMenu, SiAuto, Menus, cxbuttons;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupStandardHOSxPXE4Frame = class(TFrame)
    siLangRT1: TsiLangRT;
  private
    cxGridPopupMenuTmp : array of TcxGridPopupMenu;
    PopupCustomGridTmp : array of TPopupMenu;

    procedure CustomGrid1Click(Sender: TObject);
    procedure EventLogClick(Sender: TObject);
    { Private declarations }
  published
     cxGridTableViewList : TStringList;
  public
    { Public declarations }
    class procedure AddButtonLogViewClass(ComponentForLogView : TWinControl; tableLog : string; KeyValue : string = '');
  protected
    constructor Create(Aowner : TComponent); Override;
    destructor Destroy; override;
    procedure AddButtonLogview(ComponentForLogView : TWinControl; tableLog : string; KeyValue : string);

end;

type  TcxGridPopupMenuHelper = class(TcxGridPopupMenu) end;

implementation
 uses HOSxPDMU, BMSApplicationUtil, ApplicationLanguageModuleUnit;
{$R *.dfm}

{ THOSxPDentalLabStandardHOSxPXE4Frame }
var
    fLogValue, fLogTable : string;

function findObjectNameByClassName(xControl:TControl; xClassName : string) : TStringList;
 var i : integer;
 strList : TStringList;
 str : string;
begin
  result := TStringList.Create;
  for i := 0  to xControl.ComponentCount-1  do
  begin
    if xControl.Components[i].ClassNameIs(xClassName) then
    begin
       Result.Add(xControl.Components[i].Name);
       SiMain.LogColored(clSkyBlue,'find : '+xControl.Components[i].Name);

    end else if xControl.Components[i].ComponentCount > 0 then
    begin
       str := findObjectNameByClassName(TControl(xControl.Components[i]),
         xClassName).Text;
       if trim(str) <> '' then
         result.Add(str);
    end;
  end;

end;

procedure THOSxPCheckupStandardHOSxPXE4Frame.AddButtonLogview(
  ComponentForLogView: TWinControl; tableLog, KeyValue: string);
var ButtonLogView : TcxButton;

begin
  if not (ComponentForLogView.FindComponent('ButtonLogView') = nil) then
     Exit;

    ButtonLogView := TcxButton.Create(ComponentForLogView);
    StringToComponent(
'  object ButtonLogView: TcxButton  '+
'        Top = 9  '+
'        Left = '+inttostr(ComponentForLogView.Width-85)+
'        Caption = ''Log'' '+
'        Width = 70  '+
'        Height = 25  '+
'        Anchors = [akTop, akRight]  '+
'        OptionsImage.Glyph.Data = {  '+
'          36040000424D3604000000000000360000002800000010000000100000000100  '+
'          2000000000000004000000000000000000000000000000000000B78600FFB482  '+
'          04FFAE8400FFB07D01FFB98600FFB68200FFB07508FFAF8300FFB98203FFB086  '+
'          00FFB58B00FFB97F02FFB77700FFC18700FFC08700FFBA7A00FFB6800BFFB86C  '+
'          00FFB38B03FFA78100FFC18000FFC28400FFBF8601FFAB7E00FFBA7D07FFB27C  '+
'          07FFAC7900FFB48004FFBC8E00FFAE7904FFA77B00FFB08C00FFAF7F01FFBF8B  '+
'          03FFB07D03FFC87A10FFC47D04FFA5890DFFC5AC4CFFD2B162FFB97F00FFB87E  '+
'          00FFBA8401FFB28100FFB17A00FFBA8401FFAC7A00FFB1850AFFB67F00FFAA82  '+
'          0BFFB97D00FFB48000FFBFB873FFF5FBF6FFFBFCFFFFE8EDCDFFB38500FFB783  '+
'          00FFB58001FFB58E00FFBB8013FFBB8200FFC18500FFB07703FFB58700FFB380  '+
'          02FFC78800FFD9CF82FFFFFFFCFFFDC596FFC38821FFBD8200FFAD8300FFB177  '+
'          06FFAE7609FFA28000FFA78000FFBC8103FFC38606FFB08500FFB8770EFFBA7F  '+
'          00FFBE9B39FFEFFFF3FFC4B587FFB47800FFB08708FFB97909FFBC8500FFC285  '+
'          00FFB78203FFEAB771FF9E8200FFB57603FFC07F00FFAF7F00FFB27F11FFBA83  '+
'          00FFDDCBA2FFFDF6DBFFBF860DFFC98000FFA17903FFB79202FFAC872BFFC19A  '+
'          26FFAA882BFFFFFFE8FFD5B972FFB17B09FFC58500FFB67A08FFA58300FFC983  '+
'          00FFF9E2D2FFD5CA9EFFB18000FFB78300FFB28600FFCBAC67FFFBFFF7FFFFFD  '+
'          F6FFFFFAFFFFF1FFFCFFFEF4FFFFDBBF5AFFAF8100FFAC8108FFA48402FFC589  '+
'          00FFF3E8C8FFD1CC9FFFAE7E08FFB28200FFB28800FFD0B067FFF6FFFCFFFFFE  '+
'          F4FFFDFAFFFFF1FFFFFFFFF2FFFFC6A53EFFBD8700FFB37B0AFFB1790AFFBB7E  '+
'          00FFE6CFA9FFFBF2D1FFC5860CFFCC7801FFAA7506FFB68900FFAB8007FFB98B  '+
'          02FFA27D0BFFFFFFDBFFB8AC3CFFB1820FFFB88000FFA97F00FFB57907FFBC83  '+
'          00FFBD9A40FFF1FFF5FFBDB37DFFB97F00FFB0860BFFB97706FFB97800FFCD85  '+
'          01FFB87A04FFD4A84BFFAB860CFFB67E00FFB98100FFAE8400FFB28B00FFB083  '+
'          03FFBA8200FFD7D18EFFF8FEF9FFF9CD8EFFBB8617FFBD8002FFB28B00FFAD77  '+
'          02FFB78214FF9F8200FFAA7514FFC28900FFBB7F00FFB78307FFB97E00FFA97D  '+
'          02FFC07F00FFB57901FFCAC07AFFF3F9E6FFFFFDFFFFEDE3D1FFB78400FFB980  '+
'          00FFB77F00FFBC8C04FFB07F00FFBC7E02FFB67903FFAD7C02FFB08100FFC289  '+
'          08FFB88112FFC5780AFFC88403FFA68A0EFFCEB156FFD3B060FFB17602FFBF86  '+
'          0BFFB68200FFAE7502FFBA8B00FFB77C01FFBA8407FFB18500FFB28008FFB771  '+
'          00FFAA8A01FF9F8400FFB17A00FFC08702FFBA8708FFA78300FFB68C03FFA27E  '+
'          00FFAA8600FFB68B00FFB78104FFB88300FFB48100FFB17F00FFBD7F03FFB782  '+
'          00FFB18700FFB37F03FFBE850AFFB77F00FFB37404FFB48400FFBF7A05FFB980  '+
'          00FFB57E00FFBC7F09FFB9780BFFB77F02FFB28100FFB48103FF}  '+
'        TabOrder = 0  '+
'      end  ',ButtonLogView);
    fLogValue := KeyValue;
    fLogTable := tableLog;
    ButtonLogView.parent := ComponentForLogView;
    ButtonLogView.OnClick :=  EventLogClick;


end;

class procedure THOSxPCheckupStandardHOSxPXE4Frame.AddButtonLogViewClass(
  ComponentForLogView: TWinControl; tableLog, KeyValue: string);
  var aframe : THOSxPCheckupStandardHOSxPXE4Frame;
begin
    aframe := THOSxPCheckupStandardHOSxPXE4Frame.Create(nil);
    aframe.AddButtonLogview(ComponentForLogView,tableLog,KeyValue);
end;

constructor THOSxPCheckupStandardHOSxPXE4Frame.Create(Aowner: TComponent);
var i : integer;
begin
  inherited Create(Aowner);

  if not Assigned(cxGridTableViewList) then
    cxGridTableViewList := TStringList.Create;

  cxGridTableViewList := findObjectNameByClassName(self,'TcxGridTableView');
  cxGridTableViewList.AddStrings(findObjectNameByClassName(self,
    'TcxGridDBTableView'));

  SetLength(cxGridPopupMenuTmp,cxGridTableViewList.Count);
  SetLength(PopupCustomGridTmp,cxGridTableViewList.Count);

  siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;

  simain.LogColored(clLime,'Create Frame '+self.Name+' grid '+IntToStr(cxGridTableViewList.Count));

  for i := 0 to cxGridTableViewList.Count-1 do
  begin
    LoadGridView(self.Name,
      TcxGridTableView(self.FindComponent(cxGridTableViewList[i])));

    cxGridPopupMenuTmp[i] := TcxGridPopupMenu.Create(aOwner);
    cxGridPopupMenuTmp[i].Tag := i;
    simain.LogColored(clSkyBlue,'Create cxGridPopup');

    if not Assigned(TcxGridTableView(self.FindComponent(cxGridTableViewList[i])).PopupMenu) then
       PopupCustomGridTmp[i] := TPopupMenu.Create(aOwner)
    else PopupCustomGridTmp[i] := TPopupMenu(TcxGridTableView(self.FindComponent(cxGridTableViewList[i])).PopupMenu);

    PopupCustomGridTmp[i].Tag := i;
    PopupCustomGridTmp[i].Items.Add(PopupCustomGridTmp[i].CreateMenuItem);
    PopupCustomGridTmp[i].Items[PopupCustomGridTmp[i].Items.Count-1].Caption := 'Customize Grid';
    PopupCustomGridTmp[i].Items[PopupCustomGridTmp[i].Items.Count-1].OnClick := CustomGrid1Click;

    TcxGridTableView(self.FindComponent(cxGridTableViewList[i])).PopupMenu := PopupCustomGridTmp[i];

    simain.LogColored(clNavy,'Add Menu '+TcxGridTableView(self.FindComponent(cxGridTableViewList[i])).
      Controller.GridView.GetParentComponent.Name);

    cxGridPopupMenuTmp[i].Grid := TcxGrid(
     TcxGridTableView(self.FindComponent(cxGridTableViewList[i])).Controller.GridView.GetParentComponent);

  end;


end;

procedure THOSxPCheckupStandardHOSxPXE4Frame.CustomGrid1Click(
  Sender: TObject);
begin
   SiMain.LogColored(clNavy,'Click Custom Grid '+TPopupMenu(TMenuItem(Sender).GetParentMenu).Name);

  TcxGridPopupMenuHelper(cxGridPopupMenuTmp[TMenuItem(Sender).GetParentMenu.Tag])
    .GridOperationHelper.DoShowColumnCustomizing(true);

end;

destructor THOSxPCheckupStandardHOSxPXE4Frame.Destroy;
var i : integer;
begin

 if Assigned(cxGridTableViewList) then
 begin
  try
    for i := 0 to cxGridTableViewList.Count-1 do
    begin
       SaveGridView(self.Name,
          TcxGridTableView(self.FindComponent(cxGridTableViewList[i]))) ;
    end;
//    cxGridTableViewList.Free;
  except on e:Exception do
   simain.LogFatal('error : '+self.name+' : ' +e.Message);

  end;
 end;

  simain.LogWarning('Destroy '+self.Name);
  inherited ;
end;

procedure THOSxPCheckupStandardHOSxPXE4Frame.EventLogClick(Sender: TObject);
begin
  SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     [fLogTable,
     fLogValue]);
end;

initialization
THOSxPCheckupStandardHOSxPXE4Frame.classname;

end.
