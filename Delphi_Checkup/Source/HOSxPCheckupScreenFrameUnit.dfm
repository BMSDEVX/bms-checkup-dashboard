object HOSxPCheckupScreenFrame: THOSxPCheckupScreenFrame
  Left = 0
  Top = 0
  Width = 1000
  Height = 476
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object dxLayoutControl1: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 1000
    Height = 476
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    object cxDBLookupComboBox1: TcxDBLookupComboBox
      Left = 631
      Top = 17
      DataBinding.DataField = 'ckup_visit_status_type_id'
      DataBinding.DataSource = CheckOvstDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_visit_status_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_visit_status_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.visitStatusDS
      Style.HotTrack = False
      TabOrder = 2
      OnKeyPress = cxDBLookupComboBox1KeyPress
      Width = 145
    end
    object cxDBLookupComboBox2: TcxDBLookupComboBox
      Left = 177
      Top = 17
      DataBinding.DataField = 'ckup_service_type_id'
      DataBinding.DataSource = CheckOvstDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_service_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_service_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.CkServiceTypeDS
      Style.HotTrack = False
      TabOrder = 0
      OnKeyPress = cxDBLookupComboBox2KeyPress
      Width = 145
    end
    object cxDBCheckBox4: TcxDBCheckBox
      Left = 105
      Top = 83
      Caption = #3648#3611#3655#3609#3650#3619#3588#3648#3610#3634#3627#3623#3634#3609
      DataBinding.DataField = 'ckup_scr_dm'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 3
      Transparent = True
    end
    object cxDBCheckBox5: TcxDBCheckBox
      Left = 219
      Top = 83
      Caption = #3648#3611#3655#3609#3650#3619#3588#3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3626#3641#3591
      DataBinding.DataField = 'ckup_scr_ht'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 4
      Transparent = True
    end
    object cxDBCheckBox7: TcxDBCheckBox
      Left = 375
      Top = 83
      Caption = #3648#3611#3655#3609#3650#3619#3588#3627#3633#3623#3651#3592
      DataBinding.DataField = 'ckup_scr_heart'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 5
      Transparent = True
    end
    object cxDBCheckBox8: TcxDBCheckBox
      Left = 470
      Top = 83
      Caption = #3648#3611#3655#3609#3650#3619#3588#3652#3586#3617#3633#3609#3651#3609#3648#3626#3657#3609#3648#3621#3639#3629#3604#3626#3641#3591
      DataBinding.DataField = 'ckup_scr_hyperlipidemia'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 6
      Transparent = True
    end
    object cxDBCheckBox10: TcxDBCheckBox
      Left = 105
      Top = 110
      Caption = #3648#3611#3655#3609#3650#3619#3588#3617#3632#3648#3619#3655#3591
      DataBinding.DataField = 'ckup_scr_cancer'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 7
      Transparent = True
    end
    object cxDBCheckBox9: TcxDBCheckBox
      Left = 203
      Top = 110
      Caption = #3648#3611#3655#3609#3650#3619#3588#3650#3621#3627#3636#3605#3592#3634#3591
      DataBinding.DataField = 'ckup_scr_anemia'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 8
      Transparent = True
    end
    object cxDBCheckBox11: TcxDBCheckBox
      Left = 320
      Top = 110
      Caption = #3648#3611#3655#3609#3650#3619#3588#3648#3585#3658#3634#3607#3660
      DataBinding.DataField = 'ckup_scr_gout'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 9
      Transparent = True
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 483
      Top = 110
      DataBinding.DataField = 'ckup_scr_other'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 10
      Width = 283
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 414
      Top = 17
      DataBinding.DataField = 'ckup_report_result_date'
      DataBinding.DataSource = CheckOvstDS
      Style.HotTrack = False
      TabOrder = 1
      OnKeyPress = cxDBDateEdit1KeyPress
      Width = 121
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 105
      Top = 295
      Caption = #3626#3641#3610#3610#3640#3627#3619#3637#3656
      DataBinding.DataField = 'ckup_scr_smoke'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 20
      Transparent = True
      OnClick = cxDBCheckBox1Click
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 171
      Top = 295
      DataBinding.DataField = 'ckup_scr_smoke_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 21
      OnKeyPress = cxDBTextEdit1KeyPress
      Width = 351
    end
    object cxDBCheckBox3: TcxDBCheckBox
      Left = 105
      Top = 357
      Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618
      DataBinding.DataField = 'ckup_scr_exercise'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 24
      Transparent = True
      OnClick = cxDBCheckBox3Click
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 207
      Top = 357
      DataBinding.DataField = 'ckup_scr_exercise_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 25
      OnKeyPress = cxDBTextEdit3KeyPress
      Width = 351
    end
    object cxDBCheckBox20: TcxDBCheckBox
      Left = 105
      Top = 388
      Caption = #3648#3588#3618#3612#3656#3634#3605#3633#3604
      DataBinding.DataField = 'ckup_scr_operate'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 26
      Transparent = True
      OnClick = cxDBCheckBox20Click
    end
    object cxDBTextEdit15: TcxDBTextEdit
      Left = 183
      Top = 388
      DataBinding.DataField = 'ckup_scr_operate_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 27
      OnKeyPress = cxDBTextEdit15KeyPress
      Width = 351
    end
    object cxDBCheckBox21: TcxDBCheckBox
      Left = 105
      Top = 326
      Caption = #3651#3594#3657#3618#3634#3648#3626#3614#3605#3636#3604
      DataBinding.DataField = 'ckup_scr_drugs'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 22
      Transparent = True
      OnClick = cxDBCheckBox21Click
    end
    object cxDBTextEdit16: TcxDBTextEdit
      Left = 198
      Top = 326
      DataBinding.DataField = 'ckup_scr_drugs_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 23
      OnKeyPress = cxDBTextEdit16KeyPress
      Width = 347
    end
    object cxDBCheckBox2: TcxDBCheckBox
      Left = 565
      Top = 295
      Caption = #3604#3639#3656#3617#3648#3588#3619#3639#3656#3629#3591#3604#3639#3656#3617#3649#3629#3621#3585#3629#3630#3629#3621#3660
      DataBinding.DataField = 'ckup_scr_drink'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 32
      Transparent = True
      OnClick = cxDBCheckBox2Click
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 721
      Top = 295
      DataBinding.DataField = 'ckup_scr_drink_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 33
      OnKeyPress = cxDBTextEdit2KeyPress
      Width = 347
    end
    object cxDBCheckBox6: TcxDBCheckBox
      Left = 565
      Top = 326
      Caption = #3585#3636#3609#3629#3634#3627#3634#3619#3648#3626#3619#3636#3617
      DataBinding.DataField = 'ckup_scr_nutrition'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 34
      Transparent = True
      OnClick = cxDBCheckBox6Click
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 669
      Top = 326
      DataBinding.DataField = 'ckup_scr_nutrition_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 35
      OnKeyPress = cxDBTextEdit4KeyPress
      Width = 347
    end
    object cxDBCheckBox27: TcxDBCheckBox
      Left = 565
      Top = 357
      Caption = #3594#3629#3610#3607#3634#3609#3629#3634#3627#3634#3619#3607#3629#3604
      DataBinding.DataField = 'ckup_scr_food_fried'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 36
      Transparent = True
      OnClick = cxDBCheckBox27Click
    end
    object cxDBTextEdit22: TcxDBTextEdit
      Left = 699
      Top = 357
      DataBinding.DataField = 'ckup_scr_food_fried_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 37
      OnKeyPress = cxDBTextEdit22KeyPress
      Width = 347
    end
    object cxDBCheckBox28: TcxDBCheckBox
      Left = 105
      Top = 450
      Caption = #3604#3639#3656#3617#3585#3634#3649#3615
      DataBinding.DataField = 'ckup_scr_coffee'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 30
      Transparent = True
      OnClick = cxDBCheckBox28Click
    end
    object cxDBTextEdit23: TcxDBTextEdit
      Left = 180
      Top = 450
      DataBinding.DataField = 'ckup_scr_coffee_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 31
      OnKeyPress = cxDBTextEdit23KeyPress
      Width = 351
    end
    object cxGrid4: TcxGrid
      Left = 10000
      Top = 10000
      Width = 541
      Height = 168
      TabOrder = 42
      Visible = False
      object cxGrid4DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = ScreenOtherDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGrid4DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid4DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 40
        end
        object cxGrid4DBTableView1Column2: TcxGridDBColumn
          Caption = #3619#3634#3618#3585#3634#3619
          DataBinding.FieldName = 'ckup_scr_other_list_type_id'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
          Properties.KeyFieldNames = 'ckup_scr_other_list_type_id'
          Properties.ListColumns = <
            item
              FieldName = 'ckup_scr_other_list_type_name'
            end>
          Properties.ListSource = ScreenOtherListDS
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 190
        end
        object cxGrid4DBTableView1Column3: TcxGridDBColumn
          Caption = #3619#3634#3618#3621#3632#3648#3629#3637#3618#3604
          DataBinding.FieldName = 'ckup_scr_other_result'
          HeaderAlignmentHorz = taCenter
          Width = 302
        end
      end
      object cxGrid4Level1: TcxGridLevel
        GridView = cxGrid4DBTableView1
      end
    end
    object cxGrid5: TcxGrid
      Left = 10000
      Top = 10000
      Width = 393
      Height = 166
      TabOrder = 43
      Visible = False
      object cxGrid5DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = ScreenCheckDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        object cxGrid5DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid5DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object cxGrid5DBTableView1Column2: TcxGridDBColumn
          Caption = #3619#3634#3618#3585#3634#3619
          DataBinding.FieldName = 'ckup_scr_other_chk_type_id'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
          Properties.KeyFieldNames = 'ckup_scr_other_chk_type_id'
          Properties.ListColumns = <
            item
              FieldName = 'ckup_scr_other_chk_type_name'
            end>
          Properties.ListSource = ScreenCheckTypeDS
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 293
        end
        object cxGrid5DBTableView1Column3: TcxGridDBColumn
          Caption = #3648#3621#3639#3629#3585
          DataBinding.FieldName = 'ckup_scr_other_chk_result'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
      end
      object cxGrid5Level1: TcxGridLevel
        GridView = cxGrid5DBTableView1
      end
    end
    object cxDBCurrencyEdit9: TcxDBCurrencyEdit
      Left = 10000
      Top = 10000
      DataBinding.DataField = 'ckup_scr_menses_first_age'
      DataBinding.DataSource = ScreenDS
      Properties.DisplayFormat = ',0'
      Style.HotTrack = False
      TabOrder = 44
      Visible = False
      OnKeyPress = cxDBCurrencyEdit9KeyPress
      Width = 52
    end
    object cxLabel3: TcxLabel
      Left = 10000
      Top = 10000
      Caption = #3611#3637
      Style.HotTrack = False
      Transparent = True
      Visible = False
    end
    object cxDBCheckBox12: TcxDBCheckBox
      Left = 10000
      Top = 10000
      Caption = #3611#3633#3592#3592#3640#3610#3633#3609#3652#3617#3656#3617#3637#3611#3619#3632#3592#3635#3648#3604#3639#3629#3609
      DataBinding.DataField = 'ckup_scr_women_no_menses'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 46
      Transparent = True
      Visible = False
      OnClick = cxDBCheckBox12Click
    end
    object cxDBLookupComboBox3: TcxDBLookupComboBox
      Left = 10000
      Top = 10000
      DataBinding.DataField = 'ckup_reason_menses_type_id'
      DataBinding.DataSource = ScreenDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_reason_menses_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_reason_menses_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.ResonNoMensesDS
      Style.HotTrack = False
      TabOrder = 47
      Visible = False
      OnKeyPress = cxDBLookupComboBox3KeyPress
      Width = 187
    end
    object cxDBCheckBox26: TcxDBCheckBox
      Left = 10000
      Top = 10000
      Caption = #3651#3594#3657#3630#3629#3619#3660#3650#3617#3609
      DataBinding.DataField = 'ckup_scr_women_hormon'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 48
      Transparent = True
      Visible = False
      OnClick = cxDBCheckBox26Click
    end
    object cxDBTextEdit21: TcxDBTextEdit
      Left = 10000
      Top = 10000
      DataBinding.DataField = 'ckup_scr_women_hormon_text'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 49
      Visible = False
      Width = 330
    end
    object cxDBCheckBox13: TcxDBCheckBox
      Left = 105
      Top = 419
      Caption = #3648#3588#3618' Admit'
      DataBinding.DataField = 'ckup_scr_admit'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 28
      OnClick = cxDBCheckBox13Click
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 190
      Top = 419
      DataBinding.DataField = 'ckup_scr_admit_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 29
      Width = 351
    end
    object cxDBCheckBox14: TcxDBCheckBox
      Left = 565
      Top = 388
      Caption = #3619#3656#3634#3591#3585#3634#3619#3612#3636#3604#3611#3585#3605#3636'/'#3614#3636#3585#3634#3619
      DataBinding.DataField = 'ckup_scr_disabled'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 38
      OnClick = cxDBCheckBox14Click
    end
    object cxDBCheckBox15: TcxDBCheckBox
      Left = 565
      Top = 419
      Caption = #3648#3588#3618#3629#3640#3610#3633#3605#3636#3648#3627#3605#3640#3619#3657#3634#3618#3649#3619#3591
      DataBinding.DataField = 'ckup_scr_accident'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 40
      OnClick = cxDBCheckBox15Click
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 705
      Top = 388
      DataBinding.DataField = 'ckup_scr_disabled_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 39
      Width = 347
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 697
      Top = 419
      DataBinding.DataField = 'ckup_scr_accident_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 41
      Width = 347
    end
    object cxDBCheckBox40: TcxDBCheckBox
      Left = 105
      Top = 189
      Caption = #3623#3633#3603#3650#3619#3588#3611#3629#3604
      DataBinding.DataField = 'ckup_scr_his_med_tb'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 11
      Transparent = True
    end
    object cxDBCheckBox41: TcxDBCheckBox
      Left = 194
      Top = 189
      Caption = #3627#3629#3610#3627#3639#3604
      DataBinding.DataField = 'ckup_scr_his_med_asthma'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 12
      Transparent = True
    end
    object cxDBCheckBox42: TcxDBCheckBox
      Left = 262
      Top = 189
      Caption = #3607#3634#3591#3648#3604#3636#3609#3629#3634#3627#3634#3619
      DataBinding.DataField = 'ckup_scr_his_med_track'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 13
      Transparent = True
    end
    object cxDBCheckBox43: TcxDBCheckBox
      Left = 365
      Top = 189
      Caption = #3650#3619#3588#3652#3605
      DataBinding.DataField = 'ckup_scr_his_med_kidney'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 14
      Transparent = True
    end
    object cxDBCheckBox44: TcxDBCheckBox
      Left = 428
      Top = 189
      Caption = #3629#3623#3633#3618#3623#3632#3626#3639#3610#3614#3633#3609#3608#3640#3660
      DataBinding.DataField = 'ckup_scr_his_med_ckup_scr_his_med_sex'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 15
      Transparent = True
    end
    object cxDBCheckBox45: TcxDBCheckBox
      Left = 105
      Top = 216
      Caption = #3621#3617#3594#3633#3585
      DataBinding.DataField = 'ckup_scr_his_med_epilepsy'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 16
      Transparent = True
    end
    object cxDBCheckBox46: TcxDBCheckBox
      Left = 165
      Top = 216
      Caption = #3626#3617#3629#3591'/'#3592#3636#3605' '#3611#3619#3632#3626#3634#3607
      DataBinding.DataField = 'ckup_scr_his_med_brain'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 17
      Transparent = True
    end
    object cxDBCheckBox47: TcxDBCheckBox
      Left = 290
      Top = 216
      Caption = #3616#3641#3617#3636#3649#3614#3657
      DataBinding.DataField = 'ckup_scr_his_med_allergy'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 18
      Transparent = True
    end
    object cxDBTextEdit17: TcxDBTextEdit
      Left = 351
      Top = 216
      DataBinding.DataField = 'ckup_scr_his_med_allergy_note'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 19
      Width = 389
    end
    object dxLayoutGroup1: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
      ButtonOptions.Buttons = <>
      Hidden = True
      Padding.AssignedValues = [lpavTop]
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl1Item19: TdxLayoutItem
      Parent = dxLayoutControl1Group11
      AlignHorz = ahLeft
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3626#3606#3634#3609#3632#3585#3634#3619#3605#3619#3623#3592
      Control = cxDBLookupComboBox1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 145
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item21: TdxLayoutItem
      Parent = dxLayoutControl1Group11
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3611#3619#3632#3648#3616#3607#3610#3619#3636#3585#3634#3619
      Control = cxDBLookupComboBox2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 145
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group11: TdxLayoutGroup
      Parent = dxLayoutControl1Group12
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Group11: TdxLayoutGroup
      Parent = dxLayoutControl1Group12
      CaptionOptions.Text = #3650#3619#3588#3611#3619#3632#3592#3635#3605#3633#3623
      ButtonOptions.Buttons = <>
      Index = 1
    end
    object dxLayoutControl2Group10: TdxLayoutGroup
      Parent = dxLayoutControl2Group11
      CaptionOptions.Text = 'New Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item7: TdxLayoutItem
      Parent = dxLayoutControl2Group10
      CaptionOptions.Text = 'cxDBCheckBox4'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox4
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 107
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item8: TdxLayoutItem
      Parent = dxLayoutControl2Group10
      CaptionOptions.Text = 'cxDBCheckBox5'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox5
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 149
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item11: TdxLayoutItem
      Parent = dxLayoutControl2Group10
      CaptionOptions.Text = 'cxDBCheckBox7'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox7
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 88
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl2Item12: TdxLayoutItem
      Parent = dxLayoutControl2Group10
      CaptionOptions.Text = 'cxDBCheckBox8'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox8
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 168
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl2Group5: TdxLayoutGroup
      Parent = dxLayoutControl2Group11
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item14: TdxLayoutItem
      Parent = dxLayoutControl2Group5
      CaptionOptions.Text = 'cxDBCheckBox10'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox10
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 91
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item13: TdxLayoutItem
      Parent = dxLayoutControl2Group5
      CaptionOptions.Text = 'cxDBCheckBox9'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox9
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 110
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item15: TdxLayoutItem
      Parent = dxLayoutControl2Group5
      CaptionOptions.Text = 'cxDBCheckBox11'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox11
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 88
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl2Group8: TdxLayoutGroup
      Parent = dxLayoutControl2Group5
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 3
    end
    object dxLayoutControl2Item17: TdxLayoutItem
      Parent = dxLayoutControl2Group8
      CaptionOptions.Text = #3648#3611#3655#3609#3650#3619#3588#3629#3639#3656#3609#3654
      Control = cxDBTextEdit5
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 283
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group12: TdxLayoutGroup
      Parent = dxLayoutControl1Group2
      AlignHorz = ahClient
      CaptionOptions.Text = #3650#3619#3588#3611#3619#3632#3592#3635#3605#3633#3623
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item24: TdxLayoutItem
      Parent = dxLayoutControl1Group11
      CaptionOptions.Text = #3623#3633#3609#3607#3637#3656#3619#3634#3618#3591#3634#3609#3612#3621
      Control = cxDBDateEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group24: TdxLayoutGroup
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group9: TdxLayoutGroup
      Parent = dxLayoutControl1Group12
      CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614
      ButtonOptions.Buttons = <>
      Index = 3
    end
    object dxLayoutControl2Group13: TdxLayoutGroup
      Parent = dxLayoutControl2Group9
      CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Group21: TdxLayoutGroup
      Parent = dxLayoutControl1Group1
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutGroup3: TdxLayoutGroup
      Parent = dxLayoutControl2Group21
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = dxLayoutGroup3
      CaptionOptions.Text = 'cxDBCheckBox1'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox1
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 59
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item2: TdxLayoutItem
      Parent = dxLayoutGroup3
      CaptionOptions.Text = 'cxDBTextEdit1'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 351
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group3: TdxLayoutGroup
      Parent = dxLayoutControl2Group21
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl2Group2: TdxLayoutGroup
      Parent = dxLayoutControl2Group3
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item5: TdxLayoutItem
      Parent = dxLayoutControl2Group2
      CaptionOptions.Text = 'cxDBCheckBox3'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox3
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 95
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item6: TdxLayoutItem
      Parent = dxLayoutControl2Group3
      CaptionOptions.Text = 'cxDBTextEdit3'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 351
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group4: TdxLayoutGroup
      Parent = dxLayoutControl2Group21
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 3
    end
    object dxLayoutControl2Item18: TdxLayoutItem
      Parent = dxLayoutControl2Group4
      CaptionOptions.Text = 'cxDBCheckBox20'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox20
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 71
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item19: TdxLayoutItem
      Parent = dxLayoutControl2Group4
      CaptionOptions.Text = 'cxDBTextEdit15'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit15
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 351
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group15: TdxLayoutGroup
      Parent = dxLayoutControl2Group21
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item20: TdxLayoutItem
      Parent = dxLayoutControl2Group15
      CaptionOptions.Text = 'cxDBCheckBox21'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox21
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 86
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item21: TdxLayoutItem
      Parent = dxLayoutControl2Group15
      CaptionOptions.Text = 'cxDBTextEdit16'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit16
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group12: TdxLayoutGroup
      Parent = dxLayoutControl2Group13
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group22: TdxLayoutGroup
      Parent = dxLayoutControl2Group12
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Group7: TdxLayoutGroup
      Parent = dxLayoutControl2Group22
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item3: TdxLayoutItem
      Parent = dxLayoutControl2Group7
      CaptionOptions.Text = 'cxDBCheckBox2'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox2
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 149
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item4: TdxLayoutItem
      Parent = dxLayoutControl2Group7
      CaptionOptions.Text = 'cxDBTextEdit2'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group6: TdxLayoutGroup
      Parent = dxLayoutControl2Group22
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item10: TdxLayoutItem
      Parent = dxLayoutControl2Group6
      CaptionOptions.Text = 'cxDBCheckBox6'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox6
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 97
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item9: TdxLayoutItem
      Parent = dxLayoutControl2Group6
      CaptionOptions.Text = 'cxDBTextEdit4'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit4
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group14: TdxLayoutGroup
      Parent = dxLayoutControl2Group12
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item28: TdxLayoutItem
      Parent = dxLayoutControl2Group14
      CaptionOptions.Text = 'cxDBCheckBox27'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox27
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 127
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item29: TdxLayoutItem
      Parent = dxLayoutControl2Group14
      CaptionOptions.Text = 'cxDBTextEdit22'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit22
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group23: TdxLayoutGroup
      Parent = dxLayoutControl1Group1
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl2Item30: TdxLayoutItem
      Parent = dxLayoutControl2Group23
      CaptionOptions.Text = 'cxDBCheckBox28'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox28
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 68
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item31: TdxLayoutItem
      Parent = dxLayoutControl2Group23
      CaptionOptions.Text = 'cxDBTextEdit23'
      CaptionOptions.Visible = False
      Control = cxDBTextEdit23
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 351
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group27: TdxLayoutGroup
      Parent = dxLayoutControl2Group24
      CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614' '#3629#3639#3656#3609#3654
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutControl2Item27: TdxLayoutItem
      Parent = dxLayoutControl2Group27
      CaptionOptions.Text = 'cxGrid4'
      CaptionOptions.Visible = False
      Control = cxGrid4
      ControlOptions.OriginalHeight = 168
      ControlOptions.OriginalWidth = 541
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item32: TdxLayoutItem
      Parent = dxLayoutControl2Group27
      CaptionOptions.Text = 'cxGrid5'
      CaptionOptions.Visible = False
      Control = cxGrid5
      ControlOptions.OriginalHeight = 166
      ControlOptions.OriginalWidth = 393
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group16: TdxLayoutGroup
      Parent = dxLayoutControl2Group24
      CaptionOptions.Text = #3626#3635#3627#3619#3633#3610#3626#3640#3616#3634#3614#3626#3605#3619#3637
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      Index = 1
    end
    object dxLayoutControl2Group17: TdxLayoutGroup
      Parent = dxLayoutControl2Group16
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item16: TdxLayoutItem
      Parent = dxLayoutControl2Group17
      AlignHorz = ahLeft
      CaptionOptions.Text = #3648#3619#3636#3656#3617#3617#3637#3611#3619#3632#3592#3635#3648#3604#3639#3629#3609#3629#3634#3618#3640
      Control = cxDBCurrencyEdit9
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 52
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item24: TdxLayoutItem
      Parent = dxLayoutControl2Group17
      CaptionOptions.Text = 'cxLabel3'
      CaptionOptions.Visible = False
      Control = cxLabel3
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 12
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Group18: TdxLayoutGroup
      Parent = dxLayoutControl2Group16
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item22: TdxLayoutItem
      Parent = dxLayoutControl2Group18
      CaptionOptions.Text = 'cxDBCheckBox12'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox12
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 143
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Group19: TdxLayoutGroup
      Parent = dxLayoutControl2Group18
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item23: TdxLayoutItem
      Parent = dxLayoutControl2Group19
      AlignHorz = ahLeft
      CaptionOptions.Text = #3626#3634#3648#3627#3605#3640#3607#3637#3656#3652#3617#3656#3617#3637#3611#3619#3632#3592#3635#3648#3604#3639#3629#3609
      Control = cxDBLookupComboBox3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 187
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Group20: TdxLayoutGroup
      Parent = dxLayoutControl2Group19
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl2Item25: TdxLayoutItem
      Parent = dxLayoutControl2Group20
      CaptionOptions.Text = 'cxDBCheckBox26'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox26
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 79
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl2Item26: TdxLayoutItem
      Parent = dxLayoutControl2Group20
      CaptionOptions.Text = #3619#3632#3610#3640#3630#3629#3619#3660#3650#3617#3609#3607#3637#3656#3651#3594#3657
      Control = cxDBTextEdit21
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 330
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group2: TdxLayoutGroup
      Parent = dxLayoutGroup1
      CaptionOptions.Text = #3588#3633#3604#3585#3619#3629#3591#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldTabbed
      ShowBorder = False
      TabbedOptions.Rotate = True
      TabbedOptions.TabPosition = tpLeft
      Index = 0
    end
    object dxLayoutControl1Group1: TdxLayoutGroup
      Parent = dxLayoutControl2Group13
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item1: TdxLayoutItem
      Parent = dxLayoutControl1Group4
      CaptionOptions.Text = 'cxDBCheckBox13'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox13
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 78
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item2: TdxLayoutItem
      Parent = dxLayoutControl1Group4
      Control = cxDBTextEdit6
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 351
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group4: TdxLayoutGroup
      Parent = dxLayoutControl1Group1
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item3: TdxLayoutItem
      Parent = dxLayoutControl1Group7
      CaptionOptions.Text = 'cxDBCheckBox14'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox14
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 133
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item4: TdxLayoutItem
      Parent = dxLayoutControl1Group6
      CaptionOptions.Text = 'cxDBCheckBox15'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox15
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 125
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item5: TdxLayoutItem
      Parent = dxLayoutControl1Group7
      Control = cxDBTextEdit7
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group5: TdxLayoutGroup
      Parent = dxLayoutControl2Group12
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item6: TdxLayoutItem
      Parent = dxLayoutControl1Group6
      Control = cxDBTextEdit8
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 347
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group6: TdxLayoutGroup
      Parent = dxLayoutControl1Group5
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group7: TdxLayoutGroup
      Parent = dxLayoutControl1Group5
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group10: TdxLayoutGroup
      Parent = dxLayoutControl1Group12
      CaptionOptions.Text = #3611#3619#3632#3623#3633#3605#3636#3585#3634#3619#3648#3611#3655#3609#3650#3619#3588
      ButtonOptions.Buttons = <>
      Index = 2
    end
    object dxLayoutControl1Group13: TdxLayoutGroup
      Parent = dxLayoutControl1Group10
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group16: TdxLayoutGroup
      Parent = dxLayoutControl1Group13
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item27: TdxLayoutItem
      Parent = dxLayoutControl1Group16
      CaptionOptions.Text = 'cxDBCheckBox23'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox40
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 82
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item28: TdxLayoutItem
      Parent = dxLayoutControl1Group16
      CaptionOptions.Text = 'cxDBCheckBox24'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox41
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 61
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item29: TdxLayoutItem
      Parent = dxLayoutControl1Group13
      CaptionOptions.Text = 'cxDBCheckBox25'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox42
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 96
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item30: TdxLayoutItem
      Parent = dxLayoutControl1Group13
      CaptionOptions.Text = 'cxDBCheckBox29'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox43
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 56
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item31: TdxLayoutItem
      Parent = dxLayoutControl1Group13
      CaptionOptions.Text = 'cxDBCheckBox30'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox44
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 95
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl1Group15: TdxLayoutGroup
      Parent = dxLayoutControl1Group10
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item32: TdxLayoutItem
      Parent = dxLayoutControl1Group15
      CaptionOptions.Text = 'cxDBCheckBox31'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox45
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 53
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item33: TdxLayoutItem
      Parent = dxLayoutControl1Group15
      CaptionOptions.Text = 'cxDBCheckBox32'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox46
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 118
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item34: TdxLayoutItem
      Parent = dxLayoutControl1Group15
      CaptionOptions.Text = 'cxDBCheckBox33'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox47
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 54
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item35: TdxLayoutItem
      Parent = dxLayoutControl1Group15
      Control = cxDBTextEdit17
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 389
      ControlOptions.ShowBorder = False
      Index = 3
    end
  end
  object ScreenCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenCDSBeforePost
    Left = 448
    Top = 120
  end
  object ScreenDS: TDataSource
    DataSet = ScreenCDS
    Left = 496
    Top = 136
  end
  object ScreenCheckCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenCheckCDSBeforePost
    Left = 520
    Top = 312
  end
  object ScreenCheckDS: TDataSource
    DataSet = ScreenCheckCDS
    Left = 568
    Top = 328
  end
  object ScreenOtherCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenOtherCDSBeforePost
    Left = 280
    Top = 248
  end
  object ScreenOtherDS: TDataSource
    DataSet = ScreenOtherCDS
    Left = 328
    Top = 248
  end
  object ScreenCheckTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 632
    Top = 64
  end
  object ScreenCheckTypeDS: TDataSource
    DataSet = ScreenCheckTypeCDS
    Left = 696
    Top = 80
  end
  object ScreenOtherListCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 288
    Top = 96
  end
  object ScreenOtherListDS: TDataSource
    DataSet = ScreenOtherListCDS
    Left = 344
    Top = 104
  end
  object CheckOvstCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 712
    Top = 16
  end
  object CheckOvstDS: TDataSource
    DataSet = CheckOvstCDS
    Left = 784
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
