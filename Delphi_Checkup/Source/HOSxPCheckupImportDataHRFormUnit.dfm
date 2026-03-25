object HOSxPCheckupImportDataHRForm: THOSxPCheckupImportDataHRForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupImportDataHRForm'
  ClientHeight = 510
  ClientWidth = 999
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    999
    510)
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 999
    Height = 40
    Align = alTop
    Caption = #3585#3619#3629#3591#3586#3657#3629#3617#3641#3621' HR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ImageIndex = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 469
    Width = 999
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      999
      41)
    object cxButton1: TcxButton
      Left = 912
      Top = 9
      Width = 75
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton4: TcxButton
      Left = 11
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Excel'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424DB60700000000000036000000280000001800000014000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000AAB0
        79FF899C5CFF68883EFF46721FFF000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000B4B37DFF93A161FF728C45FF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF517A2CFF739556FF5C833AFF46721FFF5C83
        3AFF739556FF517A2CFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF5C833AFFFFFFFFFFD1DCC7FF46721FFFE8ED
        E3FFF3F6F1FF517A2CFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFFADC19CFFFFFFFFFF96AF80FFFFFF
        FFFFA2B88EFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF517A2CFFF3F6F1FFFFFFFFFFF3F6
        F1FF517A2CFF46721FFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF46721FFFB9CAAAFFFFFFFFFFB9CA
        AAFF46721FFF46721FFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF517A2CFFF3F6F1FFFFFFFFFFF3F6
        F1FF517A2CFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFFA2B88EFFFFFFFFFFADC19CFFFFFF
        FFFFA2B88EFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFFF3F6F1FFE8EDE3FF46721FFFDCE5
        D5FFF3F6F1FF46721FFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000046721FFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFFFFFFFFFFFFFFFFFFFFFF
        FFFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000000000000041691DEB46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        000000000000605B54652E3026424A533881718E4DFF46721FFF41691DEB4672
        1FFF46721FFF46721FFF46721FFF0000000046721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF00000000000000000000000000000000000000000000
        0000000000006B6660706B6661706B666170F4E8DCFFF4E9DDFF3D3C3549A8B6
        8AFF889F66FF678943FF46721FFF000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000}
      TabOrder = 1
      OnClick = cxButton4Click
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 137
    Width = 999
    Height = 332
    Align = alClient
    TabOrder = 2
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        OnGetDataText = cxGrid1DBTableView1Column1GetDataText
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Options.Focusing = False
        Width = 54
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'hn'
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object cxGrid1DBTableView1Column11: TcxGridDBColumn
        Caption = 'Official Number'
        DataBinding.FieldName = 'emp_official_number'
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3588#3635#3609#3635#3627#3609#3657#3634
        DataBinding.FieldName = 'emp_prename'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object cxGrid1DBTableView1Column9: TcxGridDBColumn
        Caption = #3594#3639#3656#3629
        DataBinding.FieldName = 'emp_first_name'
        HeaderAlignmentHorz = taCenter
        Width = 101
      end
      object cxGrid1DBTableView1Column10: TcxGridDBColumn
        Caption = #3626#3585#3640#3621
        DataBinding.FieldName = 'emp_last_name'
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = #3629#3634#3618#3640
        DataBinding.FieldName = 'age'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object cxGrid1DBTableView1Column7: TcxGridDBColumn
        Caption = 'CID'
        DataBinding.FieldName = 'emp_cid'
        PropertiesClassName = 'TcxMaskEditProperties'
        Properties.EditMask = '0-0000-00000-00-0;1;#'
        HeaderAlignmentHorz = taCenter
        Width = 114
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3648#3586#3605'/'#3613#3656#3634#3618
        DataBinding.FieldName = 'emp_dep_name'
        HeaderAlignmentHorz = taCenter
        Width = 182
      end
      object cxGrid1DBTableView1Column8: TcxGridDBColumn
        Caption = #3605#3635#3649#3627#3609#3656#3591
        DataBinding.FieldName = 'emp_position_name'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632#3585#3634#3619#3607#3635#3591#3634#3609
        DataBinding.FieldName = 'emp_status_name'
        Width = 85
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
    Caption = #3605#3633#3623#3585#3619#3629#3591
    TabOrder = 3
    Height = 97
    Width = 999
    object cxComboBox1: TcxComboBox
      Left = 80
      Top = 24
      TabOrder = 0
      Width = 177
    end
    object cxComboBox3: TcxComboBox
      Left = 756
      Top = 24
      TabOrder = 1
      Visible = False
      Width = 173
    end
    object cxCheckBox1: TcxCheckBox
      Left = 700
      Top = 24
      Caption = #3585#3629#3591
      TabOrder = 2
      Transparent = True
      Visible = False
    end
    object cxCheckBox2: TcxCheckBox
      Left = 11
      Top = 24
      Caption = #3648#3586#3605'/'#3613#3656#3634#3618
      TabOrder = 3
      Transparent = True
    end
    object cxCheckBox3: TcxCheckBox
      Left = 11
      Top = 54
      Caption = #3629#3634#3618#3640
      TabOrder = 4
      Transparent = True
    end
    object cxSpinEdit1: TcxSpinEdit
      Left = 80
      Top = 54
      Properties.AssignedValues.MinValue = True
      TabOrder = 5
      Value = 1
      Width = 55
    end
    object cxLabel1: TcxLabel
      Left = 141
      Top = 55
      Caption = #3606#3638#3591
    end
    object cxSpinEdit2: TcxSpinEdit
      Left = 163
      Top = 54
      Properties.AssignedValues.MinValue = True
      TabOrder = 7
      Value = 100
      Width = 55
    end
    object cxCheckBox4: TcxCheckBox
      Left = 700
      Top = 54
      Caption = #3611#3637#3591#3610#3611#3619#3632#3617#3634#3603
      TabOrder = 8
      Transparent = True
      Visible = False
    end
    object cxSpinEdit3: TcxSpinEdit
      Left = 791
      Top = 54
      TabOrder = 9
      Visible = False
      Width = 74
    end
    object cxButton2: TcxButton
      Left = 288
      Top = 24
      Width = 97
      Height = 25
      Caption = #3588#3657#3609#3627#3634
      OptionsImage.ImageIndex = 8
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 10
      OnClick = cxButton2Click
    end
    object cxButton3: TcxButton
      Left = 288
      Top = 55
      Width = 97
      Height = 26
      Caption = #3609#3635#3648#3586#3657#3634#3586#3657#3629#3617#3641#3621
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 11
      OnClick = cxButton3Click
    end
    object cxLabel2: TcxLabel
      Left = 224
      Top = 55
      Caption = #3611#3637
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 396
      Top = 25
      Caption = #3592#3635#3609#3623#3609
      Transparent = True
    end
  end
  object cxProgressBar1: TcxProgressBar
    Left = 97
    Top = 272
    Anchors = [akLeft, akTop, akRight, akBottom]
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -53
    Style.Font.Name = 'MS Sans Serif'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 4
    Visible = False
    Width = 818
  end
  object cxLabel4: TcxLabel
    Left = 97
    Top = 246
    Caption = '---'
    Transparent = True
    Visible = False
  end
  object cxLabel5: TcxLabel
    Left = 97
    Top = 350
    Caption = '...'
    Transparent = True
    Visible = False
  end
  object cxLabel6: TcxLabel
    Left = 831
    Top = 350
    Caption = '0'
    Transparent = True
    Visible = False
  end
  object CDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 416
    Top = 288
  end
  object DS: TDataSource
    DataSet = CDS
    Left = 368
    Top = 272
  end
  object JvProgressDialog1: TJvProgressDialog
    Caption = #3585#3619#3640#3603#3634#3619#3629#3626#3633#3585#3588#3619#3641#3656' ... . .'
    ShowCancel = False
    Text = #3609#3635#3648#3586#3657#3634#3586#3657#3629#3617#3641#3621' HR .. . .'
    Left = 480
    Top = 88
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
