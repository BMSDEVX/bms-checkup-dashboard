object HOSxPCheckupScreenOtherCheckTypeManagerMainFrame: THOSxPCheckupScreenOtherCheckTypeManagerMainFrame
  Left = 0
  Top = 0
  Width = 675
  Height = 498
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alClient
    Caption = #3619#3634#3618#3585#3634#3619#3588#3633#3604#3585#3619#3629#3591#3648#3614#3636#3656#3617#3648#3605#3636#3617#3649#3610#3610#3648#3621#3639#3629#3585
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 0
    Height = 417
    Width = 675
    object cxGrid1: TcxGrid
      Left = 3
      Top = 18
      Width = 669
      Height = 390
      Align = alClient
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = ServiceTypeDS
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
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid1DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 44
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = #3585#3634#3619#3588#3633#3604#3585#3619#3629#3591
          DataBinding.FieldName = 'ckup_scr_other_chk_type_name'
          HeaderAlignmentHorz = taCenter
          Width = 288
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 457
    Width = 675
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'Panel1'
    ShowCaption = False
    TabOrder = 1
    object cxButton1: TcxButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Caption = #3648#3614#3636#3656#3617
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton2: TcxButton
      Left = 97
      Top = 8
      Width = 75
      Height = 25
      Caption = #3649#3585#3657#3652#3586
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton2Click
    end
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 675
    Height = 40
    Align = alTop
    Caption = #3619#3634#3618#3585#3634#3619#3588#3633#3604#3585#3619#3629#3591#3648#3614#3636#3656#3617#3648#3605#3636#3617#3649#3610#3610#3648#3621#3639#3629#3585
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object ServiceTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 320
    Top = 136
  end
  object ServiceTypeDS: TDataSource
    DataSet = ServiceTypeCDS
    Left = 384
    Top = 144
  end
end
