object HOSxPCheckupVisitListFrame: THOSxPCheckupVisitListFrame
  Left = 0
  Top = 0
  Width = 850
  Height = 487
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3648#3621#3639#3629#3585' Visit'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    Style.Shadow = False
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 0
    Transparent = True
    Height = 75
    Width = 850
    object cxDateEdit1: TcxDateEdit
      Left = 47
      Top = 27
      Properties.ShowTime = False
      Properties.View = cavClassic
      Properties.OnChange = cxDateEdit1PropertiesChange
      TabOrder = 0
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 28
      Caption = #3623#3633#3609#3607#3637#3656
      Transparent = True
    end
    object cxButton1: TcxButton
      Left = 376
      Top = 27
      Width = 113
      Height = 25
      Caption = #3648#3621#3639#3629#3585' Package'
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = cxButton1Click
    end
    object cxButton2: TcxButton
      Left = 559
      Top = 27
      Width = 89
      Height = 25
      Caption = #3627#3657#3629#3591#3605#3619#3623#3592
      TabOrder = 3
      Visible = False
      OnClick = cxButton2Click
    end
    object cxTextEdit1: TcxTextEdit
      Left = 206
      Top = 27
      TabOrder = 4
      OnKeyPress = cxTextEdit1KeyPress
      Width = 99
    end
    object cxLabel2: TcxLabel
      Left = 174
      Top = 28
      Caption = 'HN'
      Transparent = True
    end
    object cxButton3: TcxButton
      Left = 311
      Top = 27
      Width = 52
      Height = 25
      Caption = #3588#3657#3609
      OptionsImage.ImageIndex = 8
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 6
      OnClick = cxButton3Click
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 115
    Width = 850
    Height = 372
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = VisitListDS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        OnGetDataText = cxGrid1DBTableView1Column1GetDataText
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'vstdate'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object cxGrid1DBTableView1Column7: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'hn'
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object cxGrid1DBTableView1Column8: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3614#3609#3633#3585#3591#3634#3609
        DataBinding.FieldName = 'emp_officer_number'
        Width = 76
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        HeaderAlignmentHorz = taCenter
        Width = 240
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3629#3634#3618#3640
        DataBinding.FieldName = 'age'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Caption = #3648#3614#3624
        DataBinding.FieldName = 'sexname'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = 'CID'
        DataBinding.FieldName = 'cid'
        PropertiesClassName = 'TcxMaskEditProperties'
        Properties.EditMask = '0-0000-00000-00-0'
        HeaderAlignmentHorz = taCenter
        Width = 160
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 850
    Height = 40
    Align = alTop
    Caption = #3648#3621#3639#3629#3585' Package'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object VisitListCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 368
    Top = 112
  end
  object VisitListDS: TDataSource
    DataSet = VisitListCDS
    Left = 328
    Top = 112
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
    Left = 240
    Top = 272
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
