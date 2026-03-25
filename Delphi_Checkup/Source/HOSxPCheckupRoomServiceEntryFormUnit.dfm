object HOSxPCheckupRoomServiceEntryForm: THOSxPCheckupRoomServiceEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupRoomServiceEntryForm'
  ClientHeight = 453
  ClientWidth = 678
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 678
    Height = 40
    Align = alTop
    Caption = #3627#3657#3629#3591#3605#3619#3623#3592' '#3649#3621#3632#3619#3634#3618#3585#3634#3619#3610#3619#3636#3585#3634#3619#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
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
    Top = 412
    Width = 678
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      678
      41)
    object CloseButton: TcxButton
      Left = 592
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = CloseButtonClick
    end
    object DeleteButton: TcxButton
      Left = 10
      Top = 8
      Width = 75
      Height = 25
      Caption = #3621#3610
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = DeleteButtonClick
    end
    object SaveButton: TcxButton
      Left = 511
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = SaveButtonClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 105
    Width = 678
    Height = 307
    Align = alClient
    TabOrder = 2
    OnEnter = cxGrid1Enter
    ExplicitTop = 113
    ExplicitHeight = 299
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = RoomDS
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
        Options.Focusing = False
        Width = 40
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3610#3619#3636#3585#3634#3619#3605#3619#3623#3592
        DataBinding.FieldName = 'ckup_service_id'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.KeyFieldNames = 'ckup_service_id'
        Properties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.ListSource = ServiceDS
        HeaderAlignmentHorz = taCenter
        Width = 364
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = ' '#3627#3657#3629#3591#3605#3619#3623#3592
    TabOrder = 3
    ExplicitTop = 34
    Height = 65
    Width = 678
    object cxLabel1: TcxLabel
      Left = 46
      Top = 26
      Caption = #3627#3657#3629#3591#3605#3619#3623#3592
      Transparent = True
    end
    object cxLookupComboBox1: TcxLookupComboBox
      Left = 101
      Top = 26
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'depcode'
      Properties.ListColumns = <
        item
          FieldName = 'department'
        end>
      Properties.ListSource = BMSCheckupDM.KSKDepDS
      TabOrder = 1
      OnEnter = cxLookupComboBox1Enter
      Width = 271
    end
    object cxLookupComboBox2: TcxLookupComboBox
      Left = 462
      Top = 26
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'lab_room_id'
      Properties.ListColumns = <
        item
          FieldName = 'lab_room_name'
        end>
      Properties.ListSource = LabRoomDS
      TabOrder = 2
      Visible = False
      Width = 145
    end
    object cxLabel2: TcxLabel
      Left = 378
      Top = 26
      Caption = #3627#3657#3629#3591' Lab '#3618#3656#3629#3618
      Visible = False
    end
  end
  object RoomCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = RoomCDSBeforePost
    Left = 424
    Top = 136
  end
  object RoomDS: TDataSource
    DataSet = RoomCDS
    Left = 480
    Top = 136
  end
  object SErviceCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 184
    Top = 184
  end
  object ServiceDS: TDataSource
    DataSet = SErviceCDS
    Left = 240
    Top = 192
  end
  object LabRoomCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 360
    Top = 240
  end
  object LabRoomDS: TDataSource
    DataSet = LabRoomCDS
    Left = 424
    Top = 240
  end
  object JvValidators1: TJvValidators
    ValidationSummary = BMSCheckupDM.JvValidationSummary1
    ErrorIndicator = BMSCheckupDM.JvErrorIndicator1
    Left = 320
    Top = 168
    object JvRequiredFieldValidator1: TJvRequiredFieldValidator
      ControlToValidate = cxLookupComboBox1
      ErrorMessage = #3618#3633#3591#3652#3617#3656#3648#3621#3639#3629#3585#3627#3657#3629#3591#3605#3619#3623#3592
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
