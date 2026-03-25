object HOSxPCheckUpProgramEntryForm: THOSxPCheckUpProgramEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckUpProgramEntryForm'
  ClientHeight = 528
  ClientWidth = 1189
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
  object Splitter1: TSplitter
    Left = 297
    Top = 177
    Height = 310
    ExplicitLeft = 359
    ExplicitTop = 203
    ExplicitHeight = 278
  end
  object Panel1: TPanel
    Left = 0
    Top = 487
    Width = 1189
    Height = 41
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      1189
      41)
    object CloseButton: TcxButton
      Left = 1099
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = CloseButtonClick
    end
    object DeleteButton: TcxButton
      Left = 14
      Top = 6
      Width = 75
      Height = 25
      Caption = #3621#3610
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = DeleteButtonClick
    end
    object SaveButton: TcxButton
      Left = 1018
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = SaveButtonClick
    end
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 1189
    Height = 40
    Align = alTop
    Caption = 'Package '#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    DesignSize = (
      1189
      40)
    object cxButton5: TcxButton
      Left = 1108
      Top = 9
      Width = 66
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Log'
      OptionsImage.ImageIndex = 10
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton5Click
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3619#3634#3618#3621#3632#3648#3629#3637#3618#3604#3649#3614#3655#3588#3648#3585#3592
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    Height = 137
    Width = 1189
    object cxTextEdit1: TcxTextEdit
      Left = 613
      Top = 29
      TabOrder = 16
      Visible = False
      Width = 86
    end
    object cxDBSpinEdit1: TcxDBSpinEdit
      Left = 72
      Top = 58
      DataBinding.DataField = 'ckup_prog_year'
      DataBinding.DataSource = ProgramHeadDS
      Properties.MaxValue = 2600.000000000000000000
      Properties.MinValue = 2540.000000000000000000
      TabOrder = 0
      Width = 64
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 1020
      Top = 80
      DataBinding.DataField = 'ckup_prog_date'
      DataBinding.DataSource = ProgramHeadDS
      Properties.View = cavClassic
      TabOrder = 1
      Visible = False
      Width = 106
    end
    object cxLabel1: TcxLabel
      Left = 989
      Top = 80
      Caption = #3623#3633#3609#3607#3637#3656
      Transparent = True
      Visible = False
    end
    object cxLabel2: TcxLabel
      Left = 16
      Top = 29
      Caption = 'Package'
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 55
      Top = 59
      Caption = #3611#3637
      Transparent = True
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 652
      Top = 29
      DataBinding.DataField = 'ckup_prog_price'
      DataBinding.DataSource = ProgramHeadDS
      Properties.ReadOnly = False
      TabOrder = 2
      Width = 86
    end
    object cxLabel4: TcxLabel
      Left = 566
      Top = 29
      Caption = #3619#3634#3588#3634' Package'
      Transparent = True
    end
    object cxCurrencyEdit1: TcxCurrencyEdit
      Left = 795
      Top = 28
      TabOrder = 3
      OnKeyUp = cxCurrencyEdit1KeyUp
      Width = 54
    end
    object cxLabel5: TcxLabel
      Left = 753
      Top = 29
      Caption = #3626#3656#3623#3609#3621#3604
      Transparent = True
    end
    object cxLabel6: TcxLabel
      Left = 858
      Top = 29
      Caption = '%'
      Transparent = True
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 72
      Top = 28
      DataBinding.DataField = 'ckup_prog_name'
      DataBinding.DataSource = ProgramHeadDS
      ParentShowHint = False
      ShowHint = False
      TabOrder = 4
      OnKeyPress = cxDBTextEdit1KeyPress
      Width = 310
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 456
      Top = 28
      DataBinding.DataField = 'ckup_prog_icode'
      DataBinding.DataSource = ProgramHeadDS
      Properties.ReadOnly = True
      TabOrder = 5
      Width = 67
    end
    object cxLabel7: TcxLabel
      Left = 769
      Top = 59
      Caption = #3619#3634#3588#3634#3619#3634#3618#3585#3634#3619#3619#3623#3617
      Transparent = True
    end
    object cxCurrencyEdit2: TcxCurrencyEdit
      Left = 865
      Top = 55
      Properties.ReadOnly = True
      TabOrder = 6
      Width = 76
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 769
      Top = 79
      Caption = #3618#3585#3648#3621#3636#3585#3585#3634#3619#3651#3594#3657
      DataBinding.DataField = 'ckup_prog_active'
      DataBinding.DataSource = ProgramHeadDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'N'
      Properties.ValueGrayed = 'Y'
      Properties.ValueUnchecked = 'Y'
      TabOrder = 7
      Transparent = True
    end
    object cxButton4: TcxButton
      Left = 72
      Top = 90
      Width = 106
      Height = 25
      Caption = #3648#3621#3639#3629#3585#3619#3634#3618#3585#3634#3619
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 8
      OnClick = cxButton4Click
    end
    object cxButton1: TcxButton
      Left = 526
      Top = 28
      Width = 31
      Height = 25
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000000000000000001D0605
        04A10000005F0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000110F0CC59084
        78FF5D554CFD0000006D00000025000000250000002500000025000000250000
        002500000025000000250000001E000000000000000000000000181613D69D92
        86FFD2CCC6FF7A726AFF706D66FF7A7770FF7A7770FF7A7770FF7A7770FF7A77
        70FF7A7770FF7A7770FF726F69FE08070790000000000000000052514FEBC3BF
        B8FFBCB4ABFFDBD6D1FFA0988DFFB4AEA4FFA8A096FFA69F94FFAEA79DFFDAD7
        D2FFE7E5E1FFE7E5E1FFE7E5E1FF52514FEB00000000000000005C5C5CEEF9F9
        F7FFD2CFCBFFB6AEA5FFBAB1A5FFC6B795FFDED1B1FFE2D6B8FFCEBE9BFFABA1
        90FFE7E5E3FFF9F9F7FFF9F9F7FF5C5C5CEE00000000000000005E5E5EEEFEFE
        FEFFFEFEFEFFC8C4BEFFBFAB79FFDAC587FFE6D9A8FFE8DBACFFDDCB91FFC6AF
        71FFBCB5ACFFFEFEFEFFFEFEFEFF5E5E5EEE00000000000000005F5F5FEEFFFF
        FFFFFEFEFEFFBDB6ACFFC6A953FFDCC679FFE5D590FFE6D693FFDFCB80FFCCB1
        5CFFB1A385FFFAFAFAFFFFFFFFFF5F5F5FEE00000000000000005F5F5FEEFFFF
        FFFFFEFEFEFFC0B8ACFFCDB362FFDDC97BFFE3D286FFE3D082FFDBC46DFFC7A9
        46FFB5A581FFF9F8F8FFFFFFFFFF5F5F5FEE00000000000000005E5E5EEEFDFD
        FDFFFDFDFDFFDAD6D2FFCBB884FFE4D59EFFE8DBA4FFE9DBA5FFE5D69FFFD5C2
        89FFC9C2B6FFFDFDFDFFFDFDFDFF5E5E5EEE00000000000000005C5B5BEEF7F7
        F5FFF7F7F5FFECEBE9FFCAC1B1FFDACDAAFFF3EED9FFF4EEDAFFE3D8B8FFCABF
        A9FFE3E1DEFFF7F7F5FFF7F7F5FF5C5B5BEE0000000000000000555452EEE5E3
        DEFFE5E3DEFFE5E3DEFFD6D3CDFFCFCAC3FFD3C9B5FFD5CCB8FFD1CBC1FFD3CF
        CAFFE4E2DDFFE5E3DEFFE5E3DEFF555452EE000000000000000043413DEEB4AF
        A4FFB4AFA4FFB4AFA4FFB4AFA4FFB2ADA2FFAEA99FFFAFABA1FFB0ABA1FFB4AF
        A4FFB4AFA4FFB4AFA4FFB4AFA4FF43413DEE000000000000000030230DEE805D
        24FF805D24FF805D24FF805D24FF805D24FF805D24FF805D24FF805D24FF805D
        24FF805D24FF805D24FF805D24FF30230DEE00000000000000003A2C06EE9D76
        0FFF9D760FFF9D760FFF9D760FFF9D760FFF9D760FFF9D760FFF9D760FFF9D76
        0FFF9D760FFF9D760FFF9D760FFF3A2C06EE0000000000000000241A05D9BD9F
        41FFC7AB4CFFCAAE4BFFCCB04AFFCDB14AFFCDB14AFFCDB14AFFCDB14AFFCCB0
        4AFFCAAE4BFFC7AB4CFFBD9F41FF241A05D90000000000000000000000390C09
        01AD130F01B4151101B4171200B4171300B4181300B4181300B4171300B41712
        00B4151101B4140F01B40D0901AD0000003900000000}
      TabOrder = 17
      OnClick = cxButton1Click
    end
    object cxLabel9: TcxLabel
      Left = 382
      Top = 29
      Caption = #3619#3627#3633#3626#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
      Transparent = True
    end
    object cxDBCheckBox3: TcxDBCheckBox
      Left = 148
      Top = 57
      Caption = #3649#3618#3585#3619#3634#3618#3585#3634#3619#3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
      DataBinding.DataField = 'ckup_split_detail'
      DataBinding.DataSource = ProgramHeadDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Properties.OnEditValueChanged = cxDBCheckBox3PropertiesEditValueChanged
      TabOrder = 19
      Transparent = True
    end
    object cxDBCheckBox4: TcxDBCheckBox
      Left = 281
      Top = 57
      Caption = #3605#3619#3623#3592#3626#3629#3610' Order '#3585#3656#3629#3609#3626#3633#3656#3591
      DataBinding.DataField = 'ckup_check_order'
      DataBinding.DataSource = ProgramHeadDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      TabOrder = 20
      Transparent = True
    end
    object cxDBRadioGroup1: TcxDBRadioGroup
      Left = 488
      Top = 59
      Caption = ' '
      DataBinding.DataField = 'ckup_split_lab_option'
      DataBinding.DataSource = ProgramHeadDS
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3649#3618#3585#3605#3634#3617#3627#3657#3629#3591#3605#3619#3623#3592
          Value = 'DEP'
        end
        item
          Caption = #3649#3618#3585#3605#3634#3617#3610#3619#3636#3585#3634#3619#3605#3619#3623#3592
          Value = 'SEV'
        end>
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = 'UserSkin'
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
      TabOrder = 21
      Height = 62
      Width = 275
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 6
        Top = 0
        Caption = #3649#3618#3585#3651#3610' Lab   '#3648#3617#3639#3656#3629#3651#3609#3619#3634#3618#3585#3634#3619#3605#3619#3623#3592#3617#3637' Lab '#3648#3607#3656#3634#3609#3633#3657#3609
        DataBinding.DataField = 'ckup_split_lab_form'
        DataBinding.DataSource = ProgramHeadDS
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'Y'
        Properties.ValueUnchecked = 'N'
        TabOrder = 0
        Transparent = True
        OnClick = cxDBCheckBox2Click
      end
    end
    object cxDBRadioGroup2: TcxDBRadioGroup
      Left = 180
      Top = 87
      Alignment = alCenterCenter
      DataBinding.DataField = 'ckup_receive_charge'
      DataBinding.DataSource = ProgramHeadDS
      Enabled = False
      Properties.Columns = 2
      Properties.DefaultValue = 'N'
      Properties.Items = <
        item
          Caption = #3588#3636#3604#3648#3591#3636#3609#3648#3617#3639#3656#3629#3626#3633#3656#3591' Lab/XRay'
          Value = 'N'
        end
        item
          Caption = #3588#3636#3604#3648#3591#3636#3609#3648#3617#3639#3656#3629#3619#3633#3610' Lab/XRay'
          Value = 'Y'
        end>
      Properties.ReadOnly = False
      Style.BorderStyle = ebsNone
      TabOrder = 22
      Transparent = True
      Height = 30
      Width = 311
    end
    object cxGroupBox4: TcxGroupBox
      Left = 947
      Top = 20
      Caption = ' '
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = 'UserSkin'
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
      TabOrder = 23
      Height = 61
      Width = 230
      object cxLabel8: TcxLabel
        Left = 10
        Top = 22
        Caption = #3648#3614#3624#3607#3637#3656#3626#3633#3656#3591#3652#3604#3657
        Transparent = True
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 3
        Top = -3
        Caption = #3605#3619#3623#3592#3626#3629#3610#3648#3614#3624#3612#3641#3657#3619#3633#3610#3610#3619#3636#3585#3634#3619#3585#3656#3629#3609#3626#3633#3656#3591#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
        DataBinding.DataField = 'ckup_prog_use_sex'
        DataBinding.DataSource = ProgramHeadDS
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'Y'
        Properties.ValueUnchecked = 'N'
        Style.TransparentBorder = False
        TabOrder = 1
        Transparent = True
        OnClick = cxDBCheckBox5Click
      end
      object cxComboBox1: TcxComboBox
        Left = 73
        Top = 21
        Properties.IncrementalFiltering = True
        Properties.Items.Strings = (
          #3594#3634#3618
          #3627#3597#3636#3591)
        TabOrder = 2
        Width = 138
      end
    end
    object cxDBCheckBox6: TcxDBCheckBox
      Left = 771
      Top = 105
      Caption = #3611#3619#3632#3648#3616#3607#3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609' '
      DataBinding.DataField = 'ckup_prog_use_paidst'
      DataBinding.DataSource = ProgramHeadDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueGrayed = 'N'
      Properties.ValueUnchecked = 'N'
      Properties.OnChange = cxDBCheckBox6PropertiesChange
      Style.TransparentBorder = False
      TabOrder = 24
      Transparent = True
    end
    object cxDBLookupComboBox1: TcxDBLookupComboBox
      Left = 894
      Top = 102
      DataBinding.DataField = 'paidst'
      DataBinding.DataSource = ProgramHeadDS
      Enabled = False
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'paidst'
      Properties.ListColumns = <
        item
          FieldName = 'name'
        end>
      Properties.ListSource = paidstDS
      TabOrder = 25
      Width = 145
    end
  end
  object cxGroupBox2: TcxGroupBox
    Left = 300
    Top = 177
    Align = alClient
    Caption = #3619#3634#3618#3585#3634#3619#3610#3619#3636#3585#3634#3619
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 3
    Height = 310
    Width = 889
    object Splitter2: TSplitter
      Left = 369
      Top = 18
      Height = 283
      ExplicitLeft = 320
      ExplicitTop = 176
      ExplicitHeight = 100
    end
    object cxGrid1: TcxGrid
      Left = 3
      Top = 18
      Width = 366
      Height = 283
      Align = alLeft
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        PopupMenu = PopupService
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
        DataController.DataSource = ProgServDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid1DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 40
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          Caption = #3610#3619#3636#3585#3634#3619#3605#3619#3623#3592
          DataBinding.FieldName = 'ckup_service_id'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.ImmediatePost = True
          Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
          Properties.KeyFieldNames = 'ckup_service_id'
          Properties.ListColumns = <
            item
              FieldName = 'ckup_service_name'
            end>
          Properties.ListSource = serviceDS
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 262
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = #3626#3656#3591' HL7'
          DataBinding.FieldName = 'ckup_mobile_link'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Width = 54
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxGroupBox3: TcxGroupBox
      Left = 372
      Top = 18
      Align = alClient
      Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = 'UserSkin'
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
      TabOrder = 1
      Height = 283
      Width = 514
      object cxGrid3: TcxGrid
        Left = 3
        Top = 18
        Width = 508
        Height = 256
        Align = alClient
        TabOrder = 0
        object cxGrid3DBTableView1: TcxGridDBTableView
          PopupMenu = PopupItemsDelete
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = cxGrid3DBTableView1Editing
          DataController.DataSource = ProgramDetailDS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.GroupByBox = False
          object cxGrid3DBTableView1Column1: TcxGridDBColumn
            Caption = #3621#3635#3604#3633#3610
            OnGetDataText = cxGrid3DBTableView1Column1GetDataText
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Options.Focusing = False
            Width = 35
          end
          object cxGrid3DBTableView1Column2: TcxGridDBColumn
            Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
            DataBinding.FieldName = 'nondrug_icode'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'icode'
            Properties.ListColumns = <
              item
                FieldName = 'name'
              end>
            Properties.ListSource = nondrugDS
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Options.Focusing = False
            Width = 212
          end
          object cxGrid3DBTableView1Column5: TcxGridDBColumn
            Caption = #3594#3639#3656#3629#3619#3634#3618#3585#3634#3619
            DataBinding.FieldName = 'detail_item_code'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'code'
            Properties.ListColumns = <
              item
                FieldName = 'newname'
              end>
            Properties.ListSource = alldetailTypeDS
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Options.Focusing = False
            Width = 129
          end
          object cxGrid3DBTableView1Column3: TcxGridDBColumn
            Caption = #3611#3619#3632#3648#3616#3607#3619#3634#3618#3585#3634#3619
            DataBinding.FieldName = 'ckup_prog_detail_type_id'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_prog_detail_type_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_prog_detail_type_name'
              end>
            Properties.ListSource = BMSCheckupDM.ProgDetailTypeDS
            Options.Editing = False
            Options.Focusing = False
            Width = 93
          end
          object cxGrid3DBTableView1Column4: TcxGridDBColumn
            Caption = #3619#3627#3633#3626#3648#3594#3639#3656#3629#3617#3650#3618#3591
            DataBinding.FieldName = 'item_link_code'
            Width = 74
          end
        end
        object cxGrid3Level1: TcxGridLevel
          GridView = cxGrid3DBTableView1
        end
      end
      object cxCheckBox1: TcxCheckBox
        Left = 83
        Top = -2
        Caption = #3607#3633#3657#3591#3627#3617#3604
        TabOrder = 1
        Transparent = True
        OnClick = cxCheckBox1Click
      end
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 177
    Width = 297
    Height = 310
    Align = alLeft
    TabOrder = 4
    object cxGrid2DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnFocusedRecordChanged = cxGrid2DBTableView1FocusedRecordChanged
      DataController.DataSource = roomDS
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
      object cxGrid2DBTableView1Column1: TcxGridDBColumn
        Caption = #3621#3635#3604#3633#3610
        OnGetDataText = cxGrid2DBTableView1Column1GetDataText
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object cxGrid2DBTableView1Column2: TcxGridDBColumn
        Caption = #3627#3657#3629#3591#3605#3619#3623#3592
        DataBinding.FieldName = 'depcode'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.KeyFieldNames = 'depcode'
        Properties.ListColumns = <
          item
            FieldName = 'department'
          end>
        Properties.ListSource = BMSCheckupDM.KSKDepDS
        HeaderAlignmentHorz = taCenter
        Width = 308
      end
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object ProgramHeadCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ProgramHeadCDSBeforePost
    Left = 632
    Top = 24
  end
  object ProgramHeadDS: TDataSource
    DataSet = ProgramHeadCDS
    Left = 568
    Top = 24
  end
  object ProgramDetailCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 912
    Top = 168
  end
  object ProgramDetailDS: TDataSource
    DataSet = ProgramDetailCDS
    Left = 816
    Top = 168
  end
  object nondrugCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 712
    Top = 264
  end
  object nondrugDS: TDataSource
    DataSet = nondrugCDS
    Left = 656
    Top = 264
  end
  object roomDS: TDataSource
    DataSet = roomCDS
    Left = 160
    Top = 272
  end
  object roomCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 216
    Top = 272
  end
  object serviceDS: TDataSource
    DataSet = serviceCDS
    Left = 448
    Top = 320
  end
  object serviceCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 512
    Top = 320
  end
  object ProgServDS: TDataSource
    DataSet = ProgServCDS
    Left = 528
    Top = 240
  end
  object ProgServCDS: TClientDataSet
    Active = True
    Aggregates = <>
    CommandText = 'select * from ckup_prog_service   limit 1'#13#10
    Params = <>
    Left = 584
    Top = 224
    Data = {
      960100009619E0BD010000001800000004000100000003000000880114636B75
      705F70726F675F736572766963655F696404000100000002000950524F56464C
      4147530400018007000000064F524947494E020049802700636B75705F70726F
      675F736572766963652E636B75705F70726F675F736572766963655F6964000F
      636B75705F736572766963655F69640400010000000100064F524947494E0200
      49802200636B75705F70726F675F736572766963652E636B75705F7365727669
      63655F6964000C636B75705F70726F675F69640400010000000100064F524947
      494E020049801F00636B75705F70726F675F736572766963652E636B75705F70
      726F675F69640010636B75705F6D6F62696C655F6C696E6B0100490000000300
      0753554254595045020049000A00466978656443686172000557494454480200
      02000100064F524947494E020049802300636B75705F70726F675F7365727669
      63652E636B75705F6D6F62696C655F6C696E6B0001000B5052494D4152595F4B
      4559020082000100000001000040810000001A00000023000000}
  end
  object IncomeDS: TDataSource
    DataSet = IncomeCDS
    Left = 448
    Top = 24
  end
  object IncomeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 392
    Top = 24
  end
  object JvValidators1: TJvValidators
    ValidationSummary = BMSCheckupDM.JvValidationSummary1
    ErrorIndicator = BMSCheckupDM.JvErrorIndicator1
    Left = 904
    Top = 24
    object JvRequiredFieldValidator1: TJvRequiredFieldValidator
      ControlToValidate = cxDBTextEdit1
      ErrorMessage = #3618#3633#3591#3652#3617#3656#3585#3619#3629#3585#3594#3639#3656#3629#3649#3614#3655#3588#3648#3585#3592
    end
    object JvRequiredFieldValidator2: TJvRequiredFieldValidator
      ControlToValidate = cxTextEdit1
      ErrorMessage = #3618#3633#3591#3652#3617#3656#3585#3619#3629#3585#3619#3634#3588#3634
    end
  end
  object PopupItemsDelete: TPopupMenu
    Left = 840
    Top = 280
    object N1: TMenuItem
      Caption = #3621#3610#3619#3634#3618#3585#3634#3619
      OnClick = N1Click
    end
  end
  object PopupService: TPopupMenu
    Left = 448
    Top = 240
    object N2: TMenuItem
      Caption = #3621#3610#3619#3634#3618#3585#3634#3619
      OnClick = N2Click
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
    Left = 312
    Top = 16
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
  object alldetailTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 736
    Top = 480
  end
  object alldetailTypeDS: TDataSource
    DataSet = alldetailTypeCDS
    Left = 664
    Top = 480
  end
  object paidstCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ProgramHeadCDSBeforePost
    Left = 840
    Top = 8
  end
  object paidstDS: TDataSource
    DataSet = paidstCDS
    Left = 776
    Top = 8
  end
end
