object HOSxPCheckupEyeEntryFrame: THOSxPCheckupEyeEntryFrame
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object dxLayoutControl3: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 451
    Height = 304
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    object cxDBRadioGroup1: TcxDBRadioGroup
      Left = 20
      Top = 608
      Caption = #3626#3634#3618#3605#3634#3586#3623#3634
      DataBinding.DataField = 'ckup_eye_level_right_result'
      DataBinding.DataSource = EyeDS
      Properties.Columns = 3
      Properties.DefaultValue = #3611#3585#3605#3636
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = #3611#3585#3605#3636
        end
        item
          Caption = #3626#3634#3618#3605#3634#3626#3633#3657#3609
          Value = #3626#3634#3618#3605#3634#3626#3633#3657#3609
        end
        item
          Caption = #3626#3634#3618#3605#3634#3618#3634#3623
          Value = #3626#3634#3618#3605#3634#3618#3634#3623
        end>
      TabOrder = 24
      Transparent = True
      Height = 54
      Width = 341
    end
    object cxDBCheckBox18: TcxDBCheckBox
      Left = 20
      Top = 827
      Caption = #3605#3634#3595#3657#3634#3618#3612#3636#3604#3611#3585#3605#3636
      DataBinding.DataField = 'ckup_eye_abnormal_left'
      DataBinding.DataSource = EyeDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 34
      Transparent = True
      OnClick = cxDBCheckBox18Click
    end
    object cxDBTextEdit12: TcxDBTextEdit
      Left = 122
      Top = 796
      DataBinding.DataField = 'ckup_eye_abnormal_right_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 33
      Width = 843
    end
    object cxDBTextEdit13: TcxDBTextEdit
      Left = 125
      Top = 827
      DataBinding.DataField = 'ckup_eye_abnormal_left_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 35
      Width = 840
    end
    object cxDBMemo2: TcxDBMemo
      Left = 67
      Top = 871
      DataBinding.DataField = 'ckup_eye_note'
      DataBinding.DataSource = EyeDS
      Properties.ScrollBars = ssVertical
      Style.HotTrack = False
      TabOrder = 36
      Height = 78
      Width = 907
    end
    object cxDBCheckBox19: TcxDBCheckBox
      Left = 20
      Top = 796
      Caption = #3605#3634#3586#3623#3634#3612#3636#3604#3611#3585#3605#3636
      DataBinding.DataField = 'ckup_eye_abnormal_right'
      DataBinding.DataSource = EyeDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 32
      Transparent = True
      OnClick = cxDBCheckBox19Click
    end
    object cxDBRadioGroup2: TcxDBRadioGroup
      Left = 368
      Top = 608
      Caption = #3626#3634#3618#3605#3634#3595#3657#3634#3618
      DataBinding.DataField = 'ckup_eye_level_left_result'
      DataBinding.DataSource = EyeDS
      Properties.Columns = 3
      Properties.DefaultValue = #3611#3585#3605#3636
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = #3611#3585#3605#3636
        end
        item
          Caption = #3626#3634#3618#3605#3634#3626#3633#3657#3609
          Value = #3626#3634#3618#3605#3634#3626#3633#3657#3609
        end
        item
          Caption = #3626#3634#3618#3605#3634#3618#3634#3623
          Value = #3626#3634#3618#3605#3634#3618#3634#3623
        end>
      TabOrder = 25
      Transparent = True
      Height = 54
      Width = 290
    end
    object cxDBLookupComboBox1: TcxDBLookupComboBox
      Left = 59
      Top = 107
      DataBinding.DataField = 'ckup_eye_va_rightlevel_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 0
      Width = 165
    end
    object cxDBLookupComboBox2: TcxDBLookupComboBox
      Left = 59
      Top = 217
      DataBinding.DataField = 'ckup_eye_va_leftlevel_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 4
      OnKeyPress = cxDBLookupComboBox2KeyPress
      Width = 165
    end
    object cxDBLookupComboBox15: TcxDBLookupComboBox
      Left = 273
      Top = 107
      DataBinding.DataField = 'ckup_eye_ph_rightlevel_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 2
      OnKeyPress = cxDBLookupComboBox15KeyPress
      Width = 162
    end
    object cxDBLookupComboBox20: TcxDBLookupComboBox
      Left = 273
      Top = 217
      DataBinding.DataField = 'ckup_eye_ph_leftlevel_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 6
      Width = 162
    end
    object cxDBLookupComboBox3: TcxDBLookupComboBox
      Left = 512
      Top = 107
      DataBinding.DataField = 'ckup_eye_va_right_far_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 16
      Width = 165
    end
    object cxDBLookupComboBox4: TcxDBLookupComboBox
      Left = 512
      Top = 217
      DataBinding.DataField = 'ckup_eye_va_left_far_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 20
      Width = 165
    end
    object cxDBLookupComboBox5: TcxDBLookupComboBox
      Left = 725
      Top = 107
      DataBinding.DataField = 'ckup_eye_ph_right_far_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 18
      Width = 165
    end
    object cxDBLookupComboBox6: TcxDBLookupComboBox
      Left = 725
      Top = 217
      DataBinding.DataField = 'ckup_eye_ph_left_far_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 22
      Width = 165
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 59
      Top = 138
      DataBinding.DataField = 'ckup_eye_va_right_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 1
      Width = 165
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 273
      Top = 138
      DataBinding.DataField = 'ckup_eye_ph_right_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 3
      Width = 162
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 59
      Top = 248
      DataBinding.DataField = 'ckup_eye_va_left_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 5
      Width = 165
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 273
      Top = 248
      DataBinding.DataField = 'ckup_eye_ph_left_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 7
      Width = 162
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 512
      Top = 138
      DataBinding.DataField = 'ckup_eye_va_right_far_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 17
      Width = 165
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 512
      Top = 248
      DataBinding.DataField = 'ckup_eye_va_left_far_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 21
      Width = 165
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 725
      Top = 138
      DataBinding.DataField = 'ckup_eye_ph_right_far_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 19
      Width = 165
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 725
      Top = 248
      DataBinding.DataField = 'ckup_eye_ph_left_far_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 23
      Width = 165
    end
    object cxDBRadioGroup3: TcxDBRadioGroup
      Left = 11
      Top = 682
      Caption = #3605#3634#3610#3629#3604#3626#3637
      DataBinding.DataField = 'ckup_eye_abnormal_color'
      DataBinding.DataSource = EyeDS
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'N'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'Y'
        end>
      TabOrder = 26
      Height = 72
      Width = 134
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 201
      Top = 717
      DataBinding.DataField = 'ckup_eye_pressure_right'
      DataBinding.DataSource = EyeDS
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      Style.HotTrack = False
      TabOrder = 27
      Width = 73
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 324
      Top = 717
      DataBinding.DataField = 'ckup_eye_pressure_left'
      DataBinding.DataSource = EyeDS
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      Style.HotTrack = False
      TabOrder = 28
      Width = 73
    end
    object cxDBRadioGroup4: TcxDBRadioGroup
      Left = 413
      Top = 682
      Caption = #3585#3634#3619#3617#3629#3591#3616#3634#3614#3626#3634#3617#3617#3636#3605#3636' / '#3588#3623#3634#3617#3588#3617#3594#3633#3604#3621#3638#3585#3586#3629#3591#3616#3634#3614
      DataBinding.DataField = 'ckup_eye_abnormal_3d'
      DataBinding.DataSource = EyeDS
      ParentBackground = False
      ParentColor = False
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'N'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'Y'
        end>
      Style.Color = 16053234
      TabOrder = 29
      Height = 72
      Width = 232
    end
    object cxDBRadioGroup5: TcxDBRadioGroup
      Left = 652
      Top = 682
      Caption = #3616#3634#3623#3632#3648#3586#3595#3656#3629#3609#3648#3619#3657#3609
      DataBinding.DataField = 'ckup_eye_abnormal_squint'
      DataBinding.DataSource = EyeDS
      ParentBackground = False
      ParentColor = False
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'N'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'Y'
        end>
      Style.Color = 16053234
      TabOrder = 30
      Height = 72
      Width = 121
    end
    object cxDBRadioGroup6: TcxDBRadioGroup
      Left = 780
      Top = 682
      Caption = #3585#3634#3619#3607#3604#3626#3629#3610#3621#3634#3609#3626#3634#3618#3605#3634
      DataBinding.DataField = 'ckup_eye_abnormal_sight'
      DataBinding.DataSource = EyeDS
      ParentBackground = False
      ParentColor = False
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'N'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'Y'
        end>
      Style.Color = 16053234
      TabOrder = 31
      Height = 72
      Width = 194
    end
    object cxDBLookupComboBox8: TcxDBLookupComboBox
      Left = 59
      Top = 375
      DataBinding.DataField = 'ckup_eye_va_mid_right_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 8
      Width = 165
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 259
      Top = 406
      AutoSize = False
      DataBinding.DataField = 'ckup_eye_ph_mid_right_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 11
      Height = 24
      Width = 180
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 59
      Top = 406
      DataBinding.DataField = 'ckup_eye_va_mid_right_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 9
      Width = 165
    end
    object cxDBTextEdit11: TcxDBTextEdit
      Left = 59
      Top = 516
      DataBinding.DataField = 'ckup_eye_va_mid_left_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 14
      Width = 165
    end
    object cxDBTextEdit14: TcxDBTextEdit
      Left = 259
      Top = 516
      AutoSize = False
      DataBinding.DataField = 'ckup_eye_ph_mid_left_note'
      DataBinding.DataSource = EyeDS
      Style.HotTrack = False
      TabOrder = 15
      Height = 24
      Width = 180
    end
    object cxDBLookupComboBox9: TcxDBLookupComboBox
      Left = 259
      Top = 485
      DataBinding.DataField = 'ckup_eye_ph_mid_left_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 13
      Width = 180
    end
    object cxDBLookupComboBox11: TcxDBLookupComboBox
      Left = 59
      Top = 485
      DataBinding.DataField = 'ckup_eye_va_mid_left_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 12
      Width = 165
    end
    object cxDBLookupComboBox7: TcxDBLookupComboBox
      Left = 259
      Top = 375
      DataBinding.DataField = 'ckup_eye_ph_mid_right_typeid'
      DataBinding.DataSource = EyeDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_eye_va_level_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_eye_va_level_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.VATypeDS
      Style.HotTrack = False
      TabOrder = 10
      Width = 180
    end
    object dxLayoutGroup1: TdxLayoutGroup
      AlignHorz = ahLeft
      AlignVert = avTop
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl3Item4: TdxLayoutItem
      Parent = dxLayoutControl3Group14
      CaptionOptions.Text = 'cxDBRadioGroup1'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup1
      ControlOptions.OriginalHeight = 54
      ControlOptions.OriginalWidth = 341
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group2: TdxLayoutGroup
      Parent = dxLayoutControl3Group16
      AlignHorz = ahClient
      CaptionOptions.Text = #3619#3632#3604#3633#3610#3585#3634#3619#3617#3629#3591#3648#3627#3655#3609' '
      ButtonOptions.Buttons = <>
      Index = 1
    end
    object dxLayoutControl3Item5: TdxLayoutItem
      Parent = dxLayoutControl3Group5
      CaptionOptions.Text = 'cxDBCheckBox18'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox18
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 98
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item6: TdxLayoutItem
      Parent = dxLayoutControl3Group4
      AlignHorz = ahClient
      Control = cxDBTextEdit12
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 825
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutGroup2: TdxLayoutGroup
      Parent = dxLayoutControl3Group6
      AlignHorz = ahClient
      CaptionOptions.Text = #3588#3623#3634#3617#3612#3636#3604#3611#3585#3605#3636
      ButtonOptions.Buttons = <>
      Index = 2
    end
    object dxLayoutControl3Item7: TdxLayoutItem
      Parent = dxLayoutControl3Group5
      AlignHorz = ahClient
      Control = cxDBTextEdit13
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 824
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item8: TdxLayoutItem
      Parent = dxLayoutControl3Group6
      AlignHorz = ahClient
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3627#3617#3634#3618#3648#3627#3605#3640
      Control = cxDBMemo2
      ControlOptions.OriginalHeight = 78
      ControlOptions.OriginalWidth = 907
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl3Group6: TdxLayoutGroup
      Parent = dxLayoutGroup1
      CaptionOptions.Text = #3605#3619#3623#3592#3605#3634
      ButtonOptions.Buttons = <>
      Index = 0
    end
    object dxLayoutControl3Item9: TdxLayoutItem
      Parent = dxLayoutControl3Group4
      CaptionOptions.Visible = False
      Control = cxDBCheckBox19
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 95
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group4: TdxLayoutGroup
      Parent = dxLayoutGroup2
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group5: TdxLayoutGroup
      Parent = dxLayoutGroup2
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item20: TdxLayoutItem
      Parent = dxLayoutControl3Group14
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup2
      ControlOptions.OriginalHeight = 54
      ControlOptions.OriginalWidth = 290
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item1: TdxLayoutItem
      Parent = dxLayoutControl3Group3
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item11: TdxLayoutItem
      Parent = dxLayoutControl3Group20
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group1: TdxLayoutGroup
      Parent = dxLayoutAutoCreatedGroup1
      AlignVert = avClient
      CaptionOptions.Text = #3623#3633#3604#3585#3634#3619#3617#3629#3591#3648#3627#3655#3609' '#3617#3629#3591#3651#3585#3621#3657
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      Index = 0
    end
    object dxLayoutControl3Group3: TdxLayoutGroup
      Parent = dxLayoutControl3Group10
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group7: TdxLayoutGroup
      Parent = dxLayoutControl3Group13
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ItemIndex = 1
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item25: TdxLayoutItem
      Parent = dxLayoutControl3Group9
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = '  PH'
      Control = cxDBLookupComboBox15
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 162
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group9: TdxLayoutGroup
      Parent = dxLayoutControl3Group10
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl3Group10: TdxLayoutGroup
      Parent = dxLayoutControl3Group1
      CaptionOptions.Text = #3605#3634#3586#3623#3634
      ButtonOptions.Buttons = <>
      ItemIndex = 2
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutControl3Item30: TdxLayoutItem
      Parent = dxLayoutControl3Group11
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = '  PH'
      Control = cxDBLookupComboBox20
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 162
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group11: TdxLayoutGroup
      Parent = dxLayoutControl3Group13
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl3Group13: TdxLayoutGroup
      Parent = dxLayoutControl3Group19
      CaptionOptions.Text = #3605#3634#3595#3657#3634#3618
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutControl3Group14: TdxLayoutGroup
      Parent = dxLayoutControl3Group2
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group16: TdxLayoutGroup
      Parent = dxLayoutControl3Group6
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item2: TdxLayoutItem
      Parent = dxLayoutControl3Group26
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item3: TdxLayoutItem
      Parent = dxLayoutControl3Group23
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox4
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item12: TdxLayoutItem
      Parent = dxLayoutControl3Group21
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'PH'
      Control = cxDBLookupComboBox5
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item13: TdxLayoutItem
      Parent = dxLayoutControl3Group18
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'PH'
      Control = cxDBLookupComboBox6
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group17: TdxLayoutGroup
      Parent = dxLayoutControl3Group16
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group18: TdxLayoutGroup
      Parent = dxLayoutControl3Group27
      CaptionOptions.Text = #3605#3634#3595#3657#3634#3618
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl3Group8: TdxLayoutGroup
      Parent = dxLayoutControl3Group17
      AlignHorz = ahClient
      CaptionOptions.Text = #3623#3633#3604#3585#3634#3619#3617#3629#3591#3648#3627#3655#3609'  '#3617#3629#3591#3652#3585#3621
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      LayoutDirection = ldHorizontal
      Index = 1
    end
    object dxLayoutControl3Item14: TdxLayoutItem
      Parent = dxLayoutControl3Group3
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item15: TdxLayoutItem
      Parent = dxLayoutControl3Group9
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 162
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3SeparatorItem1: TdxLayoutSeparatorItem
      Parent = dxLayoutControl3Group10
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
    object dxLayoutControl3Item16: TdxLayoutItem
      Parent = dxLayoutControl3Group7
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item17: TdxLayoutItem
      Parent = dxLayoutControl3Group11
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit4
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 162
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3SeparatorItem2: TdxLayoutSeparatorItem
      Parent = dxLayoutControl3Group13
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
    object dxLayoutControl3Group19: TdxLayoutGroup
      Parent = dxLayoutControl3Group1
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group20: TdxLayoutGroup
      Parent = dxLayoutControl3Group7
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item18: TdxLayoutItem
      Parent = dxLayoutControl3Group26
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit5
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item19: TdxLayoutItem
      Parent = dxLayoutControl3Group23
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit6
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item21: TdxLayoutItem
      Parent = dxLayoutControl3Group21
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit7
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item22: TdxLayoutItem
      Parent = dxLayoutControl3Group18
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit8
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group22: TdxLayoutGroup
      Parent = dxLayoutControl3Group25
      CaptionOptions.Text = #3605#3634#3586#3623#3634
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutControl3Group24: TdxLayoutGroup
      Parent = dxLayoutControl3Group8
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group23: TdxLayoutGroup
      Parent = dxLayoutControl3Group27
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group25: TdxLayoutGroup
      Parent = dxLayoutControl3Group8
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group15: TdxLayoutGroup
      Parent = dxLayoutControl3Group22
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 3
    end
    object dxLayoutControl3Group21: TdxLayoutGroup
      Parent = dxLayoutControl3Group22
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl3Group26: TdxLayoutGroup
      Parent = dxLayoutControl3Group22
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group27: TdxLayoutGroup
      Parent = dxLayoutControl3Group25
      CaptionOptions.Text = #3605#3634#3595#3657#3634#3618
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      Index = 1
    end
    object dxLayoutControl3SeparatorItem3: TdxLayoutSeparatorItem
      Parent = dxLayoutControl3Group27
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
    object dxLayoutControl3SeparatorItem4: TdxLayoutSeparatorItem
      Parent = dxLayoutControl3Group22
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
    object dxLayoutControl3Item23: TdxLayoutItem
      Parent = dxLayoutControl3Group28
      AlignHorz = ahLeft
      AlignVert = avClient
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup3
      ControlOptions.OriginalHeight = 59
      ControlOptions.OriginalWidth = 134
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item10: TdxLayoutItem
      Parent = dxLayoutControl3Group12
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3605#3634#3586#3623#3634
      Control = cxDBCurrencyEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 73
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item24: TdxLayoutItem
      Parent = dxLayoutControl3Group12
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3605#3634#3595#3657#3634#3618
      Control = cxDBCurrencyEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 73
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group12: TdxLayoutGroup
      Parent = dxLayoutControl3Group28
      CaptionOptions.Text = #3588#3623#3634#3617#3604#3633#3609#3605#3634
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      Index = 1
    end
    object dxLayoutControl3Group28: TdxLayoutGroup
      Parent = dxLayoutControl3Group6
      AlignVert = avClient
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = dxLayoutControl3Group28
      CaptionOptions.Text = 'cxDBRadioGroup4'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup4
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 72
      ControlOptions.OriginalWidth = 232
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutItem2: TdxLayoutItem
      Parent = dxLayoutControl3Group28
      CaptionOptions.Text = 'cxDBRadioGroup5'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup5
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 72
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutItem3: TdxLayoutItem
      Parent = dxLayoutControl3Group28
      AlignHorz = ahClient
      CaptionOptions.Text = 'cxDBRadioGroup6'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup6
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 72
      ControlOptions.OriginalWidth = 185
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object dxLayoutItem5: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup2
      AlignHorz = ahLeft
      AlignVert = avTop
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox8
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutItem6: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup3
      AlignVert = avClient
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit9
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutItem7: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup2
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit10
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutItem8: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup5
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit11
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutItem9: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup5
      AlignVert = avClient
      CaptionOptions.Text = #3629#3639#3656#3609#3654
      Control = cxDBTextEdit14
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 180
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutItem10: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup4
      CaptionOptions.Text = 'PH'
      Control = cxDBLookupComboBox9
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 180
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutItem12: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup4
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'V.A.'
      Control = cxDBLookupComboBox11
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 165
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutGroup3: TdxLayoutGroup
      Parent = dxLayoutAutoCreatedGroup1
      CaptionOptions.Text = #3623#3633#3604#3585#3634#3619#3617#3629#3591#3648#3627#3655#3609' '#3617#3629#3591#3619#3632#3618#3632#3585#3621#3634#3591
      ButtonOptions.Buttons = <>
      Index = 1
    end
    object dxLayoutGroup4: TdxLayoutGroup
      Parent = dxLayoutGroup3
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = #3605#3634#3586#3623#3634
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutGroup5: TdxLayoutGroup
      Parent = dxLayoutGroup3
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = #3605#3634#3595#3657#3634#3618
      ButtonOptions.Buttons = <>
      ItemIndex = 1
      Index = 1
    end
    object dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutControl3Group17
      Index = 0
    end
    object dxLayoutAutoCreatedGroup2: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutGroup4
      AlignHorz = ahLeft
      Index = 0
    end
    object dxLayoutAutoCreatedGroup4: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutGroup5
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutAutoCreatedGroup5: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutGroup5
      LayoutDirection = ldHorizontal
      Index = 1
    end
    object dxLayoutItem4: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup3
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = 'PH'
      Control = cxDBLookupComboBox7
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 180
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutGroup4
      Index = 1
    end
  end
  object EyeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = EyeCDSBeforePost
    Left = 416
    Top = 24
  end
  object EyeDS: TDataSource
    DataSet = EyeCDS
    Left = 472
    Top = 24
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
      0A006300780042007500740074006F006E0032000100250E1A0E01000D000A00
      6300780042007500740074006F006E00330001001A0E310E190E170E360E010E
      01000D000A004A0076004E0061007600500061006E0065006C00480065006100
      640065007200310001005000610063006B006100670065002000150E230E270E
      080E2A0E380E020E200E320E1E0E01000D000A00630078004C00610062006500
      6C0031000100270E310E190E170E350E480E01000D000A00630078004C006100
      620065006C00320001005000610063006B0061006700650001000D000A006300
      78004C006100620065006C00330001001B0E350E01000D000A00630078004C00
      6100620065006C0034000100230E320E040E320E01000D000A00630078004C00
      6100620065006C00350001002A0E480E270E190E250E140E01000D000A006300
      78004C006100620065006C0036000100250001000D000A00630078004C006100
      620065006C0037000100230E320E040E320E230E320E220E010E320E230E230E
      270E210E01000D000A00630078004400420043006800650063006B0042006F00
      780031000100220E010E400E250E340E010E010E320E230E430E0A0E490E0100
      0D000A00630078004C006100620065006C003800010049006E0063006F006D00
      650001000D000A006300780042007500740074006F006E0034000100400E250E
      370E2D0E010E230E320E220E010E320E230E01000D000A006300780044004200
      43006800650063006B0042006F00780032000100410E220E010E430E1A0E2000
      4C00610062002000150E320E210E2B0E490E2D0E070E150E230E270E080E0100
      0D000A0063007800470072006F007500700042006F00780032000100230E320E
      220E010E320E230E1A0E230E340E010E320E230E01000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0031000100250E330E140E310E1A0E01000D000A00
      6300780047007200690064003100440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E00330001001A0E230E340E010E320E
      230E150E230E270E080E01000D000A0063007800470072006F00750070004200
      6F00780033000100230E320E220E010E320E230E150E230E270E080E01000D00
      0A006300780047007200690064003300440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0031000100250E330E140E310E
      1A0E01000D000A00630078004700720069006400330044004200540061006200
      6C0065005600690065007700310043006F006C0075006D006E0032000100230E
      320E220E010E320E230E150E230E270E080E01000D000A006300780043006800
      650063006B0042006F00780031000100170E310E490E070E2B0E210E140E0100
      0D000A006300780047007200690064003200440042005400610062006C006500
      5600690065007700310043006F006C0075006D006E0031000100250E330E140E
      310E1A0E01000D000A0063007800470072006900640032004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032000100
      2B0E490E2D0E070E150E230E270E080E01000D000A004E0031000100250E1A0E
      230E320E220E010E320E230E01000D000A004E0032000100250E1A0E230E320E
      220E010E320E230E01000D000A006300780042007500740074006F006E003500
      01004C006F00670001000D000A0073007400480069006E00740073005F005500
      6E00690063006F00640065000D000A007300740044006900730070006C006100
      79004C006100620065006C0073005F0055006E00690063006F00640065000D00
      0A007300740046006F006E00740073005F0055006E00690063006F0064006500
      0D000A00540048004F0053007800500043006800650063006B00550070005000
      72006F006700720061006D0045006E0074007200790046006F0072006D000100
      4D0053002000530061006E00730020005300650072006900660001000D000A00
      4A0076004E0061007600500061006E0065006C00480065006100640065007200
      310001004D0053002000530061006E0073002000530065007200690066000100
      0D000A00730074004D0075006C00740069004C0069006E00650073005F005500
      6E00690063006F00640065000D000A007300740044006C006700730043006100
      7000740069006F006E0073005F0055006E00690063006F00640065000D000A00
      5700610072006E0069006E00670001005700610072006E0069006E0067000100
      0D000A004500720072006F00720001004500720072006F00720001000D000A00
      49006E0066006F0072006D006100740069006F006E00010049006E0066006F00
      72006D006100740069006F006E0001000D000A0043006F006E00660069007200
      6D00010043006F006E006600690072006D0001000D000A005900650073000100
      260059006500730001000D000A004E006F00010026004E006F0001000D000A00
      4F004B0001004F004B0001000D000A00430061006E00630065006C0001004300
      61006E00630065006C0001000D000A00410062006F0072007400010026004100
      62006F007200740001000D000A00520065007400720079000100260052006500
      74007200790001000D000A00490067006E006F00720065000100260049006700
      6E006F007200650001000D000A0041006C006C000100260041006C006C000100
      0D000A004E006F00200054006F00200041006C006C0001004E0026006F002000
      74006F00200041006C006C0001000D000A00590065007300200054006F002000
      41006C006C000100590065007300200074006F002000260041006C006C000100
      0D000A00480065006C00700001002600480065006C00700001000D000A007300
      740053007400720069006E00670073005F0055006E00690063006F0064006500
      0D000A00730074004F00740068006500720053007400720069006E0067007300
      5F0055006E00690063006F00640065000D000A00630078004400420043006800
      650063006B0042006F00780031002E00500072006F0070006500720074006900
      650073002E0044006900730070006C006100790043006800650063006B006500
      64000100540072007500650001000D000A006300780044004200430068006500
      63006B0042006F00780031002E00500072006F00700065007200740069006500
      73002E0044006900730070006C006100790055006E0063006800650063006B00
      650064000100460061006C007300650001000D000A0063007800440042004C00
      6F006F006B007500700043006F006D0062006F0042006F00780033002E005000
      72006F0070006500720074006900650073002E004B0065007900460069006500
      6C0064004E0061006D0065007300010069006E0063006F006D00650001000D00
      0A0063007800440042004C006F006F006B007500700043006F006D0062006F00
      42006F00780033002E00500072006F0070006500720074006900650073002E00
      4C006900730074004600690065006C0064004E0061006D006500730001006E00
      61006D00650001000D000A00630078004400420043006800650063006B004200
      6F00780032002E00500072006F0070006500720074006900650073002E004400
      6900730070006C006100790043006800650063006B0065006400010054007200
      7500650001000D000A00630078004400420043006800650063006B0042006F00
      780032002E00500072006F0070006500720074006900650073002E0044006900
      730070006C006100790055006E0063006800650063006B006500640001004600
      61006C007300650001000D000A00630078004700720069006400310044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      33002E00500072006F0070006500720074006900650073002E004B0065007900
      4600690065006C0064004E0061006D0065007300010063006B00750070005F00
      73006500720076006900630065005F006900640001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0033002E00500072006F0070006500720074006900
      650073002E004C006900730074004600690065006C0064004E0061006D006500
      7300010063006B00750070005F0073006500720076006900630065005F006E00
      61006D00650001000D000A006300780047007200690064003100440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003300
      2E00500072006F00700065007200740069006500730043006C00610073007300
      4E0061006D00650001005400630078004C006F006F006B007500700043006F00
      6D0062006F0042006F007800500072006F007000650072007400690065007300
      01000D000A006300780047007200690064003300440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0032002E0050007200
      6F0070006500720074006900650073002E004B00650079004600690065006C00
      64004E0061006D00650073000100690063006F006400650001000D000A006300
      780047007200690064003300440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0032002E00500072006F00700065007200
      74006900650073002E004C006900730074004600690065006C0064004E006100
      6D006500730001006E0061006D00650001000D000A0063007800470072006900
      64003300440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E0032002E00500072006F007000650072007400690065007300
      43006C006100730073004E0061006D00650001005400630078004C006F006F00
      6B007500700043006F006D0062006F0042006F007800500072006F0070006500
      7200740069006500730001000D000A006300780043006800650063006B004200
      6F00780031002E00500072006F0070006500720074006900650073002E004400
      6900730070006C006100790043006800650063006B0065006400010054007200
      7500650001000D000A006300780043006800650063006B0042006F0078003100
      2E00500072006F0070006500720074006900650073002E004400690073007000
      6C006100790055006E0063006800650063006B00650064000100460061006C00
      7300650001000D000A0063007800470072006900640032004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032002E00
      500072006F0070006500720074006900650073002E004B006500790046006900
      65006C0064004E0061006D0065007300010064006500700063006F0064006500
      01000D000A006300780047007200690064003200440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0032002E0050007200
      6F0070006500720074006900650073002E004C00690073007400460069006500
      6C0064004E0061006D006500730001006400650070006100720074006D006500
      6E00740001000D000A0063007800470072006900640032004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032002E00
      500072006F00700065007200740069006500730043006C006100730073004E00
      61006D00650001005400630078004C006F006F006B007500700043006F006D00
      62006F0042006F007800500072006F0070006500720074006900650073000100
      0D000A004A007600520065007100750069007200650064004600690065006C00
      6400560061006C0069006400610074006F00720031002E004500720072006F00
      72004D006500730073006100670065000100220E310E070E440E210E480E010E
      230E2D0E010E0A0E370E480E2D0E410E1E0E470E040E400E010E080E01000D00
      0A004A007600520065007100750069007200650064004600690065006C006400
      560061006C0069006400610074006F00720032002E004500720072006F007200
      4D006500730073006100670065000100220E310E070E440E210E480E010E230E
      2D0E010E230E320E040E320E01000D000A00730074004C006F00630061006C00
      650073005F0055006E00690063006F00640065000D000A007300740043006F00
      6C006C0065006300740069006F006E0073005F0055006E00690063006F006400
      65000D000A0063007800440042004C006F006F006B007500700043006F006D00
      62006F0042006F00780033002E00500072006F00700065007200740069006500
      73002E004C0069007300740043006F006C0075006D006E0073005B0030005D00
      2E00430061007000740069006F006E0001006E0061006D00650001000D000A00
      6300780047007200690064003100440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E0033002E00500072006F0070006500
      720074006900650073002E004C0069007300740043006F006C0075006D006E00
      73005B0030005D002E00430061007000740069006F006E00010063006B007500
      70005F0073006500720076006900630065005F006E0061006D00650001000D00
      0A006300780047007200690064003300440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0032002E00500072006F007000
      6500720074006900650073002E004C0069007300740043006F006C0075006D00
      6E0073005B0030005D002E00430061007000740069006F006E0001006E006100
      6D00650001000D000A0063007800470072006900640032004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032002E00
      500072006F0070006500720074006900650073002E004C006900730074004300
      6F006C0075006D006E0073005B0030005D002E00430061007000740069006F00
      6E0001006400650070006100720074006D0065006E00740001000D000A007300
      7400430068006100720053006500740073005F0055006E00690063006F006400
      65000D000A00540048004F0053007800500043006800650063006B0055007000
      500072006F006700720061006D0045006E0074007200790046006F0072006D00
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004A0076004E0061007600500061006E0065006C00480065006100
      64006500720031000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A00}
  end
end
