object CheckupLabXrayResultOtherVisitForm: TCheckupLabXrayResultOtherVisitForm
  Left = 0
  Top = 0
  Caption = 'CheckupLabXrayResultOtherVisitForm'
  ClientHeight = 510
  ClientWidth = 970
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object Panel2: TPanel
    Left = 185
    Top = 40
    Width = 785
    Height = 429
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 4
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 970
    Height = 40
    Align = alTop
    Caption = #3619#3634#3618#3585#3634#3619#3626#3633#3656#3591' Lab/Xray Visit '#3629#3639#3656#3609
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    object cxLabel1: TcxLabel
      Left = 272
      Top = 7
      Caption = '...'
      Transparent = True
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 469
    Width = 970
    Height = 41
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      970
      41)
    object cxButton1: TcxButton
      Left = 883
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton4: TcxButton
      Left = 802
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3648#3621#3639#3629#3585
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton4Click
    end
    object cxLabel2: TcxLabel
      Left = 184
      Top = 6
      Caption = #3619#3634#3618#3585#3634#3619#3607#3637#3656#3648#3621#3639#3656#3629#3585' :'
      ParentColor = False
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -16
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 301
      Top = 4
      Caption = '-'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object cxButton2: TcxButton
      Left = 681
      Top = 8
      Width = 113
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3629#3639#3656#3609#3654
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 4
      Visible = False
      OnClick = cxButton2Click
    end
  end
  object cxGroupBox3: TcxGroupBox
    Left = 0
    Top = 40
    Align = alLeft
    Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3619#3633#3610#3610#3619#3636#3585#3634#3619
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    Height = 429
    Width = 185
    object cxGrid2: TcxGrid
      Left = 3
      Top = 18
      Width = 179
      Height = 402
      Align = alClient
      TabOrder = 0
      object cxGrid2DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = cxGrid2DBTableView1CellClick
        OnFocusedRecordChanged = cxGrid2DBTableView1FocusedRecordChanged
        DataController.DataSource = VisitDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.GroupByBox = False
        object cxGrid2DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDisplayText = cxGrid2DBTableView1Column1GetDisplayText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 37
        end
        object cxGrid2DBTableView1Column2: TcxGridDBColumn
          Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3619#3633#3610#3610#3619#3636#3585#3634#3619
          DataBinding.FieldName = 'vstdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.View = cavClassic
          HeaderAlignmentHorz = taCenter
          Width = 107
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = cxGrid2DBTableView1
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 185
    Top = 40
    Width = 785
    Height = 429
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 429
    ClientRectRight = 785
    ClientRectTop = 27
    object cxTabSheet1: TcxTabSheet
      Caption = 'LAB'
      ImageIndex = 0
      OnShow = cxTabSheet1Show
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = #3619#3634#3618#3585#3634#3619' Lab'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 0
        Height = 402
        Width = 785
        object cxGrid1: TcxGrid
          Left = 3
          Top = 18
          Width = 779
          Height = 375
          Align = alClient
          TabOrder = 0
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellClick = cxGrid1DBTableView1CellClick
            DataController.DataSource = LabResultDS
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.GroupByBox = False
            OnCustomDrawGroupCell = cxGrid1DBTableView1CustomDrawGroupCell
            object cxGrid1DBTableView1Column6: TcxGridDBColumn
              DataBinding.FieldName = 'lab_items_sub_group_name'
              OnGetDisplayText = cxGrid1DBTableView1Column6GetDisplayText
              Width = 75
              IsCaptionAssigned = True
            end
            object cxGrid1DBTableView1Column5: TcxGridDBColumn
              Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
              DataBinding.FieldName = 'vstdate'
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object cxGrid1DBTableView1Column1: TcxGridDBColumn
              Caption = 'Lab Item Name'
              DataBinding.FieldName = 'lab_items_name'
              HeaderAlignmentHorz = taCenter
              Options.Editing = False
              Width = 148
            end
            object cxGrid1DBTableView1Column2: TcxGridDBColumn
              Caption = #3612#3621
              DataBinding.FieldName = 'lab_order_result'
              HeaderAlignmentHorz = taCenter
              Width = 156
            end
            object cxGrid1DBTableView1Column3: TcxGridDBColumn
              Caption = 'Note'
              DataBinding.FieldName = 'lab_order_remark'
              HeaderAlignmentHorz = taCenter
              Width = 192
            end
            object cxGrid1DBTableView1Column4: TcxGridDBColumn
              Caption = #3588#3656#3634#3611#3585#3605#3636
              DataBinding.FieldName = 'lab_items_normal_value'
              HeaderAlignmentHorz = taCenter
              Options.Editing = False
              Width = 145
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'X-Ray'
      ImageIndex = 1
      OnShow = cxTabSheet2Show
      object cxGroupBox2: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = #3619#3634#3618#3585#3634#3619' X-Ray'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 0
        Height = 402
        Width = 785
        object cxGrid3: TcxGrid
          Left = 3
          Top = 18
          Width = 779
          Height = 375
          Align = alClient
          TabOrder = 0
          object cxGrid3DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellClick = cxGrid3DBTableView1CellClick
            DataController.DataSource = XrayResultDS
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
            object cxGrid3DBTableView1Column1: TcxGridDBColumn
              Caption = #3621#3635#3604#3633#3610
              OnGetDisplayText = cxGrid3DBTableView1Column1GetDisplayText
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Options.Editing = False
              Width = 47
            end
            object cxGrid3DBTableView1Column6: TcxGridDBColumn
              Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
              DataBinding.FieldName = 'vstdate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.ShowTime = False
              Properties.View = cavClassic
              HeaderAlignmentHorz = taCenter
              Width = 74
            end
            object cxGrid3DBTableView1Column2: TcxGridDBColumn
              Caption = 'X-Ray Item Name'
              DataBinding.FieldName = 'xray_items_name'
              HeaderAlignmentHorz = taCenter
              Width = 175
            end
            object cxGrid3DBTableView1Column5: TcxGridDBColumn
              Caption = #3607#3656#3634
              DataBinding.FieldName = 'xray_t_name'
              HeaderAlignmentHorz = taCenter
              Width = 128
            end
            object cxGrid3DBTableView1Column3: TcxGridDBColumn
              Caption = #3612#3621
              DataBinding.FieldName = 'resultx'
              HeaderAlignmentHorz = taCenter
              Width = 198
            end
            object cxGrid3DBTableView1Column4: TcxGridDBColumn
              Caption = 'Note'
              DataBinding.FieldName = 'xray_note'
              HeaderAlignmentHorz = taCenter
              Width = 181
            end
          end
          object cxGrid3Level1: TcxGridLevel
            GridView = cxGrid3DBTableView1
          end
        end
      end
    end
  end
  object LabItemsCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 440
    Top = 112
  end
  object LabItemsDS: TDataSource
    DataSet = LabItemsCDS
    Left = 496
    Top = 120
  end
  object LabResultCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 416
    Top = 184
  end
  object LabResultDS: TDataSource
    DataSet = LabResultCDS
    Left = 472
    Top = 192
  end
  object VisitCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 72
    Top = 96
  end
  object VisitDS: TDataSource
    DataSet = VisitCDS
    Left = 112
    Top = 96
  end
  object XrayResultCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 392
    Top = 336
  end
  object XrayResultDS: TDataSource
    DataSet = XrayResultCDS
    Left = 448
    Top = 344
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
    Left = 320
    Top = 96
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A00540048004F0053007800500043006800650063006B005500
      7000500072006F006700720061006D0045006E0074007200790046006F007200
      6D00010048004F0053007800500043006800650063006B005500700050007200
      6F006700720061006D0045006E0074007200790046006F0072006D0001000D00
      0A006300780042007500740074006F006E00310001001B0E340E140E01000D00
      0A006300780042007500740074006F006E00330001001A0E310E190E170E360E
      010E01000D000A004A0076004E0061007600500061006E0065006C0048006500
      6100640065007200310001005000610063006B006100670065002000150E230E
      270E080E2A0E380E020E200E320E1E0E01000D000A0063007800470072006F00
      7500700042006F00780031000100230E320E220E250E300E400E2D0E350E220E
      140E410E1E0E470E040E400E010E080E01000D000A00630078004C0061006200
      65006C0031000100270E310E190E170E350E480E01000D000A00630078004C00
      6100620065006C00320001005000610063006B0061006700650001000D000A00
      630078004C006100620065006C00330001001B0E350E01000D000A0063007800
      4C006100620065006C00350001002A0E480E270E190E250E140E01000D000A00
      630078004C006100620065006C0036000100250001000D000A00630078004C00
      6100620065006C0037000100230E320E040E320E230E320E220E010E320E230E
      230E270E210E01000D000A00630078004400420043006800650063006B004200
      6F00780031000100220E010E400E250E340E010E010E320E230E430E0A0E490E
      01000D000A00630078004C006100620065006C003800010049006E0063006F00
      6D00650001000D000A006300780042007500740074006F006E0034000100400E
      250E370E2D0E010E230E320E220E010E320E230E01000D000A00630078004400
      420043006800650063006B0042006F00780032000100410E220E010E430E1A0E
      20004C00610062002000150E320E210E2B0E490E2D0E070E150E230E270E080E
      01000D000A0063007800470072006F007500700042006F00780032000100230E
      320E220E010E320E230E1A0E230E340E010E320E230E01000D000A0063007800
      470072006F007500700042006F00780033000100230E320E220E010E320E230E
      150E230E270E080E01000D000A00630078004700720069006400330044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      31000100250E330E140E310E1A0E01000D000A00630078004700720069006400
      3300440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0032000100230E320E220E010E320E230E150E230E270E080E0100
      0D000A006300780043006800650063006B0042006F00780031000100170E310E
      490E070E2B0E210E140E01000D000A0063007800470072006900640032004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0031000100250E330E140E310E1A0E01000D000A0063007800470072006900
      64003200440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00320001002B0E490E2D0E070E150E230E270E080E01000D00
      0A004E0031000100250E1A0E230E320E220E010E320E230E01000D000A004E00
      32000100250E1A0E230E320E220E010E320E230E01000D000A00630078004200
      7500740074006F006E00350001004C006F00670001000D000A00730074004800
      69006E00740073005F0055006E00690063006F00640065000D000A0073007400
      44006900730070006C00610079004C006100620065006C0073005F0055006E00
      690063006F00640065000D000A007300740046006F006E00740073005F005500
      6E00690063006F00640065000D000A00540048004F0053007800500043006800
      650063006B0055007000500072006F006700720061006D0045006E0074007200
      790046006F0072006D0001004D0053002000530061006E007300200053006500
      72006900660001000D000A004A0076004E0061007600500061006E0065006C00
      480065006100640065007200310001004D0053002000530061006E0073002000
      5300650072006900660001000D000A00730074004D0075006C00740069004C00
      69006E00650073005F0055006E00690063006F00640065000D000A0073007400
      44006C0067007300430061007000740069006F006E0073005F0055006E006900
      63006F00640065000D000A005700610072006E0069006E006700010057006100
      72006E0069006E00670001000D000A004500720072006F007200010045007200
      72006F00720001000D000A0049006E0066006F0072006D006100740069006F00
      6E00010049006E0066006F0072006D006100740069006F006E0001000D000A00
      43006F006E006600690072006D00010043006F006E006600690072006D000100
      0D000A005900650073000100260059006500730001000D000A004E006F000100
      26004E006F0001000D000A004F004B0001004F004B0001000D000A0043006100
      6E00630065006C000100430061006E00630065006C0001000D000A0041006200
      6F007200740001002600410062006F007200740001000D000A00520065007400
      72007900010026005200650074007200790001000D000A00490067006E006F00
      7200650001002600490067006E006F007200650001000D000A0041006C006C00
      0100260041006C006C0001000D000A004E006F00200054006F00200041006C00
      6C0001004E0026006F00200074006F00200041006C006C0001000D000A005900
      65007300200054006F00200041006C006C000100590065007300200074006F00
      2000260041006C006C0001000D000A00480065006C0070000100260048006500
      6C00700001000D000A007300740053007400720069006E00670073005F005500
      6E00690063006F00640065000D000A00730074004F0074006800650072005300
      7400720069006E00670073005F0055006E00690063006F00640065000D000A00
      630078004400420043006800650063006B0042006F00780031002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      43006800650063006B00650064000100540072007500650001000D000A006300
      78004400420043006800650063006B0042006F00780031002E00500072006F00
      70006500720074006900650073002E0044006900730070006C00610079005500
      6E0063006800650063006B00650064000100460061006C007300650001000D00
      0A0063007800440042004C006F006F006B007500700043006F006D0062006F00
      42006F00780033002E00500072006F0070006500720074006900650073002E00
      4B00650079004600690065006C0064004E0061006D0065007300010069006E00
      63006F006D00650001000D000A0063007800440042004C006F006F006B007500
      700043006F006D0062006F0042006F00780033002E00500072006F0070006500
      720074006900650073002E004C006900730074004600690065006C0064004E00
      61006D006500730001006E0061006D00650001000D000A006300780044004200
      43006800650063006B0042006F00780032002E00500072006F00700065007200
      74006900650073002E0044006900730070006C00610079004300680065006300
      6B00650064000100540072007500650001000D000A0063007800440042004300
      6800650063006B0042006F00780032002E00500072006F007000650072007400
      6900650073002E0044006900730070006C006100790055006E00630068006500
      63006B00650064000100460061006C007300650001000D000A00630078004700
      7200690064003300440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032002E00500072006F0070006500720074006900
      650073002E004B00650079004600690065006C0064004E0061006D0065007300
      0100690063006F006400650001000D000A006300780047007200690064003300
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0032002E00500072006F0070006500720074006900650073002E004C00
      6900730074004600690065006C0064004E0061006D006500730001006E006100
      6D00650001000D000A0063007800470072006900640033004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032002E00
      500072006F00700065007200740069006500730043006C006100730073004E00
      61006D00650001005400630078004C006F006F006B007500700043006F006D00
      62006F0042006F007800500072006F0070006500720074006900650073000100
      0D000A006300780043006800650063006B0042006F00780031002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      43006800650063006B00650064000100540072007500650001000D000A006300
      780043006800650063006B0042006F00780031002E00500072006F0070006500
      720074006900650073002E0044006900730070006C006100790055006E006300
      6800650063006B00650064000100460061006C007300650001000D000A006300
      780047007200690064003200440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0032002E00500072006F00700065007200
      74006900650073002E004B00650079004600690065006C0064004E0061006D00
      65007300010064006500700063006F006400650001000D000A00630078004700
      7200690064003200440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032002E00500072006F0070006500720074006900
      650073002E004C006900730074004600690065006C0064004E0061006D006500
      730001006400650070006100720074006D0065006E00740001000D000A006300
      780047007200690064003200440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0032002E00500072006F00700065007200
      740069006500730043006C006100730073004E0061006D006500010054006300
      78004C006F006F006B007500700043006F006D0062006F0042006F0078005000
      72006F00700065007200740069006500730001000D000A004A00760052006500
      7100750069007200650064004600690065006C006400560061006C0069006400
      610074006F00720031002E004500720072006F0072004D006500730073006100
      670065000100220E310E070E440E210E480E010E230E2D0E010E0A0E370E480E
      2D0E410E1E0E470E040E400E010E080E01000D000A004A007600520065007100
      750069007200650064004600690065006C006400560061006C00690064006100
      74006F00720032002E004500720072006F0072004D0065007300730061006700
      65000100220E310E070E440E210E480E010E230E2D0E010E230E320E040E320E
      01000D000A00730074004C006F00630061006C00650073005F0055006E006900
      63006F00640065000D000A007300740043006F006C006C006500630074006900
      6F006E0073005F0055006E00690063006F00640065000D000A00630078004400
      42004C006F006F006B007500700043006F006D0062006F0042006F0078003300
      2E00500072006F0070006500720074006900650073002E004C00690073007400
      43006F006C0075006D006E0073005B0030005D002E0043006100700074006900
      6F006E0001006E0061006D00650001000D000A00630078004700720069006400
      3300440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0032002E00500072006F0070006500720074006900650073002E00
      4C0069007300740043006F006C0075006D006E0073005B0030005D002E004300
      61007000740069006F006E0001006E0061006D00650001000D000A0063007800
      47007200690064003200440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0032002E00500072006F007000650072007400
      6900650073002E004C0069007300740043006F006C0075006D006E0073005B00
      30005D002E00430061007000740069006F006E00010064006500700061007200
      74006D0065006E00740001000D000A0073007400430068006100720053006500
      740073005F0055006E00690063006F00640065000D000A00540048004F005300
      7800500043006800650063006B0055007000500072006F006700720061006D00
      45006E0074007200790046006F0072006D000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004A0076004E006100
      7600500061006E0065006C004800650061006400650072003100010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00}
  end
end
