object PatientInformationFrame: TPatientInformationFrame
  Left = 0
  Top = 0
  Width = 451
  Height = 201
  Align = alTop
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object cxGroupBox2: TcxGroupBox
    Left = 0
    Top = 0
    Align = alClient
    Caption = #3586#3657#3629#3617#3641#3621#3610#3640#3588#3588#3621
    Style.BorderColor = clWindowFrame
    Style.BorderStyle = ebs3D
    TabOrder = 0
    DesignSize = (
      451
      201)
    Height = 201
    Width = 451
    object dxLayoutControl2: TdxLayoutControl
      Left = 2
      Top = 21
      Width = 719
      Height = 178
      Align = alLeft
      TabOrder = 0
      LayoutLookAndFeel = dxLayoutSkinLookAndFeel1
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 209
        Top = 12
        DataBinding.DataField = 'fname'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 1
        Width = 187
      end
      object cxDBTextEdit10: TcxDBTextEdit
        Left = 455
        Top = 12
        DataBinding.DataField = 'lname'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 2
        Width = 186
      end
      object cxDBTextEdit11: TcxDBTextEdit
        Left = 676
        Top = 12
        DataBinding.DataField = 'age'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 3
        Width = 50
      end
      object cxDBDateEdit4: TcxDBDateEdit
        Left = 634
        Top = 43
        DataBinding.DataField = 'birthday'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 7
        Width = 95
      end
      object cxDBTextEdit14: TcxDBTextEdit
        Left = 519
        Top = 136
        DataBinding.DataField = 'hometel'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 15
        Width = 198
      end
      object cxDBTextEdit15: TcxDBTextEdit
        Left = 77
        Top = 43
        DataBinding.DataField = 'hn'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 4
        Width = 92
      end
      object cxDBTextEdit16: TcxDBTextEdit
        Left = 77
        Top = 105
        DataBinding.DataField = 'address_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 12
        Width = 653
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 77
        Top = 12
        DataBinding.DataField = 'pname'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 0
        Width = 75
      end
      object cxDBTextEdit4: TcxDBTextEdit
        Left = 286
        Top = 136
        DataBinding.DataField = 'religion_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 14
        Width = 173
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 581
        Top = 74
        DataBinding.DataField = 'pttype_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 11
        Width = 149
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 77
        Top = 74
        DataBinding.DataField = 'sex_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 8
        Width = 75
      end
      object cxDBTextEdit18: TcxDBTextEdit
        Left = 209
        Top = 74
        DataBinding.DataField = 'bloodgrp'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 9
        Width = 76
      end
      object cxDBTextEdit9: TcxDBTextEdit
        Left = 77
        Top = 136
        DataBinding.DataField = 'marrystatus_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 13
        Width = 160
      end
      object cxDBTextEdit17: TcxDBTextEdit
        Left = 329
        Top = 74
        DataBinding.DataField = 'occupation_name'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 10
        Width = 165
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 274
        Top = 43
        DataBinding.DataField = 'cid'
        DataBinding.DataSource = PatientDS
        Properties.EditMask = '#-####-#####-##-#'
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 5
        Width = 130
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 484
        Top = 43
        DataBinding.DataField = 'emp_official_number'
        DataBinding.DataSource = PatientDS
        Properties.ReadOnly = True
        Style.HotTrack = False
        TabOrder = 6
        Width = 103
      end
      object dxLayoutGroup1: TdxLayoutGroup
        AlignHorz = ahClient
        AlignVert = avTop
        ButtonOptions.Buttons = <>
        Hidden = True
        LayoutDirection = ldHorizontal
        ShowBorder = False
        Index = -1
      end
      object dxLayoutControl2Item3: TdxLayoutItem
        Parent = dxLayoutControl2Group1
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3594#3639#3656#3629
        Control = cxDBTextEdit8
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 187
        ControlOptions.ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Item4: TdxLayoutItem
        Parent = dxLayoutControl2Group1
        CaptionOptions.Text = #3609#3634#3617#3626#3585#3640#3621
        Control = cxDBTextEdit10
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 186
        ControlOptions.ShowBorder = False
        Index = 2
      end
      object dxLayoutControl2Item5: TdxLayoutItem
        Parent = dxLayoutControl2Group1
        CaptionOptions.Text = #3629#3634#3618#3640
        Control = cxDBTextEdit11
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 50
        ControlOptions.ShowBorder = False
        Index = 3
      end
      object dxLayoutControl2Item7: TdxLayoutItem
        Parent = dxLayoutControl2Group4
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3623#3633#3609#3648#3585#3636#3604
        Control = cxDBDateEdit4
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 95
        ControlOptions.ShowBorder = False
        Index = 3
      end
      object dxLayoutControl2Item17: TdxLayoutItem
        Parent = dxLayoutControl2Group2
        CaptionOptions.Text = #3650#3607#3619#3624#3633#3614#3607#3660
        Control = cxDBTextEdit14
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 198
        ControlOptions.ShowBorder = False
        Index = 2
      end
      object dxLayoutControl2Item20: TdxLayoutItem
        Parent = dxLayoutControl2Group4
        AlignHorz = ahLeft
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = 'HN'
        Control = cxDBTextEdit15
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 92
        ControlOptions.ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Item22: TdxLayoutItem
        Parent = dxLayoutControl2Group3
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3607#3637#3656#3629#3618#3641#3656
        Control = cxDBTextEdit16
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 630
        ControlOptions.ShowBorder = False
        Index = 3
      end
      object dxLayoutControl2Item1: TdxLayoutItem
        Parent = dxLayoutControl2Group1
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3588#3635#3609#3635#3627#3609#3657#3634
        Control = cxDBTextEdit1
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 75
        ControlOptions.ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Item13: TdxLayoutItem
        Parent = dxLayoutControl2Group2
        AlignHorz = ahLeft
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3624#3634#3626#3609#3634
        Control = cxDBTextEdit4
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 173
        ControlOptions.ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Item14: TdxLayoutItem
        Parent = dxLayoutControl2Group5
        CaptionOptions.Text = #3626#3636#3607#3608#3636#3585#3634#3619#3619#3633#3585#3625#3634
        Control = cxDBTextEdit5
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 149
        ControlOptions.ShowBorder = False
        Index = 3
      end
      object dxLayoutControl2Item21: TdxLayoutItem
        Parent = dxLayoutControl2Group5
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3648#3614#3624
        Control = cxDBTextEdit7
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 75
        ControlOptions.ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Item11: TdxLayoutItem
        Parent = dxLayoutControl2Group5
        CaptionOptions.Text = #3627#3617#3641#3656#3648#3621#3639#3629#3604
        Control = cxDBTextEdit18
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 76
        ControlOptions.ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Item8: TdxLayoutItem
        Parent = dxLayoutControl2Group2
        CaptionOptions.AlignHorz = taRightJustify
        CaptionOptions.Text = #3626#3606#3634#3609#3632#3616#3634#3614
        Control = cxDBTextEdit9
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 160
        ControlOptions.ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Item9: TdxLayoutItem
        Parent = dxLayoutControl2Group5
        CaptionOptions.Text = #3629#3634#3594#3637#3614
        Control = cxDBTextEdit17
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 165
        ControlOptions.ShowBorder = False
        Index = 2
      end
      object dxLayoutControl2Group4: TdxLayoutGroup
        Parent = dxLayoutControl2Group3
        CaptionOptions.Text = 'New Group'
        ButtonOptions.Buttons = <>
        LayoutDirection = ldHorizontal
        ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Group5: TdxLayoutGroup
        Parent = dxLayoutControl2Group3
        CaptionOptions.Text = 'New Group'
        ButtonOptions.Buttons = <>
        LayoutDirection = ldHorizontal
        ShowBorder = False
        Index = 2
      end
      object dxLayoutControl2Group2: TdxLayoutGroup
        Parent = dxLayoutControl2Group6
        CaptionOptions.Text = 'New Group'
        ButtonOptions.Buttons = <>
        LayoutDirection = ldHorizontal
        ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Group1: TdxLayoutGroup
        Parent = dxLayoutControl2Group3
        AlignHorz = ahClient
        CaptionOptions.Text = 'New Group'
        ButtonOptions.Buttons = <>
        LayoutDirection = ldHorizontal
        ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Group3: TdxLayoutGroup
        Parent = dxLayoutControl2Group6
        ButtonOptions.Buttons = <>
        ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Group6: TdxLayoutGroup
        Parent = dxLayoutGroup1
        AlignVert = avTop
        CaptionOptions.Text = 'Hidden Group'
        ButtonOptions.Buttons = <>
        Hidden = True
        ShowBorder = False
        Index = 0
      end
      object dxLayoutControl2Item10: TdxLayoutItem
        Parent = dxLayoutControl2Group4
        CaptionOptions.Text = #3648#3621#3586#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609
        Control = cxDBMaskEdit1
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 130
        ControlOptions.ShowBorder = False
        Index = 1
      end
      object dxLayoutControl2Item2: TdxLayoutItem
        Parent = dxLayoutControl2Group4
        CaptionOptions.Text = #3619#3627#3633#3626#3614#3609#3633#3585#3591#3634#3609
        Control = cxDBTextEdit2
        ControlOptions.OriginalHeight = 24
        ControlOptions.OriginalWidth = 103
        ControlOptions.ShowBorder = False
        Index = 2
      end
    end
    object cxPageControl2: TcxPageControl
      Left = 714
      Top = 33
      Width = 143
      Height = 126
      Anchors = [akLeft, akTop, akBottom]
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      Properties.ActivePage = cxTabSheet2
      Properties.CustomButtons.Buttons = <>
      Properties.TabPosition = tpBottom
      ClientRectBottom = 99
      ClientRectRight = 143
      ClientRectTop = 0
      object cxTabSheet2: TcxTabSheet
        Caption = #3619#3641#3611
        ImageIndex = 0
        object cxDBImage2: TcxDBImage
          Left = 0
          Top = 0
          Align = alClient
          DataBinding.DataField = 'p_img'
          DataBinding.DataSource = PatientDS
          Properties.GraphicClassName = 'TdxSmartImage'
          Properties.ReadOnly = True
          TabOrder = 0
          Height = 99
          Width = 143
        end
      end
    end
  end
  object dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList
    Left = 848
    Top = 80
    object dxLayoutSkinLookAndFeel1: TdxLayoutSkinLookAndFeel
      PixelsPerInch = 96
    end
  end
  object PatientCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 744
    Top = 56
  end
  object PatientDS: TDataSource
    DataSet = PatientCDS
    Left = 744
    Top = 159
  end
  object personCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 800
    Top = 160
  end
  object personDS: TDataSource
    DataSet = personCDS
    Left = 832
    Top = 160
  end
  object siLangRT1: TsiLangRT
    Version = '6.5.4.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    LangDelim = 1
    LangNames.Strings = (
      'Language N1')
    Language = 'Language N1'
    StorageDelimiter = '~!@#'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields'
      'SQL'
      'DeleteSQL'
      'UpdateSQL'
      'ModifySQL'
      'KeyFields'
      'LookupKeyFields'
      'LookupResultField'
      'DataField'
      'KeyField'
      'ListField')
    RTEditorActionsOptions = []
    Left = 232
    Top = 80
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A0073007400480069006E00740073005F0055006E0069006300
      6F00640065000D000A007300740044006900730070006C00610079004C006100
      620065006C0073005F0055006E00690063006F00640065000D000A0073007400
      46006F006E00740073005F0055006E00690063006F00640065000D000A007300
      74004D0075006C00740069004C0069006E00650073005F0055006E0069006300
      6F00640065000D000A007300740044006C006700730043006100700074006900
      6F006E0073005F0055006E00690063006F00640065000D000A00570061007200
      6E0069006E00670001005700610072006E0069006E00670001000D000A004500
      720072006F00720001004500720072006F00720001000D000A0049006E006600
      6F0072006D006100740069006F006E00010049006E0066006F0072006D006100
      740069006F006E0001000D000A0043006F006E006600690072006D0001004300
      6F006E006600690072006D0001000D000A005900650073000100260059006500
      730001000D000A004E006F00010026004E006F0001000D000A004F004B000100
      4F004B0001000D000A00430061006E00630065006C000100430061006E006300
      65006C0001000D000A00410062006F007200740001002600410062006F007200
      740001000D000A00520065007400720079000100260052006500740072007900
      01000D000A00490067006E006F007200650001002600490067006E006F007200
      650001000D000A0041006C006C000100260041006C006C0001000D000A004E00
      6F00200054006F00200041006C006C0001004E0026006F00200074006F002000
      41006C006C0001000D000A00590065007300200054006F00200041006C006C00
      0100590065007300200074006F002000260041006C006C0001000D000A004800
      65006C00700001002600480065006C00700001000D000A007300740053007400
      720069006E00670073005F0055006E00690063006F00640065000D000A007300
      74004F00740068006500720053007400720069006E00670073005F0055006E00
      690063006F00640065000D000A00730074004C006F00630061006C0065007300
      5F0055006E00690063006F00640065000D000A007300740043006F006C006C00
      65006300740069006F006E0073005F0055006E00690063006F00640065000D00
      0A0073007400430068006100720053006500740073005F0055006E0069006300
      6F00640065000D000A00}
  end
end
