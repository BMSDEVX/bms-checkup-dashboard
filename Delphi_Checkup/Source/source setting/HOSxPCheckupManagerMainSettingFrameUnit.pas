unit HOSxPCheckupManagerMainSettingFrameUnit;
    //HOSxPCheckupManagerMainSettingFrameUnit.THOSxPCheckupManagerMainSettingFrame
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxCustomTileControl, cxClasses, dxTileControl;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupManagerMainSettingFrame = class(TFrame)
    dxTileControl1: TdxTileControl;
    dxTileControl1Item1: TdxTileControlItem;
    dxTileControl1Group1: TdxTileControlGroup;
    dxTileControl1Item2: TdxTileControlItem;
    dxTileControl1Item3: TdxTileControlItem;
    dxTileControl1Item4: TdxTileControlItem;
    dxTileControl1Item5: TdxTileControlItem;
    procedure dxTileControl1Item1Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item2Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item3Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item4Click(Sender: TdxTileControlItem);
    procedure dxTileControl1Item5Click(Sender: TdxTileControlItem);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses HOSxPCheckupReasonMensesTypeManagerMainFrameUnit,
  HOSxPCheckupScreenOtherCheckTypeManagerMainFrameUnit,
  HOSxPCheckupScreenOtherListTypeManagerMainFrameUnit,
  HOSxPCheckupServiceTypeManagerMainFrameUnit,
  HOSxPCheckupCompanyPositionManagerMainFrameUnit,
  HOSxPCheckupManagerMainFormUnit;

{$R *.dfm}
var HOSxPCheckupReasonMensesTypeManagerMainFrame : THOSxPCheckupReasonMensesTypeManagerMainFrame;
  HOSxPCheckupScreenOtherCheckTypeManagerMainFrame : THOSxPCheckupScreenOtherCheckTypeManagerMainFrame;
  HOSxPCheckupScreenOtherListTypeManagerMainFrame : THOSxPCheckupScreenOtherListTypeManagerMainFrame;
  HOSxPCheckupServiceTypeManagerMainFrame : THOSxPCheckupServiceTypeManagerMainFrame;
  HOSxPCheckupCompanyPositionManagerMainFrame : THOSxPCheckupCompanyPositionManagerMainFrame;

procedure THOSxPCheckupManagerMainSettingFrame.dxTileControl1Item1Click(
  Sender: TdxTileControlItem);
begin
  THOSxPCheckupManagerMainForm.DoShowForm(
      'HOSxPCheckupServiceTypeManagerMainFrameUnit.THOSxPCheckupServiceTypeManagerMainFrame');
end;

procedure THOSxPCheckupManagerMainSettingFrame.dxTileControl1Item2Click(
  Sender: TdxTileControlItem);
begin

  THOSxPCheckupManagerMainForm.DoShowForm(
    'HOSxPCheckupScreenOtherListTypeManagerMainFrameUnit.THOSxPCheckupScreenOtherListTypeManagerMainFrame');
end;

procedure THOSxPCheckupManagerMainSettingFrame.dxTileControl1Item3Click(
  Sender: TdxTileControlItem);
begin
  THOSxPCheckupManagerMainForm.DoShowForm(
    'HOSxPCheckupScreenOtherCheckTypeManagerMainFrameUnit.THOSxPCheckupScreenOtherCheckTypeManagerMainFrame');
end;

procedure THOSxPCheckupManagerMainSettingFrame.dxTileControl1Item4Click(
  Sender: TdxTileControlItem);
begin

  THOSxPCheckupManagerMainForm.DoShowForm(
    'HOSxPCheckupReasonMensesTypeManagerMainFrameUnit.THOSxPCheckupReasonMensesTypeManagerMainFrame');

end;

procedure THOSxPCheckupManagerMainSettingFrame.dxTileControl1Item5Click(
  Sender: TdxTileControlItem);
begin

  THOSxPCheckupManagerMainForm.DoShowForm(
    'HOSxPCheckupCompanyPositionManagerMainFrameUnit.THOSxPCheckupCompanyPositionManagerMainFrame');

end;
  initialization
THOSxPCheckupManagerMainSettingFrame.classname;
end.
