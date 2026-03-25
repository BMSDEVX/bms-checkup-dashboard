object HOSxPCheckupProjectEntryForm: THOSxPCheckupProjectEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupProjectEntryForm'
  ClientHeight = 444
  ClientWidth = 524
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 524
    Height = 40
    Align = alTop
    Caption = #3650#3588#3619#3591#3585#3634#3619#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    DesignSize = (
      524
      40)
    object cxButton1: TcxButton
      Left = 446
      Top = 9
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Log'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000B78600FFB48204FFAE84
        00FFB07D01FFB98600FFB68200FFB07508FFAF8300FFB98203FFB08600FFB58B
        00FFB97F02FFB77700FFC18700FFC08700FFBA7A00FFB6800BFFB86C00FFB38B
        03FFA78100FFC18000FFC28400FFBF8601FFAB7E00FFBA7D07FFB27C07FFAC79
        00FFB48004FFBC8E00FFAE7904FFA77B00FFB08C00FFAF7F01FFBF8B03FFB07D
        03FFC87A10FFC47D04FFA5890DFFC5AC4CFFD2B162FFB97F00FFB87E00FFBA84
        01FFB28100FFB17A00FFBA8401FFAC7A00FFB1850AFFB67F00FFAA820BFFB97D
        00FFB48000FFBFB873FFF5FBF6FFFBFCFFFFE8EDCDFFB38500FFB78300FFB580
        01FFB58E00FFBB8013FFBB8200FFC18500FFB07703FFB58700FFB38002FFC788
        00FFD9CF82FFFFFFFCFFFDC596FFC38821FFBD8200FFAD8300FFB17706FFAE76
        09FFA28000FFA78000FFBC8103FFC38606FFB08500FFB8770EFFBA7F00FFBE9B
        39FFEFFFF3FFC4B587FFB47800FFB08708FFB97909FFBC8500FFC28500FFB782
        03FFEAB771FF9E8200FFB57603FFC07F00FFAF7F00FFB27F11FFBA8300FFDDCB
        A2FFFDF6DBFFBF860DFFC98000FFA17903FFB79202FFAC872BFFC19A26FFAA88
        2BFFFFFFE8FFD5B972FFB17B09FFC58500FFB67A08FFA58300FFC98300FFF9E2
        D2FFD5CA9EFFB18000FFB78300FFB28600FFCBAC67FFFBFFF7FFFFFDF6FFFFFA
        FFFFF1FFFCFFFEF4FFFFDBBF5AFFAF8100FFAC8108FFA48402FFC58900FFF3E8
        C8FFD1CC9FFFAE7E08FFB28200FFB28800FFD0B067FFF6FFFCFFFFFEF4FFFDFA
        FFFFF1FFFFFFFFF2FFFFC6A53EFFBD8700FFB37B0AFFB1790AFFBB7E00FFE6CF
        A9FFFBF2D1FFC5860CFFCC7801FFAA7506FFB68900FFAB8007FFB98B02FFA27D
        0BFFFFFFDBFFB8AC3CFFB1820FFFB88000FFA97F00FFB57907FFBC8300FFBD9A
        40FFF1FFF5FFBDB37DFFB97F00FFB0860BFFB97706FFB97800FFCD8501FFB87A
        04FFD4A84BFFAB860CFFB67E00FFB98100FFAE8400FFB28B00FFB08303FFBA82
        00FFD7D18EFFF8FEF9FFF9CD8EFFBB8617FFBD8002FFB28B00FFAD7702FFB782
        14FF9F8200FFAA7514FFC28900FFBB7F00FFB78307FFB97E00FFA97D02FFC07F
        00FFB57901FFCAC07AFFF3F9E6FFFFFDFFFFEDE3D1FFB78400FFB98000FFB77F
        00FFBC8C04FFB07F00FFBC7E02FFB67903FFAD7C02FFB08100FFC28908FFB881
        12FFC5780AFFC88403FFA68A0EFFCEB156FFD3B060FFB17602FFBF860BFFB682
        00FFAE7502FFBA8B00FFB77C01FFBA8407FFB18500FFB28008FFB77100FFAA8A
        01FF9F8400FFB17A00FFC08702FFBA8708FFA78300FFB68C03FFA27E00FFAA86
        00FFB68B00FFB78104FFB88300FFB48100FFB17F00FFBD7F03FFB78200FFB187
        00FFB37F03FFBE850AFFB77F00FFB37404FFB48400FFBF7A05FFB98000FFB57E
        00FFBC7F09FFB9780BFFB77F02FFB28100FFB48103FF}
      TabOrder = 0
      OnClick = cxButton1Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 403
    Width = 524
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      524
      41)
    object SaveButton: TcxButton
      Left = 356
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = SaveButtonClick
    end
    object DeleteButton: TcxButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akLeft, akTop, akBottom]
      Caption = #3621#3610
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = DeleteButtonClick
    end
    object CloseButton: TcxButton
      Left = 437
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = CloseButtonClick
    end
  end
  object dxLayoutControl1: TdxLayoutControl
    Left = 0
    Top = 40
    Width = 524
    Height = 363
    Align = alClient
    ParentBackground = True
    TabOrder = 2
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 126
      Top = 2
      DataBinding.DataField = 'ckup_proj_name'
      DataBinding.DataSource = ProjectDS
      Style.HotTrack = False
      TabOrder = 0
      OnKeyPress = cxDBTextEdit1KeyPress
      Width = 345
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 126
      Top = 33
      DataBinding.DataField = 'ckup_proj_start_date'
      DataBinding.DataSource = ProjectDS
      Properties.ShowTime = False
      Properties.View = cavClassic
      Style.HotTrack = False
      TabOrder = 1
      Width = 121
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 361
      Top = 33
      DataBinding.DataField = 'ckup_proj_end_date'
      DataBinding.DataSource = ProjectDS
      Properties.ShowTime = False
      Properties.View = cavClassic
      Style.HotTrack = False
      TabOrder = 2
      Width = 121
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 126
      Top = 64
      DataBinding.DataField = 'ckup_proj_individually_price'
      DataBinding.DataSource = ProjectDS
      Style.HotTrack = False
      TabOrder = 3
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 254
      Top = 64
      Caption = #3610#3634#3607
      Style.HotTrack = False
      Transparent = True
    end
    object cxGrid1: TcxGrid
      Left = 11
      Top = 130
      Width = 502
      Height = 218
      TabOrder = 6
      OnEnter = cxGrid1Enter
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = ProjProgDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsData.Appending = True
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid1DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 45
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = 'Package'
          DataBinding.FieldName = 'ckup_prog_id'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
          Properties.KeyFieldNames = 'ckup_prog_id'
          Properties.ListColumns = <
            item
              FieldName = 'ckup_prog_name'
            end>
          Properties.ListSource = BMSCheckupDM.ProgramDS
          HeaderAlignmentHorz = taCenter
          Width = 212
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          Caption = #3619#3634#3588#3634
          DataBinding.FieldName = 'ckup_prog_id'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
          Properties.KeyFieldNames = 'ckup_prog_id'
          Properties.ListColumns = <
            item
              FieldName = 'ckup_prog_price'
            end>
          Properties.ListSource = BMSCheckupDM.ProgramDS
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 77
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          Caption = #3619#3634#3588#3634#3626#3656#3623#3609#3648#3585#3636#3609
          DataBinding.FieldName = 'ckup_proj_prog_surplus'
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 85
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxDBSpinEdit1: TcxDBSpinEdit
      Left = 335
      Top = 64
      DataBinding.DataField = 'ckup_proj_year'
      DataBinding.DataSource = ProjectDS
      Properties.MinValue = 2500.000000000000000000
      Style.HotTrack = False
      TabOrder = 5
      Width = 79
    end
    object dxLayoutControl1Group_Root: TdxLayoutGroup
      AlignHorz = ahParentManaged
      AlignVert = avParentManaged
      CaptionOptions.Layout = clRight
      ButtonOptions.Buttons = <>
      Hidden = True
      Padding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl1Item1: TdxLayoutItem
      Parent = dxLayoutControl1Group_Root
      AlignHorz = ahLeft
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3594#3639#3656#3629#3650#3588#3619#3591#3585#3634#3619
      CaptionOptions.VisibleElements = [cveText]
      Control = cxDBTextEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 345
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item2: TdxLayoutItem
      Parent = dxLayoutControl1Group1
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3650#3588#3619#3591#3585#3634#3619
      Control = cxDBDateEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item3: TdxLayoutItem
      Parent = dxLayoutControl1Group1
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604#3650#3588#3619#3591#3585#3634#3619
      Control = cxDBDateEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group1: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item4: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      AlignHorz = ahLeft
      CaptionOptions.Text = #3648#3591#3636#3609#3626#3609#3633#3610#3626#3609#3640#3609#3619#3634#3618#3610#3640#3588#3588#3621
      Control = cxDBCurrencyEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item5: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Control = cxLabel1
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 27
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group2: TdxLayoutGroup
      Parent = dxLayoutControl1Group5
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item6: TdxLayoutItem
      Parent = dxLayoutControl1Group3
      AlignHorz = ahClient
      AlignVert = avClient
      Control = cxGrid1
      ControlOptions.OriginalHeight = 211
      ControlOptions.OriginalWidth = 472
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group3: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      AlignVert = avClient
      CaptionOptions.Text = #3649#3614#3588#3648#3585#3592#3651#3609#3650#3588#3619#3591#3585#3634#3619
      ButtonOptions.Buttons = <>
      Index = 3
    end
    object dxLayoutControl1Item7: TdxLayoutItem
      Parent = dxLayoutControl1Group5
      CaptionOptions.Text = #3611#3619#3632#3592#3635#3611#3637
      Control = cxDBSpinEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 79
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group5: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
  end
  object ProjectCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 144
    Top = 200
  end
  object ProjectDS: TDataSource
    DataSet = ProjectCDS
    Left = 192
    Top = 200
  end
  object ProjProgDS: TDataSource
    DataSet = ProjProgCDS
    Left = 328
    Top = 200
  end
  object ProjProgCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ProjProgCDSBeforePost
    Left = 280
    Top = 200
  end
  object JvValidators1: TJvValidators
    ValidationSummary = BMSCheckupDM.JvValidationSummary1
    ErrorIndicator = BMSCheckupDM.JvErrorIndicator1
    Left = 336
    Top = 40
    object JvRequiredFieldValidator1: TJvRequiredFieldValidator
      ErrorControl = dxLayoutControl1
      ControlToValidate = cxDBTextEdit1
      ErrorMessage = #3618#3633#3591#3652#3617#3656#3585#3619#3629#3585#3594#3639#3656#3629#3650#3588#3619#3591#3585#3634#3619
    end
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
    Left = 464
    Top = 208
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
