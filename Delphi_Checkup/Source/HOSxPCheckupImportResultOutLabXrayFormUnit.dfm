inherited HOSxPCheckupImportResultOutLabXrayForm: THOSxPCheckupImportResultOutLabXrayForm
  Caption = 'HOSxPCheckupImportResultOutLabXrayForm'
  ClientWidth = 908
  Font.Name = 'Tahoma'
  Position = poMainFormCenter
  OnShow = FormShow
  ExplicitWidth = 924
  ExplicitHeight = 525
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader [0]
    Left = 0
    Top = 0
    Width = 908
    Height = 40
    Align = alTop
    Caption = #3609#3635#3648#3586#3657#3634#3612#3621' Lab '#3649#3621#3632' Xray '#3616#3634#3618#3609#3629#3585
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 445
    Width = 908
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'Panel1'
    ShowCaption = False
    TabOrder = 1
    DesignSize = (
      908
      41)
    object cxButton1: TcxButton
      Left = 819
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
  end
  object cxGroupBox1: TcxGroupBox [2]
    Left = 0
    Top = 40
    Align = alTop
    Caption = 'Task'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    DesignSize = (
      908
      75)
    Height = 81
    Width = 908
    object cxButton2: TcxButton
      Left = 360
      Top = 31
      Width = 75
      Height = 25
      Caption = #3649#3626#3604#3591
      OptionsImage.ImageIndex = 6
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton2Click
    end
    object JvFilenameEdit1: TJvFilenameEdit
      Left = 72
      Top = 31
      Width = 282
      Height = 24
      Filter = 'Excel files (*.xls)|*.xls*|Excel files (*.xlsx)|*.xlsx'
      TabOrder = 1
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 32
      Caption = #3652#3615#3621#3660#3609#3635#3648#3586#3657#3634
      Transparent = True
    end
    object cxButton3: TcxButton
      Left = 441
      Top = 31
      Width = 75
      Height = 25
      Caption = #3609#3635#3648#3586#3657#3634
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 3
      OnClick = cxButton3Click
    end
    object cxProgressBar1: TcxProgressBar
      Left = 522
      Top = 32
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 4
      Width = 366
    end
  end
  object StringGrid1: TStringGrid [3]
    Left = 0
    Top = 121
    Width = 582
    Height = 324
    Align = alClient
    ColCount = 15
    DrawingStyle = gdsGradient
    RowCount = 30
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing]
    TabOrder = 3
  end
  object DBGrid1: TDBGrid [4]
    Left = 588
    Top = 121
    Width = 320
    Height = 324
    Align = alRight
    DataSource = ImpDS
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object cxSplitter1: TcxSplitter [5]
    Left = 582
    Top = 121
    Width = 6
    Height = 324
    AlignSplitter = salRight
    Control = DBGrid1
  end
  object ImpCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 608
    Top = 176
  end
  object ImpDS: TDataSource
    DataSet = ImpCDS
    Left = 568
    Top = 208
  end
end
