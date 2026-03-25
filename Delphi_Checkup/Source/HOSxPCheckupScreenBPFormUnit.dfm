object HOSxPCheckupScreenBPForm: THOSxPCheckupScreenBPForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupScreenBPForm'
  ClientHeight = 347
  ClientWidth = 466
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 466
    Height = 40
    Align = alTop
    Caption = #3623#3633#3604#3588#3623#3634#3617#3604#3633#3609
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    ExplicitTop = -6
  end
  object Panel1: TPanel
    Left = 0
    Top = 306
    Width = 466
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      466
      41)
    object cxButton1: TcxButton
      Left = 384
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
    object cxButton2: TcxButton
      Left = 303
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton2Click
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3648#3614#3636#3656#3617#3585#3634#3619#3623#3633#3604
    TabOrder = 2
    Height = 89
    Width = 466
    object cxDateEdit1: TcxDateEdit
      Left = 80
      Top = 23
      Properties.ShowTime = False
      TabOrder = 0
      Width = 121
    end
    object cxTimeEdit1: TcxTimeEdit
      Left = 264
      Top = 23
      TabOrder = 1
      Width = 89
    end
    object cxCurrencyEdit1: TcxCurrencyEdit
      Left = 192
      Top = 53
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      TabOrder = 2
      Width = 50
    end
    object cxCurrencyEdit2: TcxCurrencyEdit
      Left = 263
      Top = 53
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      TabOrder = 3
      Width = 50
    end
    object cxLabel1: TcxLabel
      Left = 247
      Top = 54
      Caption = '/'
    end
    object cxLabel2: TcxLabel
      Left = 36
      Top = 24
      Caption = #3623#3633#3609#3607#3637#3656#3623#3633#3604
    end
    object cxLabel3: TcxLabel
      Left = 164
      Top = 54
      Caption = 'BP'
    end
    object cxLabel4: TcxLabel
      Left = 220
      Top = 24
      Caption = #3648#3623#3621#3634#3623#3633#3604
    end
    object cxButton3: TcxButton
      Left = 332
      Top = 53
      Width = 75
      Height = 25
      Caption = #3648#3614#3636#3656#3617
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 8
      OnClick = cxButton3Click
    end
    object cxLabel5: TcxLabel
      Left = 43
      Top = 53
      Caption = #3594#3637#3614#3592#3619
      Transparent = True
    end
    object cxCurrencyEdit3: TcxCurrencyEdit
      Left = 80
      Top = 53
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0'
      Properties.ReadOnly = True
      TabOrder = 10
      Width = 73
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 129
    Width = 466
    Height = 177
    Align = alClient
    TabOrder = 3
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.ConfirmDelete = True
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = False
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Visible = False
      Navigator.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = cxGrid1DBTableView1CellDblClick
      DataController.DataSource = BPDS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        OnGetDataText = cxGrid1DBTableView1Column1GetDataText
        HeaderAlignmentHorz = taCenter
        Width = 39
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'screen_date'
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3648#3623#3621#3634
        DataBinding.FieldName = 'screen_time'
        PropertiesClassName = 'TcxTimeEditProperties'
        HeaderAlignmentHorz = taCenter
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = 'BPS'
        DataBinding.FieldName = 'bps'
        HeaderAlignmentHorz = taCenter
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = 'BPD'
        DataBinding.FieldName = 'bpd'
        HeaderAlignmentHorz = taCenter
      end
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Caption = 'Staff'
        DataBinding.FieldName = 'staff'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object BPCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = BPCDSBeforePost
    Left = 80
    Top = 160
  end
  object BPDS: TDataSource
    DataSet = BPCDS
    Left = 120
    Top = 168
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
    Left = 216
    Top = 160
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
