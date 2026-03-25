unit HOSxPCheckupManagerMainFormUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Menus, dxSkinsCore, dxSkinsDefaultPainters, StdCtrls, cxButtons;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  THOSxPCheckupManagerMainForm = class(TForm)
    Panel1: TPanel;
    CloseButton: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CloseButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    class procedure DoShowForm(UnitClassFrame : string);
  end;

var
  HOSxPCheckupManagerMainForm: THOSxPCheckupManagerMainForm;

implementation
 uses BMSApplicationUtil;
{$R *.dfm}

{ THOSxPLabManagerMainMenuForm }

procedure THOSxPCheckupManagerMainForm.CloseButtonClick(Sender: TObject);
begin
 Close;
end;

class procedure THOSxPCheckupManagerMainForm.DoShowForm(
  UnitClassFrame: string);
  var aform : TForm;
     i, x : integer;
     aframe : TFrame;
begin

    aframe := TFrame(ExecuteRTTIFunction(UnitClassFrame,'Create',
        [nil]).AsObject);

    aform := FindShowForm(THOSxPCheckupManagerMainForm,replacestr(aframe.Name,'Frame','Form'));
    aform.Name := replacestr(aframe.Name,'Frame','Form');
    aframe.Parent := aform;
    aframe.Align := alClient;  //    aform.Caption := aframe.Name;
   x := 0;
   for i := 0 to  aframe.ControlCount-1 do
   begin
     if aframe.Controls[i].ClassNameIs('TPanel') then
     begin
        if TPanel(aframe.Controls[i]).Align = alBottom then
         if aframe.Height = TPanel(aframe.Controls[i]).Height+TPanel(aframe.Controls[i]).Top then
         begin
            TControl(aform.FindComponent('CloseButton')).parent := TPanel(aframe.Controls[i]);
            TControl(aform.FindComponent('CloseButton')).Left :=  TPanel(aframe.Controls[i]).Width-85;
            inc(x);
         end;
     end;
   end;
   if x = 0 then
     TControl(aform.FindComponent('Panel1')).Visible := true;

    try
      ExecuteRTTIObjectMethod(aframe,'RefreshData',[]);
    except
    end;
end;

procedure THOSxPCheckupManagerMainForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 Action := cafree;
end;

initialization
THOSxPCheckupManagerMainForm.classname;
end.
