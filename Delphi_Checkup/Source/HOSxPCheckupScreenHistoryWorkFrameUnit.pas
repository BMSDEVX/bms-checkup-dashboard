unit HOSxPCheckupScreenHistoryWorkFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, dxLayoutContainer,
  dxLayoutControl, cxContainer, cxEdit, dxLayoutcxEditAdapters, cxTextEdit,
  cxDBEdit, DBClient, DB, cxClasses;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupScreenHistoryWorkFrame = class(TFrame)
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl1Item1: TdxLayoutItem;
    cxDBTextEdit2: TcxDBTextEdit;
    dxLayoutControl1Item2: TdxLayoutItem;
    cxDBTextEdit3: TcxDBTextEdit;
    dxLayoutControl1Item3: TdxLayoutItem;
    dxLayoutControl1Group1: TdxLayoutGroup;
    ScreenDS: TDataSource;
  private

    FScreenCDS: TClientDataset;

    procedure SetScreenCDS(const Value: TClientDataset);
    { Private declarations }
  public
    { Public declarations }

    property ScreenCDS : TClientDataset read FScreenCDS write SetScreenCDS;
  end;

implementation
uses HOSxPDMU, BMSCheckupDMU;
{$R *.dfm}

{ THOSxPCheckupScreenHistoryWorkFrame }

procedure THOSxPCheckupScreenHistoryWorkFrame.SetScreenCDS(
  const Value: TClientDataset);
begin
  FScreenCDS := Value;
  if not FScreenCDS.Active then
     Exit;

  ScreenDS.DataSet := FScreenCDS;
end;

initialization
THOSxPCheckupScreenHistoryWorkFrame.classname;


end.
