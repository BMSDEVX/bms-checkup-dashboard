inherited HOSxPCheckupAccountListFrame: THOSxPCheckupAccountListFrame
  Width = 995
  Height = 502
  ExplicitWidth = 995
  ExplicitHeight = 502
  object cxGroupBox1: TcxGroupBox [0]
    Left = 0
    Top = 0
    Align = alTop
    Caption = #3586#3657#3629#3617#3641#3621#3626#3656#3591#3610#3633#3597#3594#3637
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleFocused.LookAndFeel.SkinName = 'UserSkin'
    StyleHot.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 0
    Height = 121
    Width = 995
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 461
    Width = 995
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    ExplicitLeft = 80
    ExplicitTop = 432
    ExplicitWidth = 185
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 121
    Width = 995
    Height = 340
    Align = alClient
    TabOrder = 2
    ExplicitLeft = 320
    ExplicitTop = 224
    ExplicitWidth = 250
    ExplicitHeight = 200
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Visible = True
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
end
