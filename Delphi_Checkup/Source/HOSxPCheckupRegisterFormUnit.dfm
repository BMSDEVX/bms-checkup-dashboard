object HOSxPCheckupRegisterForm: THOSxPCheckupRegisterForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupRegisterForm'
  ClientHeight = 518
  ClientWidth = 1212
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    1212
    518)
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 1212
    Height = 40
    Align = alTop
    Caption = #3607#3632#3648#3610#3637#3618#3609#3648#3623#3594#3624#3634#3626#3605#3619#3660#3611#3657#3629#3591#3585#3633#3609' '#3649#3621#3632#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    DesignSize = (
      1212
      40)
    object cxButton2: TcxButton
      Left = 1023
      Top = 9
      Width = 89
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Excel'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        00000000000000000000AAB079FF899C5CFF68883EFF46721FFF000000000000
        00000000000000000000000000000000000000000000B4B37DFF93A161FF728C
        45FF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF46721FFF517A2CFF7395
        56FF5C833AFF46721FFF5C833AFF739556FF517A2CFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF46721FFF5C833AFFFFFF
        FFFFD1DCC7FF46721FFFE8EDE3FFF3F6F1FF517A2CFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFFADC1
        9CFFFFFFFFFF96AF80FFFFFFFFFFA2B88EFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF517A
        2CFFF3F6F1FFFFFFFFFFF3F6F1FF517A2CFF46721FFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF46721FFF46721FFF4672
        1FFFB9CAAAFFFFFFFFFFB9CAAAFF46721FFF46721FFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF46721FFF46721FFF517A
        2CFFF3F6F1FFFFFFFFFFF3F6F1FF517A2CFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFFA2B8
        8EFFFFFFFFFFADC19CFFFFFFFFFFA2B88EFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFFF3F6
        F1FFE8EDE3FF46721FFFDCE5D5FFF3F6F1FF46721FFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF46721FFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFFFFFFFFFFFFFFFFFFFFFFFFFF46721FFF46721FFF87A46EFF46721FFF4672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFFFAFAF8FFE9EDE2FFB5C4
        A2FF7D9C62FF87A46EFF46721FFF46721FFF46721FFF46721FFF000000004672
        1FFF46721FFF46721FFF46721FFF46721FFF46721FFF00000000000000000000
        000000000000FEFEFDFFA8B68AFF889F66FF678943FF46721FFF000000000000
        00000000000000000000000000000000000000000000}
      TabOrder = 0
      OnClick = cxButton2Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 477
    Width = 1212
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1212
      41)
    object cxButton4: TcxButton
      Left = 9
      Top = 7
      Width = 91
      Height = 25
      Caption = #3619#3634#3618#3621#3632#3648#3629#3637#3618#3604
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton4Click
    end
    object cxButton1: TcxButton
      Left = 1125
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton1Click
    end
    object cxButton5: TcxButton
      Left = 106
      Top = 7
      Width = 75
      Height = 25
      Caption = #3611#3619#3632#3623#3633#3605#3636
      OptionsImage.ImageIndex = 12
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = cxButton5Click
    end
    object cxButton6: TcxButton
      Left = 187
      Top = 7
      Width = 132
      Height = 25
      Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3629#3639#3656#3609#3654
      DropDownMenu = PopupMenu2
      Kind = cxbkOfficeDropDown
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 3
    end
    object cxProgressBar1: TcxProgressBar
      Left = 504
      Top = 6
      Anchors = [akLeft, akTop, akRight]
      Properties.AnimationRestartDelay = 1
      Properties.AnimationSpeed = 5
      TabOrder = 4
      Width = 519
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3649#3626#3604#3591#3619#3634#3618#3585#3634#3619
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    Style.Shadow = False
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    Height = 129
    Width = 1212
    object FirstDate: TcxDateEdit
      Left = 162
      Top = 23
      Properties.ShowTime = False
      Properties.View = cavClassic
      Properties.OnChange = FirstDatePropertiesChange
      TabOrder = 0
      Width = 121
    end
    object LastDate: TcxDateEdit
      Left = 311
      Top = 23
      Properties.ShowTime = False
      Properties.View = cavClassic
      Properties.OnChange = LastDatePropertiesChange
      TabOrder = 1
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 112
      Top = 24
      Caption = #3594#3656#3623#3591#3623#3633#3609#3607#3637#3656
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 289
      Top = 24
      Caption = #3606#3638#3591
      Transparent = True
    end
    object cxButton3: TcxButton
      Left = 768
      Top = 23
      Width = 74
      Height = 25
      Caption = #3588#3657#3609#3627#3634
      OptionsImage.ImageIndex = 8
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 4
      OnClick = cxButton3Click
    end
    object CompanyCheck: TcxCheckBox
      Left = 16
      Top = 54
      Caption = #3588#3657#3609#3605#3634#3617#3629#3591#3588#3660#3585#3619
      TabOrder = 5
      Transparent = True
    end
    object cxLookupComboBox1: TcxLookupComboBox
      Left = 125
      Top = 54
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_comp_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_comp_name'
        end>
      Properties.ListSource = BMSCheckupDM.ChkCompanyDS
      Properties.OnChange = cxLookupComboBox1PropertiesChange
      TabOrder = 6
      Width = 234
    end
    object ProjectCheck: TcxCheckBox
      Left = 16
      Top = 84
      Caption = #3588#3657#3609#3605#3634#3617#3650#3588#3619#3591#3585#3634#3619
      TabOrder = 7
      Transparent = True
    end
    object cxLookupComboBox2: TcxLookupComboBox
      Left = 125
      Top = 84
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_proj_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_proj_name'
        end>
      Properties.ListSource = BMSCheckupDM.ChkProjectDS
      Properties.OnChange = cxLookupComboBox2PropertiesChange
      TabOrder = 8
      Width = 234
    end
    object PackageCheck: TcxCheckBox
      Left = 376
      Top = 54
      Caption = #3588#3657#3609#3605#3634#3617' Package'
      TabOrder = 9
      Transparent = True
    end
    object cxLookupComboBox3: TcxLookupComboBox
      Left = 512
      Top = 54
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_prog_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_prog_name'
        end>
      Properties.ListOptions.SyncMode = True
      Properties.ListSource = BMSCheckupDM.ProgramDS
      Properties.OnChange = cxLookupComboBox3PropertiesChange
      TabOrder = 10
      Width = 241
    end
    object VisitStatusCheck: TcxCheckBox
      Left = 376
      Top = 84
      Caption = #3588#3657#3609#3605#3634#3617#3611#3619#3632#3648#3616#3607#3610#3619#3636#3585#3634#3619
      TabOrder = 11
      Transparent = True
    end
    object cxLookupComboBox4: TcxLookupComboBox
      Left = 512
      Top = 84
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_service_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_service_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.CkServiceTypeDS
      Properties.OnChange = cxLookupComboBox4PropertiesChange
      TabOrder = 12
      Width = 241
    end
    object cxSpinEdit1: TcxSpinEdit
      Left = 37
      Top = 23
      Properties.OnChange = cxSpinEdit1PropertiesChange
      TabOrder = 13
      Width = 65
    end
    object cxLabel3: TcxLabel
      Left = 20
      Top = 24
      Caption = #3611#3637
    end
    object cxComboBox1: TcxComboBox
      Left = 438
      Top = 24
      Properties.DropDownListStyle = lsFixedList
      Properties.IncrementalFiltering = True
      Properties.Items.Strings = (
        #3648#3611#3636#3604' visit '#3607#3633#3657#3591#3627#3617#3604
        #3648#3605#3619#3637#3618#3617#3626#3656#3591#3605#3619#3623#3592)
      Properties.ReadOnly = False
      Properties.OnChange = cxComboBox1PropertiesChange
      TabOrder = 15
      Text = #3648#3611#3636#3604' visit '#3607#3633#3657#3591#3627#3617#3604
      Width = 136
    end
    object cxCheckBox1: TcxCheckBox
      Left = 856
      Top = 24
      Caption = #3649#3626#3604#3591' Group Box'
      TabOrder = 16
      Transparent = True
      OnClick = cxCheckBox1Click
    end
    object cxSpinEdit2: TcxSpinEdit
      Left = 845
      Top = 54
      Properties.OnChange = cxSpinEdit2PropertiesChange
      TabOrder = 17
      Width = 52
    end
    object cxLabel14: TcxLabel
      Left = 976
      Top = 55
      Caption = #3611#3637
      Transparent = True
    end
    object ageCheckbox: TcxCheckBox
      Left = 763
      Top = 54
      Caption = #3629#3634#3618#3640#3619#3632#3627#3623#3656#3634#3591
      TabOrder = 19
      Transparent = True
    end
    object cxSpinEdit3: TcxSpinEdit
      Left = 923
      Top = 54
      Properties.OnChange = cxSpinEdit3PropertiesChange
      TabOrder = 20
      Width = 52
    end
    object cxLabel12: TcxLabel
      Left = 902
      Top = 55
      Caption = #3585#3633#3610
      Transparent = True
    end
    object sexCheckbox: TcxCheckBox
      Left = 763
      Top = 84
      Caption = #3648#3614#3624
      TabOrder = 22
      Transparent = True
    end
    object cxComboBox2: TcxComboBox
      Left = 814
      Top = 84
      Properties.DropDownListStyle = lsFixedList
      Properties.IncrementalFiltering = True
      Properties.OnChange = cxComboBox2PropertiesChange
      TabOrder = 23
      Width = 83
    end
    object cxTextEdit1: TcxTextEdit
      Left = 662
      Top = 24
      Properties.OnChange = cxTextEdit1PropertiesChange
      TabOrder = 24
      Width = 99
    end
    object cxLabel4: TcxLabel
      Left = 634
      Top = 25
      Caption = 'HN'
      Transparent = True
    end
    object cxComboBox3: TcxComboBox
      Left = 1068
      Top = 23
      Properties.DropDownListStyle = lsFixedList
      Properties.IncrementalFiltering = True
      Properties.OnChange = cxComboBox3PropertiesChange
      TabOrder = 26
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 981
      Top = 24
      Caption = #3626#3606#3634#3609#3632#3585#3634#3619#3605#3619#3623#3592
      Transparent = True
    end
    object cxButton8: TcxButton
      Left = 580
      Top = 23
      Width = 37
      Height = 25
      OptionsImage.ImageIndex = 6
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 28
      OnClick = cxButton8Click
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 169
    Width = 990
    Height = 308
    Align = alClient
    TabOrder = 3
    object cxGridDBTableView1: TcxGridDBTableView
      PopupMenu = PopupMenu3
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.InfoPanel.DisplayMask = '[RecordIndex] of [10]'
      Navigator.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = cxGridDBTableView1CellDblClick
      DataController.DataSource = CheckupDS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Images = cxImageList1
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGridDBColumn1: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        OnGetDisplayText = cxGridDBColumn1GetDisplayText
        Options.Editing = False
        Width = 40
      end
      object cxGridDBTableView1Column9: TcxGridDBColumn
        Caption = 'Pre Visit ID'
        DataBinding.FieldName = 'ckup_pre_visit_id'
        Width = 78
      end
      object cxGridDBTableView1Column10: TcxGridDBColumn
        Caption = #3626#3656#3591#3605#3619#3623#3592
        DataBinding.FieldName = 'visit'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Images = cxImageList1
        Properties.IncrementalFiltering = True
        Properties.Items = <
          item
            ImageIndex = 0
            Value = 0
          end
          item
            ImageIndex = 1
            Value = 1
          end>
        Properties.ShowDescriptions = False
        Width = 49
      end
      object cxGridDBColumn2: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3605#3619#3623#3592
        DataBinding.FieldName = 'vstdate'
        Width = 79
      end
      object cxGridDBColumn3: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'patient_hn'
        Width = 82
      end
      object cxGridDBTableView1Column6: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3614#3609#3633#3585#3591#3634#3609
        DataBinding.FieldName = 'emp_official_number'
        Width = 66
      end
      object cxGridDBTableView1Column7: TcxGridDBColumn
        Caption = #3626#3633#3591#3585#3633#3604
        DataBinding.FieldName = 'ckup_comp_name'
        Width = 115
      end
      object cxGridDBColumn6: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        Width = 152
      end
      object cxGridDBTableView1Column1: TcxGridDBColumn
        Caption = #3648#3614#3624
        DataBinding.FieldName = 'sex_name'
        Width = 52
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        Caption = #3629#3634#3618#3640
        DataBinding.FieldName = 'age'
        Width = 47
      end
      object cxGridDBTableView1Column3: TcxGridDBColumn
        Caption = 'CID'
        DataBinding.FieldName = 'cid'
        PropertiesClassName = 'TcxMaskEditProperties'
        Properties.EditMask = '0-0000-00000-00-0'
        Width = 128
      end
      object cxGridDBColumn4: TcxGridDBColumn
        Caption = 'Package'
        DataBinding.FieldName = 'ckup_prog_name'
        Width = 166
      end
      object cxGridDBColumn5: TcxGridDBColumn
        Caption = #3650#3588#3619#3591#3585#3634#3619
        DataBinding.FieldName = 'ckup_proj_name'
        Width = 141
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3585#3634#3619#3619#3633#3585#3625#3634
        DataBinding.FieldName = 'ptyname'
        Width = 130
      end
      object cxGridDBColumn7: TcxGridDBColumn
        Caption = #3611#3619#3632#3648#3616#3607#3585#3634#3619#3610#3619#3636#3585#3634#3619
        DataBinding.FieldName = 'ckup_service_type_name'
        Width = 119
      end
      object cxGridDBTableView1Column5: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632#3585#3634#3619#3605#3619#3623#3592
        DataBinding.FieldName = 'vn_status'
        Width = 98
      end
      object cxGridDBTableView1Column8: TcxGridDBColumn
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
        DataBinding.FieldName = 'ckup_result'
        Width = 61
      end
      object cxGridDBTableView1Column11: TcxGridDBColumn
        Caption = 'Digital Certificate'
        DataBinding.FieldName = 'digital_cert'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayChecked = 'Y'
        Properties.DisplayUnchecked = 'N'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'Y'
        Properties.ValueUnchecked = 'N'
        Width = 120
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxGroupBox2: TcxGroupBox
    Left = 998
    Top = 169
    Align = alRight
    Caption = #3585#3635#3621#3633#3591#3611#3619#3632#3617#3623#3621#3612#3621' HN'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 5
    Height = 308
    Width = 214
    object cxListView1: TcxListView
      Left = 3
      Top = 18
      Width = 208
      Height = 281
      Align = alClient
      Columns = <
        item
          Caption = 'HN'
          Width = 100
        end
        item
          Caption = 'Process'
          Width = 100
        end>
      ReadOnly = True
      TabOrder = 0
      ViewStyle = vsReport
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 990
    Top = 169
    Width = 8
    Height = 308
    AlignSplitter = salRight
    Control = cxGroupBox2
  end
  object GroupBoxPrint: TcxGroupBox
    Left = 873
    Top = 312
    Anchors = [akRight, akBottom]
    Caption = #3648#3605#3619#3637#3618#3617#3626#3656#3591#3605#3619#3623#3592
    DragMode = dmAutomatic
    Style.BorderStyle = ebsUltraFlat
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    Style.Shadow = False
    Style.TransparentBorder = True
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 4
    Height = 137
    Width = 292
    object cxLabel15: TcxLabel
      Left = 19
      Top = 71
      Caption = #3648#3588#3619#3639#3656#3629#3591#3614#3636#3617#3614#3660
      Transparent = True
    end
    object ComboPrint: TcxComboBox
      Left = 80
      Top = 67
      Properties.DropDownListStyle = lsFixedList
      Properties.IncrementalFiltering = True
      TabOrder = 1
      Width = 201
    end
    object LabOrderCheck: TcxCheckBox
      Left = 14
      Top = 18
      Caption = #3626#3633#3656#3591' LAB'
      TabOrder = 2
      Transparent = True
      OnClick = LabOrderCheckClick
    end
    object XrayOrderCheck: TcxCheckBox
      Left = 157
      Top = 19
      Caption = #3626#3633#3656#3591' X-Ray'
      TabOrder = 3
      Transparent = True
      OnClick = XrayOrderCheckClick
    end
    object cxButton7: TcxButton
      Left = 19
      Top = 97
      Width = 77
      Height = 25
      Caption = 'Task'
      DropDownMenu = PopupMenu1
      Kind = cxbkOfficeDropDown
      TabOrder = 4
    end
    object NoInputCheck: TcxCheckBox
      Left = 117
      Top = 97
      Caption = #3652#3617#3656#3649#3626#3604#3591#3627#3609#3657#3634#3592#3629#3585#3619#3629#3585#3586#3657#3629#3617#3641#3621
      TabOrder = 5
      Transparent = True
    end
    object SaleLabCheck: TcxCheckBox
      Left = 14
      Top = 41
      Caption = #3621#3604#3619#3634#3588#3634' LAB'
      TabOrder = 6
      Transparent = True
      OnClick = SaleLabCheckClick
    end
    object SaleXrayCheck: TcxCheckBox
      Left = 157
      Top = 41
      Caption = #3621#3604#3619#3634#3588#3634' X-Ray'
      TabOrder = 7
      Transparent = True
      OnClick = SaleXrayCheckClick
    end
  end
  object CheckupCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 376
    Top = 272
  end
  object CheckupDS: TDataSource
    DataSet = CheckupCDS
    Left = 448
    Top = 280
  end
  object PopupMenu1: TPopupMenu
    Left = 936
    Top = 224
    object N1: TMenuItem
      Caption = #3626#3656#3591#3605#3619#3623#3592#3607#3640#3585#3619#3634#3618#3585#3634#3619
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3629#3639#3656#3609#3654' '#3607#3640#3585#3619#3634#3618#3585#3634#3619
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3629#3639#3656#3609#3654' '#3648#3593#3614#3634#3632#3619#3634#3618#3585#3634#3619#3607#3637#3656#3648#3621#3639#3629#3585
      OnClick = N3Click
    end
    object N7: TMenuItem
      Caption = #3618#3585#3648#3621#3636#3585' '#3648#3605#3619#3637#3618#3617#3626#3656#3591#3605#3619#3623#3592' '#3619#3634#3618#3585#3634#3619#3607#3637#3656#3648#3621#3639#3629#3585
      OnClick = N7Click
    end
    object labxray1: TMenuItem
      Caption = #3626#3656#3591#3629#3629#3585#3652#3615#3621#3660' lab, xray '#3616#3634#3618#3609#3629#3585
      OnClick = labxray1Click
    end
    object MobileLink: TMenuItem
      Caption = #3626#3656#3591' Mobile Link '#3619#3634#3618#3585#3634#3619#3607#3637#3656#3648#3621#3639#3629#3585
      Visible = False
      OnClick = MobileLinkClick
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 408
    Top = 400
    object N4: TMenuItem
      Caption = #3614#3639#3617#3614#3660#3607#3640#3585#3619#3634#3618#3585#3634#3619
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #3614#3636#3617#3614#3660#3648#3593#3614#3634#3632#3619#3634#3618#3585#3634#3619#3607#3637#3656#3648#3621#3639#3629#3585
      OnClick = N5Click
    end
    object labxray2: TMenuItem
      Caption = #3609#3635#3648#3586#3657#3634#3652#3615#3621#3660#3612#3621' lab, xray '#3616#3634#3618#3609#3629#3585
      OnClick = labxray2Click
    end
  end
  object PopupMenu3: TPopupMenu
    Left = 856
    Top = 224
    object PackageCheckup1: TMenuItem
      Caption = #3618#3585#3648#3621#3636#3585' Package Checkup'
      OnClick = PackageCheckup1Click
    end
    object Package1: TMenuItem
      Caption = #3618#3585#3648#3621#3636#3585' Package Visit'
      OnClick = Package1Click
    end
    object N6: TMenuItem
      Caption = '-'
    end
  end
  object JvFormStorage1: TJvFormStorage
    AppStorage = BMSCheckupDM.JvAppIniFileStorage1
    AppStoragePath = '%FORM_NAME%\'
    Options = []
    StoredProps.Strings = (
      'ComboPrint.ItemIndex'
      'NoInputCheck.Checked'
      'LabOrderCheck.Checked'
      'XrayOrderCheck.Checked'
      'cxCheckBox1.Checked'
      'SaleLabCheck.Checked'
      'SaleXrayCheck.Checked')
    StoredValues = <>
    Left = 568
    Top = 264
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    Height = 24
    Width = 24
    FormatVersion = 1
    DesignInfo = 12583496
    ImageInfo = <
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000012000000140000
          0014000000140000001400000014000000140000001400000014000000120000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000029000025D4000065FE000065FF0000
          62FF000060FF00005DFF00005AFF000058FF000055FF000052FF00004EFE0000
          1BD4000000290000000000000000000000000000000000000000000000000000
          000000000000000000000000000000001EC40000C4FF0000C1FF0000BDFF0000
          BAFF0000B6FF0000B3FF0000AFFF0000ACFF0000A9FF0000A5FF00009CFF0000
          8FFF000015C40000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000050F00000CCFF0000C5FF0000C3FF0000
          BEFF0000C5FF0000C5FF0000C5FF0000C5FF0000BEFF0000C3FF0000C3FF0000
          98FF000038F00000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000053F10000D1FF0000CBFF6969DBFFD8D8
          F1FF2323CBFF0000CBFF0000CBFF2323CBFFD8D8F1FF6969DBFF0000CBFF0000
          9EFF00003BF10000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000055F10000D6FF0000D2FF4141DDFFF7F7
          FDFFE2E2F6FF2323D1FF2323D1FFE2E2F6FFF7F7FDFF4141DDFF0000D2FF0000
          A3FF00003CF10000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000057F10000DBFF0000D8FF0000D8FF4848
          E4FFF7F7FDFFE2E2F7FFE2E2F7FFF7F7FDFF4848E4FF0000D8FF0000D8FF0000
          A8FF00003EF10000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000059F10000E0FF0000DFFF0000DFFF0000
          DFFF6666E9FFFFFFFFFFFFFFFFFF6666E9FF0000DFFF0000DFFF0000DFFF0000
          ADFF000040F10000000000000000000000000000000000000000000000000000
          000000000000000000000000000000005BF10000E5FF0000E5FF0000E5FF2323
          E6FFE2E2FAFFF7F7FEFFF7F7FEFFE2E2FAFF2323E6FF0000E5FF0000E5FF0000
          B2FF000042F10000000000000000000000000000000000000000000000000000
          000000000000000000000000000000005DF10000EAFF0000EBFF2121ECFFE2E2
          FBFFF7F7FEFF4848F1FF4848F1FFF7F7FEFFE2E2FBFF2121ECFF0000EBFF0000
          B7FF000044F10000000000000000000000000000000000000000000000000000
          000000000000000000000000000000005FF10000EFFF0000F1FF6767F7FFF6F6
          FEFF4848F6FF0000F1FF0000F1FF4848F6FFF6F6FEFF6767F7FF0000F1FF0000
          BCFF000046F10000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000060F10000F4FF0000F8FF0000F8FF0E0E
          F8FF0000F8FF0000F8FF0000F8FF0000F8FF0E0EF8FF0000F8FF0000F7FF0000
          BFFF000048F10000000000000000000000000000000000000000000000000000
          000000000000000000000000000000005AF00000F9FF0000F7FF0000F5FF0000
          F3FF0000F0FF0000EDFF0000EAFF0000E8FF0000E5FF0000E2FF0000D6FF0000
          C2FF000048F00000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000017C40000D8FF0000F7FF0000F4FF0000
          F0FF0000ECFF0000E9FF0000E4FF0000E0FF0000DBFF0000D7FF0000D2FF0000
          BDFF000017C40000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000002900001FD400005CFE000068FF0000
          72FF00007CFF000086FF000085FF00007AFF000070FF000065FF00005AFE0000
          1ED4000000290000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000011000000140000
          0014000000140000001400000014000000140000001400000014000000110000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000011E1E1E2E343434513E3E3E614747476E4B4B
          4B745252527F5152517F5152517F5252527F4B4B4B744747476F3F3F3F623535
          35521E1E1E2F0000000100000000000000000000000000000000000000000000
          00000000000000000000000000001717172329292940313332504C625594549F
          71EB3FB06AFD34B164FE35B165FE44AE6EFC58946FDC424F4779323333502929
          2940171717230000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000001030206206C409831B569FE31B6
          69FF31B669FF31B669FF31B669FF31B669FF31B669FF30AE64F416472B640000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000001000220814CB12EBA6EFF2EBA6EFF2EBA
          6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EB96EFE1451
          306F000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000135433722CBE72FF2CBE72FF2CBE72FF2CBE
          72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2BBB
          70FB072114310000000000000000000000000000000000000000000000000000
          000000000000000000000104030926B36DEC29C177FF29C177FF29C177FF29C1
          77FF74D6A6FF9CE2BFFF2BC277FF29C177FF29C177FF29C177FF29C177FF29C1
          77FF1C8652B10000000000000000000000000000000000000000000000000000
          000000000000000000000A35214E27C57BFF27C57BFF27C57BFF2DC77EFFA5E6
          C7FFFEFEFEFFFFFFFFFFAFE9CEFF2AC67CFF27C57BFF27C57BFF27C57BFF27C5
          7BFF26C179FA0107050E00000000000000000000000000000000000000000000
          0000000000000000000012643F7F25C97FFF25C97FFF41D08FFFD2F3E4FFFFFF
          FFFFF8FDFBFFF7FDFAFFFFFFFFFFB6ECD3FF29CA81FF25C97FFF25C97FFF25C9
          7FFF25C97FFF0724173A00000000000000000000000000000000000000000000
          000000000000000000001571488C23CC82FF23CC82FF73DFB0FFFEFEFEFFE2F8
          EFFF4DD69AFF53D79DFFF0FBF7FFFFFFFFFFBCEFD8FF2ACD86FF23CC82FF23CC
          82FF25CD83FF082E1E4700000000000000000000000000000000000000000000
          000000000000000000001461407822CF86FF21CF85FF21CF85FF6DDFAFFF32D2
          8FFF21CF85FF21CF85FF4CD89DFFEDFBF5FFFFFFFFFFC2F1DDFF2AD08AFF21CF
          85FF2BD28AFF0621153300000000000000000000000000000000000000000000
          00000000000000000000072C1D3F30D691FF20D189FF20D189FF20D189FF20D1
          89FF20D189FF20D189FF20D189FF45D99CFFE9FAF3FFF7FDFBFF49DA9FFF20D1
          89FF2FCC8AF30104020700000000000000000000000000000000000000000000
          000000000000000000000001010232BD83DC1ED48BFF1ED48BFF1ED48BFF1ED4
          8BFF1ED48BFF1ED48BFF1ED48BFF1ED48BFF3EDA9CFF54DEA7FF1ED48BFF24D5
          8EFF21845B9A0000000000000000000000000000000000000000000000000000
          00000000000000000000000000000D422D503BDC9AFE1DD68EFF1DD68EFF1DD6
          8EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF40D1
          95EF03140D1B0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000001C7250833FDF9FFF1BD890FF1BD8
          90FF1BD890FF1BD890FF1BD890FF1BD890FF1BD890FF1ED891FF48DB9FF70C3B
          2846000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000012563C6448D79CF03CE0
          9FFF1CD992FF1BD992FF1BD992FF21DA94FF45E2A3FF40C18DD8082D1F370000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000020B0711135E
          426D359E74B03FB787CC3EB484C82E9169A20D48325500020204000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end>
  end
  object ExportOutLabXrayCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 264
    Top = 224
  end
end
