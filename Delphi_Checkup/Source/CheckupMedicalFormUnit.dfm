object CheckupMedicalForm: TCheckupMedicalForm
  Left = 0
  Top = 0
  Caption = 'CheckupMedicalForm'
  ClientHeight = 991
  ClientWidth = 1225
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 1225
    Height = 40
    Align = alTop
    Caption = #3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    DesignSize = (
      1225
      40)
    object cxButton5: TcxButton
      Left = 1147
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
  object Panel1: TPanel
    Left = 0
    Top = 950
    Width = 1225
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    ExplicitTop = 684
    DesignSize = (
      1225
      41)
    object CloseButton: TcxButton
      Left = 1138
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
    object SaveButton: TcxButton
      Left = 1057
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = SaveButtonClick
    end
    object cxButton7: TcxButton
      Left = 209
      Top = 6
      Width = 81
      Height = 25
      Anchors = [akLeft, akTop, akBottom]
      Caption = #3614#3636#3617#3614#3660
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = cxButton7Click
    end
    object cxComboBox1: TcxComboBox
      Left = 9
      Top = 6
      Properties.IncrementalFiltering = True
      TabOrder = 3
      Text = '  '#3648#3621#3639#3629#3585' Printer'
      Width = 194
    end
    object cxButton4: TcxButton
      Left = 296
      Top = 6
      Width = 113
      Height = 25
      Anchors = [akLeft, akTop, akBottom]
      Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619#3629#3639#3656#3609#3654
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 4
      OnClick = cxButton4Click
    end
    object PrintAutoCheckBox: TcxCheckBox
      Left = 952
      Top = 9
      Anchors = [akTop, akRight]
      Caption = #3614#3636#3617#3614#3660#3648#3617#3639#3656#3629#3610#3633#3609#3607#3638#3585
      TabOrder = 5
      Transparent = True
    end
  end
  object PanelInform: TPanel
    Left = 0
    Top = 40
    Width = 1225
    Height = 130
    Align = alTop
    Caption = 'information'
    TabOrder = 2
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 170
    Width = 1225
    Height = 5
    AlignSplitter = salTop
    Control = PanelInform
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 216
    Width = 1225
    Height = 734
    Align = alClient
    TabOrder = 4
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    LookAndFeel.SkinName = ''
    ExplicitHeight = 468
    ClientRectBottom = 734
    ClientRectRight = 1225
    ClientRectTop = 27
    object cxTabSheet4: TcxTabSheet
      Caption = #3586#3657#3629#3617#3641#3621#3607#3633#3656#3623#3652#3611
      ImageIndex = 0
      ExplicitHeight = 441
      object ScreenGroup: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Alignment = alRightBottom
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        TabOrder = 0
        ExplicitHeight = 441
        Height = 707
        Width = 1225
        object dxLayoutControl1: TdxLayoutControl
          Left = 2
          Top = 2
          Width = 1202
          Height = 703
          Align = alClient
          TabOrder = 0
          LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
          ExplicitHeight = 437
          object cxDBCheckBox13: TcxDBCheckBox
            Left = 10000
            Top = 10000
            Caption = #3626#3641#3610#3610#3640#3627#3619#3637#3656
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 68
            Transparent = True
            Visible = False
          end
          object cxDBTextEdit6: TcxDBTextEdit
            Left = 10000
            Top = 10000
            Style.HotTrack = False
            TabOrder = 72
            Visible = False
            Width = 283
          end
          object cxDBTextEdit7: TcxDBTextEdit
            Left = 10000
            Top = 10000
            Style.HotTrack = False
            TabOrder = 67
            Visible = False
            Width = 283
          end
          object cxDBCheckBox14: TcxDBCheckBox
            Left = 10000
            Top = 10000
            Caption = #3604#3639#3656#3617#3626#3640#3619#3634
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 66
            Transparent = True
            Visible = False
          end
          object cxDBTextEdit8: TcxDBTextEdit
            Left = 10000
            Top = 10000
            Style.HotTrack = False
            TabOrder = 76
            Visible = False
            Width = 287
          end
          object cxDBCheckBox15: TcxDBCheckBox
            Left = 10000
            Top = 10000
            Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 75
            Transparent = True
            Visible = False
          end
          object cxDBCheckBox16: TcxDBCheckBox
            Left = 10000
            Top = 10000
            Caption = #3629#3634#3627#3634#3619#3648#3626#3619#3636#3617
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 73
            Transparent = True
            Visible = False
          end
          object cxDBTextEdit9: TcxDBTextEdit
            Left = 10000
            Top = 10000
            Style.HotTrack = False
            TabOrder = 74
            Visible = False
            Width = 287
          end
          object cxDBLookupComboBox1: TcxDBLookupComboBox
            Left = 89
            Top = 1887
            DataBinding.DataField = 'ckup_visit_status_type_id'
            DataBinding.DataSource = checkupOVSTDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_visit_status_type_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_visit_status_type_name'
              end>
            Properties.ListSource = visitStatusDS
            Style.HotTrack = False
            TabOrder = 58
            Width = 145
          end
          object cxDBLookupComboBox2: TcxDBLookupComboBox
            Left = 322
            Top = 1887
            DataBinding.DataField = 'ckup_service_type_id'
            DataBinding.DataSource = checkupOVSTDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_service_type_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_service_type_name'
              end>
            Properties.ListSource = BMSCheckupDM.CkServiceTypeDS
            Style.HotTrack = False
            TabOrder = 59
            Width = 145
          end
          object cxDBTextEdit5: TcxDBTextEdit
            Left = 588
            Top = 447
            DataBinding.DataField = 'ckup_scr_other'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 35
            Width = 283
          end
          object cxDBDateEdit1: TcxDBDateEdit
            Left = 559
            Top = 1887
            DataBinding.DataField = 'ckup_report_result_date'
            DataBinding.DataSource = checkupOVSTDS
            Properties.View = cavClassic
            Style.HotTrack = False
            TabOrder = 60
            Width = 121
          end
          object cxDBTextEdit13: TcxDBTextEdit
            Left = 196
            Top = 449
            DataBinding.DataField = 'ckup_scr_his_med_allergy_note'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 20
            Width = 239
          end
          object cxDBMemo2: TcxDBMemo
            Left = 243
            Top = 1665
            DataBinding.DataField = 'ckup_result_recommend'
            DataBinding.DataSource = checkupOVSTDS
            Properties.ScrollBars = ssVertical
            Style.HotTrack = False
            TabOrder = 57
            Height = 202
            Width = 956
          end
          object cxDBRadioGroup1: TcxDBRadioGroup
            Left = 0
            Top = 1630
            Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
            DataBinding.DataField = 'ckup_result'
            DataBinding.DataSource = checkupOVSTDS
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3611#3585#3605#3636
                Value = #3611#3585#3605#3636
              end
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = #3612#3636#3604#3611#3585#3605#3636
              end>
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.NativeStyle = False
            TabOrder = 55
            Transparent = True
            Height = 250
            Width = 145
          end
          object VitalSignPanel: TPanel
            Left = 0
            Top = 0
            Width = 1208
            Height = 185
            Caption = 'VitalSignPanel'
            Color = 16053234
            ParentBackground = False
            TabOrder = 0
          end
          object HistoryWorkPanel: TPanel
            Left = 0
            Top = 203
            Width = 1208
            Height = 77
            Caption = 'HistoryWorkPanel'
            Color = 16053234
            ParentBackground = False
            TabOrder = 1
          end
          object cxDBCheckBox20: TcxDBCheckBox
            Left = 9
            Top = 1159
            Caption = #3648#3588#3618#3612#3656#3634#3605#3633#3604
            DataBinding.DataField = 'ckup_scr_operate'
            DataBinding.DataSource = ScreenDS
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 40
            Transparent = True
            OnKeyPress = cxDBCheckBox1KeyPress
          end
          object cxDBCheckBox19: TcxDBCheckBox
            Left = 9
            Top = 1363
            Caption = #3648#3588#3618#3611#3619#3632#3626#3610#3629#3640#3610#3633#3605#3636#3648#3627#3605#3640#3619#3657#3634#3618#3649#3619#3591
            DataBinding.DataField = 'ckup_scr_accident'
            DataBinding.DataSource = ScreenDS
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 42
            Transparent = True
            OnClick = cxDBCheckBox19Click
          end
          object cxDBCheckBox22: TcxDBCheckBox
            Left = 9
            Top = 1442
            Caption = #3619#3656#3634#3591#3585#3634#3618#3612#3636#3604#3611#3585#3605#3636'/'#3614#3636#3585#3634#3619
            DataBinding.DataField = 'ckup_scr_disabled'
            DataBinding.DataSource = ScreenDS
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 44
            Transparent = True
            OnClick = cxDBCheckBox22Click
          end
          object cxDBCheckBox18: TcxDBCheckBox
            Left = 9
            Top = 968
            Caption = #3648#3588#3618' Admit'
            DataBinding.DataField = 'ckup_scr_admit'
            DataBinding.DataSource = ScreenDS
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'Y'
            Properties.ValueUnchecked = 'N'
            Style.HotTrack = False
            TabOrder = 38
            Transparent = True
          end
          object cxGrid8: TcxGrid
            Left = 9
            Top = 995
            Width = 1190
            Height = 109
            TabOrder = 39
            OnEnter = cxGrid8Enter
            object cxGrid8DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Visible = True
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = AdmitDS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsData.Appending = True
              OptionsView.GroupByBox = False
              object cxGrid8DBTableView1Column1: TcxGridDBColumn
                Caption = #3621#3635#3604#3633#3610
                OnGetDisplayText = cxGrid8DBTableView1Column1GetDisplayText
                Width = 42
              end
              object cxGrid8DBTableView1Column2: TcxGridDBColumn
                Caption = #3650#3619#3588
                DataBinding.FieldName = 'ckup_scr_his_admit_diag'
                Width = 217
              end
              object cxGrid8DBTableView1Column3: TcxGridDBColumn
                Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621
                DataBinding.FieldName = 'ckup_scr_his_admit_hos'
                Width = 206
              end
              object cxGrid8DBTableView1Column4: TcxGridDBColumn
                Caption = #3614'.'#3624'.'
                DataBinding.FieldName = 'ckup_scr_his_admit_year'
                Width = 71
              end
              object cxGrid8DBTableView1Column5: TcxGridDBColumn
                Caption = #3629#3634#3618#3640
                DataBinding.FieldName = 'ckup_scr_his_admit_age'
                Width = 57
              end
            end
            object cxGrid8Level1: TcxGridLevel
              GridView = cxGrid8DBTableView1
            end
          end
          object cxGrid9: TcxGrid
            Left = 9
            Top = 1186
            Width = 1190
            Height = 122
            TabOrder = 41
            OnEnter = cxGrid9Enter
            object cxGrid9DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Visible = True
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = OperatorDS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsData.Appending = True
              OptionsView.GroupByBox = False
              object cxGrid9DBTableView1Column1: TcxGridDBColumn
                Caption = #3621#3635#3604#3633#3610
                OnGetDisplayText = cxGrid9DBTableView1Column1GetDisplayText
                Width = 46
              end
              object cxGrid9DBTableView1Column2: TcxGridDBColumn
                Caption = #3650#3619#3588
                DataBinding.FieldName = 'ckup_scr_his_operate_diag'
                Width = 223
              end
              object cxGrid9DBTableView1Column3: TcxGridDBColumn
                Caption = #3650#3619#3591#3614#3618#3634#3610#3634#3621
                DataBinding.FieldName = 'ckup_scr_his_operate_hos'
                Width = 208
              end
              object cxGrid9DBTableView1Column4: TcxGridDBColumn
                Caption = #3614'.'#3624'.'
                DataBinding.FieldName = 'ckup_scr_his_operate_year'
                Width = 75
              end
              object cxGrid9DBTableView1Column5: TcxGridDBColumn
                Caption = #3629#3634#3618#3640
                DataBinding.FieldName = 'ckup_scr_his_operate_age'
                Width = 52
              end
            end
            object cxGrid9Level1: TcxGridLevel
              GridView = cxGrid9DBTableView1
            end
          end
          object cxDBTextEdit16: TcxDBTextEdit
            Left = 200
            Top = 1521
            DataBinding.DataField = 'ckup_scr_drugs_note'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 48
            OnKeyPress = cxDBTextEdit1KeyPress
            Width = 999
          end
          object cxDBTextEdit1: TcxDBTextEdit
            Left = 171
            Top = 1586
            DataBinding.DataField = 'ckup_scr_smoke_note'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 54
            OnKeyPress = cxDBTextEdit1KeyPress
            Width = 1028
          end
          object cxDBTextEdit2: TcxDBTextEdit
            Left = 262
            Top = 1552
            DataBinding.DataField = 'ckup_scr_drink_note'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.HotTrack = False
            Style.IsFontAssigned = True
            TabOrder = 51
            OnKeyPress = cxDBTextEdit1KeyPress
            Width = 937
          end
          object cxDBTextEdit11: TcxDBTextEdit
            Left = 177
            Top = 1363
            DataBinding.DataField = 'ckup_scr_accident_note'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 43
            Width = 1022
          end
          object cxDBTextEdit12: TcxDBTextEdit
            Left = 151
            Top = 1442
            DataBinding.DataField = 'ckup_scr_disabled_note'
            DataBinding.DataSource = ScreenDS
            Style.HotTrack = False
            TabOrder = 45
            Width = 1048
          end
          object cxDBRadioGroup2: TcxDBRadioGroup
            Left = 9
            Top = 333
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_his_med_tb'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.ClearKey = 16452
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = [bLeft]
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.Shadow = False
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 2
            Transparent = True
            Height = 20
            Width = 136
          end
          object cxLabel1: TcxLabel
            Left = 152
            Top = 333
            Caption = #3623#3633#3603#3650#3619#3588#3611#3629#3604'     '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel2: TcxLabel
            Left = 152
            Top = 361
            Caption = #3650#3619#3588#3627#3633#3623#3651#3592'         '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup3: TcxDBRadioGroup
            Left = 9
            Top = 361
            Alignment = alRightBottom
            Ctl3D = False
            DataBinding.DataField = 'ckup_scr_heart'
            DataBinding.DataSource = ScreenDS
            ParentCtl3D = False
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = [bLeft]
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 6
            Transparent = True
            Height = 23
            Width = 136
          end
          object cxLabel4: TcxLabel
            Left = 152
            Top = 391
            Caption = #3607#3634#3591#3648#3604#3636#3609#3629#3634#3627#3634#3619'  '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup4: TcxDBRadioGroup
            Left = 9
            Top = 391
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_his_med_track'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = [bLeft]
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 10
            Transparent = True
            Height = 23
            Width = 136
          end
          object cxLabel7: TcxLabel
            Left = 152
            Top = 421
            Caption = #3604#3637#3595#3657#3634#3609'             '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup5: TcxDBRadioGroup
            Left = 9
            Top = 421
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_anemia'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 14
            Transparent = True
            Height = 21
            Width = 136
          end
          object cxLabel8: TcxLabel
            Left = 152
            Top = 449
            Caption = #3616#3641#3617#3636#3649#3614#3657
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup6: TcxDBRadioGroup
            Left = 9
            Top = 449
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_his_med_allergy'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.Shadow = False
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 18
            Transparent = True
            Height = 21
            Width = 136
          end
          object cxLabel9: TcxLabel
            Left = 396
            Top = 333
            Caption = #3650#3619#3588#3648#3610#3634#3627#3623#3634#3609'            '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel10: TcxLabel
            Left = 400
            Top = 361
            AutoSize = False
            Caption = #3650#3619#3588#3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3626#3641#3591
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
            Height = 23
            Width = 113
          end
          object cxLabel11: TcxLabel
            Left = 396
            Top = 391
            Caption = #3650#3619#3588#3652#3605
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel12: TcxLabel
            Left = 394
            Top = 421
            Caption = #3594#3633#3585'/'#3621#3617#3594#3633#3585
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup7: TcxDBRadioGroup
            Left = 247
            Top = 333
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_dm'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 4
            Transparent = True
            Height = 21
            Width = 142
          end
          object cxDBRadioGroup8: TcxDBRadioGroup
            Left = 246
            Top = 361
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_ht'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 8
            Transparent = True
            Height = 23
            Width = 147
          end
          object cxDBRadioGroup9: TcxDBRadioGroup
            Left = 246
            Top = 391
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_his_med_kidney'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 12
            Transparent = True
            Height = 23
            Width = 143
          end
          object cxDBRadioGroup10: TcxDBRadioGroup
            Left = 245
            Top = 421
            Alignment = alRightBottom
            DataBinding.DataField = 'ckup_scr_his_med_epilepsy'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 16
            Transparent = True
            Height = 21
            Width = 142
          end
          object cxLabel13: TcxLabel
            Left = 668
            Top = 333
            Caption = #3627#3629#3610#3627#3639#3604'               '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel14: TcxLabel
            Left = 667
            Top = 361
            Caption = #3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605#3605#3656#3635'    '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel15: TcxLabel
            Left = 668
            Top = 389
            Caption = #3629#3623#3633#3618#3623#3632#3626#3639#3610#3614#3633#3609#3608#3640#3660'           '
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel16: TcxLabel
            Left = 668
            Top = 420
            Caption = #3626#3617#3629#3591'/'#3592#3636#3605' '#3611#3619#3632#3626#3634#3607
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxDBRadioGroup11: TcxDBRadioGroup
            Left = 520
            Top = 333
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_his_med_asthma'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TextStyle = []
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 21
            Transparent = True
            Height = 21
            Width = 141
          end
          object cxDBRadioGroup12: TcxDBRadioGroup
            Left = 520
            Top = 361
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_low_ht'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 25
            Transparent = True
            Height = 21
            Width = 140
          end
          object cxDBRadioGroup13: TcxDBRadioGroup
            Left = 520
            Top = 389
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_his_med_sex'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 29
            Transparent = True
            Height = 23
            Width = 141
          end
          object cxDBRadioGroup14: TcxDBRadioGroup
            Left = 520
            Top = 419
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_his_med_brain'
            DataBinding.DataSource = ScreenDS
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end>
            Style.Edges = []
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 30
            Transparent = True
            Height = 21
            Width = 141
          end
          object cxButton2: TcxButton
            Left = 878
            Top = 447
            Width = 42
            Height = 25
            Caption = 'Clear'
            TabOrder = 36
            OnClick = cxButton2Click
          end
          object cxDBRadioGroup15: TcxDBRadioGroup
            Left = 9
            Top = 1521
            Alignment = alRightCenter
            DataBinding.DataField = 'ckup_scr_drugs'
            DataBinding.DataSource = ScreenDS
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3651#3594#3657
                Value = 'Y'
              end
              item
                Caption = #3652#3617#3656#3651#3594#3657
                Value = 'N'
              end>
            Style.Edges = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 46
            Transparent = True
            Height = 18
            Width = 120
          end
          object cxDBRadioGroup16: TcxDBRadioGroup
            Left = 9
            Top = 1552
            Alignment = alRightCenter
            DataBinding.DataField = 'ckup_scr_drink'
            DataBinding.DataSource = ScreenDS
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3604#3639#3656#3617
                Value = 'Y'
              end
              item
                Caption = #3652#3617#3656#3604#3639#3656#3617
                Value = 'N'
              end>
            Style.Edges = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 49
            Transparent = True
            Height = 27
            Width = 120
          end
          object cxDBRadioGroup17: TcxDBRadioGroup
            Left = 9
            Top = 1586
            Alignment = alRightCenter
            DataBinding.DataField = 'ckup_scr_smoke'
            DataBinding.DataSource = ScreenDS
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = #3626#3641#3610
                Value = 'Y'
              end
              item
                Caption = #3652#3617#3656#3626#3641#3610
                Value = 'N'
              end>
            Style.Edges = []
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 52
            Transparent = True
            Height = 21
            Width = 120
          end
          object cxDBLookupComboBox4: TcxDBLookupComboBox
            Left = 791
            Top = 1887
            DataBinding.DataField = 'ckup_ovst_doctor'
            DataBinding.DataSource = checkupOVSTDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'code'
            Properties.ListColumns = <
              item
                FieldName = 'name'
              end>
            Properties.ListSource = DoctorDS
            Style.HotTrack = False
            TabOrder = 61
            Width = 150
          end
          object cxDBRadioGroup18: TcxDBRadioGroup
            Left = 781
            Top = 333
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_leprosy'
            DataBinding.DataSource = ScreenDS
            ParentBackground = False
            ParentColor = False
            Properties.Columns = 3
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end
              item
                Caption = #3619#3632#3618#3632#3605#3636#3604#3605#3656#3629
                Value = 'W'
              end>
            Style.Color = 16053234
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 23
            Transparent = True
            Height = 21
            Width = 228
          end
          object cxDBRadioGroup19: TcxDBRadioGroup
            Left = 778
            Top = 389
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_filariasis'
            DataBinding.DataSource = ScreenDS
            ParentBackground = False
            ParentColor = False
            Properties.Columns = 3
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end
              item
                Caption = #3629#3634#3585#3634#3619#3648#3611#3655#3609#3607#3637#3656#3619#3633#3591#3648#3585#3637#3618#3592
                Value = 'W'
              end>
            Properties.WordWrap = True
            Style.Color = 16053234
            Style.Edges = [bLeft, bTop, bRight, bBottom]
            Style.LookAndFeel.Kind = lfUltraFlat
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = ''
            Style.TextStyle = []
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.Kind = lfUltraFlat
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 33
            Transparent = True
            Height = 30
            Width = 229
          end
          object cxDBRadioGroup20: TcxDBRadioGroup
            Left = 782
            Top = 361
            Alignment = alCenterCenter
            DataBinding.DataField = 'ckup_scr_syphilis'
            DataBinding.DataSource = ScreenDS
            ParentBackground = False
            ParentColor = False
            Properties.Columns = 3
            Properties.Items = <
              item
                Caption = #3612#3636#3604#3611#3585#3605#3636
                Value = 'Y'
              end
              item
                Caption = #3611#3585#3605#3636
                Value = 'N'
              end
              item
                Caption = #3619#3632#3618#3632#3607#3637#3656' 3'
                Value = 'W'
              end>
            Style.Color = 16053234
            Style.LookAndFeel.SkinName = ''
            Style.TransparentBorder = False
            StyleDisabled.LookAndFeel.SkinName = ''
            TabOrder = 27
            Transparent = True
            Height = 21
            Width = 230
          end
          object cxLabel17: TcxLabel
            Left = 1016
            Top = 333
            Caption = ' '#3650#3619#3588#3648#3619#3639#3657#3629#3609
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel18: TcxLabel
            Left = 10000
            Top = 10000
            Caption = #3650#3619#3588#3648#3607#3657#3634#3594#3657#3634#3591
            Style.HotTrack = False
            Visible = False
          end
          object cxLabel19: TcxLabel
            Left = 10000
            Top = 10000
            Caption = '         '#3650#3619#3588#3595#3636#3615#3636#3621#3636#3626
            Style.HotTrack = False
            Visible = False
          end
          object cxLabel20: TcxLabel
            Left = 10000
            Top = 10000
            Caption = #3648#3611#3655#3609#3607#3637#3656#3619#3633#3591#3648#3585#3637#3618#3592'   '#3650#3619#3588#3648#3607#3657#3634#3594#3657#3634#3591
            Style.HotTrack = False
            Visible = False
          end
          object cxLabel21: TcxLabel
            Left = 1014
            Top = 389
            Caption = ' '#3650#3619#3588#3648#3607#3657#3634#3594#3657#3634#3591
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel22: TcxLabel
            Left = 1019
            Top = 361
            Caption = #3650#3619#3588#3595#3636#3615#3636#3621#3636#3626
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxButton6: TcxButton
            Left = 161
            Top = 1665
            Width = 75
            Height = 25
            Caption = 'Template'
            TabOrder = 56
            OnClick = cxButton6Click
          end
          object cxDBLookupComboBox5: TcxDBLookupComboBox
            Left = 1063
            Top = 1887
            DataBinding.DataField = 'ckup_ovst_doctor_pe'
            DataBinding.DataSource = checkupOVSTDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'code'
            Properties.ListColumns = <
              item
                FieldName = 'name'
              end>
            Properties.ListSource = DoctorDS
            Style.HotTrack = False
            TabOrder = 62
            Width = 145
          end
          object cxLabel23: TcxLabel
            Left = 136
            Top = 1521
            Caption = #3618#3634#3648#3626#3614#3605#3636#3604
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel24: TcxLabel
            Left = 136
            Top = 1552
            Caption = #3648#3588#3619#3639#3656#3629#3591#3604#3639#3656#3617#3649#3629#3621#3585#3629#3630#3629#3621#3660
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxLabel25: TcxLabel
            Left = 136
            Top = 1586
            Caption = #3610#3640#3627#3619#3637#3656
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'MS Sans Serif'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            Transparent = True
          end
          object cxPagecontrol: TcxPageControl
            Left = 0
            Top = 493
            Width = 1208
            Height = 433
            Color = 16053234
            ParentBackground = False
            ParentColor = False
            TabOrder = 37
            Properties.ActivePage = PEGroupBox
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 427
            ClientRectLeft = 3
            ClientRectRight = 1202
            ClientRectTop = 29
            object PEGroupBox: TcxTabSheet
              Caption = #3605#3619#3623#3592#3619#3656#3634#3591#3585#3634#3618
              ImageIndex = 0
            end
            object PatientHistoryTabSheet: TcxTabSheet
              Caption = #3611#3619#3632#3623#3633#3605#3636
              ImageIndex = 1
              OnShow = PatientHistoryTabSheetShow
            end
          end
          object dxLayoutGroup1: TdxLayoutGroup
            AlignHorz = ahClient
            AlignVert = avClient
            LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel2
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 2
            Padding.AssignedValues = [lpavTop]
            ShowBorder = False
            Index = -1
          end
          object dxLayoutControl1Item1: TdxLayoutItem
            Parent = dxLayoutControl1Group6
            CaptionOptions.Visible = False
            Control = cxDBCheckBox13
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 62
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item12: TdxLayoutItem
            Parent = dxLayoutControl1Group6
            Control = cxDBTextEdit6
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 283
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item13: TdxLayoutItem
            Parent = dxLayoutControl1Group5
            Control = cxDBTextEdit7
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 283
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item14: TdxLayoutItem
            Parent = dxLayoutControl1Group5
            CaptionOptions.Visible = False
            Control = cxDBCheckBox14
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 60
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item15: TdxLayoutItem
            Parent = dxLayoutControl1Group4
            Control = cxDBTextEdit8
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 287
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item16: TdxLayoutItem
            Parent = dxLayoutControl1Group4
            CaptionOptions.Visible = False
            Control = cxDBCheckBox15
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 98
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item17: TdxLayoutItem
            Parent = dxLayoutControl1Group3
            CaptionOptions.Visible = False
            Control = cxDBCheckBox16
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 84
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item18: TdxLayoutItem
            Parent = dxLayoutControl1Group3
            Control = cxDBTextEdit9
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 287
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group3: TdxLayoutGroup
            Parent = dxLayoutControl1Group7
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group4: TdxLayoutGroup
            Parent = dxLayoutControl1Group7
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group5: TdxLayoutGroup
            Parent = dxLayoutControl1Group8
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group6: TdxLayoutGroup
            Parent = dxLayoutControl1Group8
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group7: TdxLayoutGroup
            Parent = dxLayoutControl1Group9
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group8: TdxLayoutGroup
            Parent = dxLayoutControl1Group9
            CaptionOptions.Text = 'New Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group9: TdxLayoutGroup
            CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617
            ButtonOptions.Buttons = <>
            LayoutDirection = ldHorizontal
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
            Index = 0
          end
          object dxLayoutControl1Item21: TdxLayoutItem
            Parent = dxLayoutControl1Group11
            CaptionOptions.AlignHorz = taRightJustify
            CaptionOptions.Text = #3611#3619#3632#3648#3616#3607#3610#3619#3636#3585#3634#3619
            Control = cxDBLookupComboBox2
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 145
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group11: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 3
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 10
          end
          object dxLayoutControl2Item17: TdxLayoutItem
            Parent = dxLayoutControl1Group38
            AlignHorz = ahLeft
            AlignVert = avTop
            CaptionOptions.Text = #3648#3611#3655#3609#3650#3619#3588#3629#3639#3656#3609#3654
            Control = cxDBTextEdit5
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 283
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group12: TdxLayoutGroup
            Parent = dxLayoutGroup1
            AlignHorz = ahClient
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 9
            ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item24: TdxLayoutItem
            Parent = dxLayoutControl1Group11
            CaptionOptions.Text = #3623#3633#3609#3607#3637#3656#3619#3634#3618#3591#3634#3609#3612#3621
            Control = cxDBDateEdit1
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 121
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item35: TdxLayoutItem
            Parent = dxLayoutControl1Group10
            Control = cxDBTextEdit13
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 239
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item37: TdxLayoutItem
            Parent = dxLayoutControl1Group14
            AlignHorz = ahClient
            AlignVert = avClient
            CaptionOptions.AlignVert = tavTop
            CaptionOptions.Layout = clTop
            Control = cxDBMemo2
            ControlOptions.OriginalHeight = 85
            ControlOptions.OriginalWidth = 742
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group14: TdxLayoutGroup
            Parent = dxLayoutControl1Group17
            AlignHorz = ahClient
            CaptionOptions.Text = #3588#3635#3649#3609#3632#3609#3635
            SizeOptions.Height = 250
            ButtonOptions.Buttons = <>
            LayoutDirection = ldHorizontal
            Index = 1
          end
          object dxLayoutControl1Item38: TdxLayoutItem
            Parent = dxLayoutControl1Group17
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup1'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup1
            ControlOptions.OriginalHeight = 120
            ControlOptions.OriginalWidth = 145
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group17: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            AlignVert = avClient
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 1
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 9
          end
          object dxLayoutControl1Item36: TdxLayoutItem
            Parent = dxLayoutGroup1
            CaptionOptions.Text = 'Panel3'
            CaptionOptions.Visible = False
            Control = VitalSignPanel
            ControlOptions.AutoColor = True
            ControlOptions.OriginalHeight = 185
            ControlOptions.OriginalWidth = 888
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item20: TdxLayoutItem
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = 'Panel3'
            CaptionOptions.Visible = False
            Control = HistoryWorkPanel
            ControlOptions.AutoColor = True
            ControlOptions.OriginalHeight = 77
            ControlOptions.OriginalWidth = 888
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group20: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3611#3619#3632#3623#3633#3605#3636#3626#3640#3586#3616#3634#3614
            LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
            ButtonOptions.Buttons = <>
            LayoutDirection = ldHorizontal
            Index = 2
          end
          object dxLayoutControl1Group16: TdxLayoutGroup
            Parent = dxLayoutControl1Group20
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 1
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group22: TdxLayoutGroup
            Parent = dxLayoutControl1Group20
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group15: TdxLayoutGroup
            Parent = dxLayoutControl1Group22
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group10: TdxLayoutGroup
            Parent = dxLayoutControl1Group16
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 4
          end
          object dxLayoutControl2Item18: TdxLayoutItem
            Parent = dxLayoutControl1Group2
            AlignHorz = ahLeft
            CaptionOptions.Text = 'cxDBCheckBox20'
            CaptionOptions.Visible = False
            Control = cxDBCheckBox20
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 71
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl2Item35: TdxLayoutItem
            Parent = dxLayoutControl1Group26
            CaptionOptions.Text = 'cxDBCheckBox19'
            CaptionOptions.Visible = False
            Control = cxDBCheckBox19
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 161
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl2Item37: TdxLayoutItem
            Parent = dxLayoutControl1Group27
            CaptionOptions.Text = 'cxDBCheckBox22'
            CaptionOptions.Visible = False
            Control = cxDBCheckBox22
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 135
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl2Item33: TdxLayoutItem
            Parent = dxLayoutControl1Group1
            CaptionOptions.Text = 'cxDBCheckBox18'
            CaptionOptions.Visible = False
            Control = cxDBCheckBox18
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 121
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item2: TdxLayoutItem
            Parent = dxLayoutControl1Group1
            CaptionOptions.Text = 'cxGrid8'
            CaptionOptions.Visible = False
            Control = cxGrid8
            ControlOptions.OriginalHeight = 109
            ControlOptions.OriginalWidth = 860
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group1: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3648#3588#3618' admit '#3651#3609#3650#3619#3591#3614#3618#3634#3610#3634#3621
            ButtonOptions.Buttons = <>
            Index = 4
          end
          object dxLayoutControl1Item3: TdxLayoutItem
            Parent = dxLayoutControl1Group2
            CaptionOptions.Text = 'cxGrid9'
            CaptionOptions.Visible = False
            Control = cxGrid9
            ControlOptions.OriginalHeight = 122
            ControlOptions.OriginalWidth = 860
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group2: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3648#3588#3618#3612#3656#3634#3605#3633#3604
            ButtonOptions.Buttons = <>
            Index = 5
          end
          object dxLayoutControl2Item21: TdxLayoutItem
            Parent = dxLayoutControl1Group21
            AlignHorz = ahClient
            CaptionOptions.Text = #3618#3634#3648#3626#3614#3605#3636#3604
            CaptionOptions.Visible = False
            Control = cxDBTextEdit16
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 702
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Group21: TdxLayoutGroup
            Parent = dxLayoutControl1Group23
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            ItemIndex = 2
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl2Group1: TdxLayoutGroup
            Parent = dxLayoutControl1Group23
            CaptionOptions.Text = #3626#3640#3619#3634
            ButtonOptions.Buttons = <>
            ItemIndex = 1
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 2
          end
          object dxLayoutControl2Item2: TdxLayoutItem
            Parent = dxLayoutControl2Group1
            AlignHorz = ahClient
            CaptionOptions.Text = #3610#3640#3627#3619#3637#3656
            CaptionOptions.Visible = False
            Control = cxDBTextEdit1
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 702
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl2Group7: TdxLayoutGroup
            Parent = dxLayoutControl1Group23
            CaptionOptions.Text = #3610#3640#3627#3619#3637#3656
            ButtonOptions.Buttons = <>
            ItemIndex = 1
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl2Item4: TdxLayoutItem
            Parent = dxLayoutControl2Group7
            AlignHorz = ahClient
            CaptionOptions.Text = #3648#3588#3619#3639#3656#3629#3591#3604#3639#3656#3617#3649#3629#3621#3585#3629#3630#3629#3621#3660
            CaptionOptions.Visible = False
            Control = cxDBTextEdit2
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 702
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Group23: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3585#3634#3619#3648#3626#3614#3605#3636#3604
            ButtonOptions.Buttons = <>
            ItemIndex = 2
            Index = 8
          end
          object dxLayoutControl2Item36: TdxLayoutItem
            Parent = dxLayoutControl1Group26
            AlignHorz = ahClient
            CaptionOptions.Text = 'cxDBTextEdit11'
            CaptionOptions.Visible = False
            Control = cxDBTextEdit11
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 715
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group26: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3611#3619#3632#3626#3610#3629#3640#3610#3633#3605#3636#3648#3627#3605#3640
            ButtonOptions.Buttons = <>
            LayoutDirection = ldHorizontal
            Index = 6
          end
          object dxLayoutControl1Item6: TdxLayoutItem
            Parent = dxLayoutControl1Group27
            AlignHorz = ahClient
            CaptionOptions.Text = 'cxDBTextEdit12'
            CaptionOptions.Visible = False
            Control = cxDBTextEdit12
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 715
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group27: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3619#3656#3634#3591#3585#3634#3618#3612#3636#3604#3611#3585#3605#3636
            ButtonOptions.Buttons = <>
            LayoutDirection = ldHorizontal
            Index = 7
          end
          object dxLayoutControl1Group28: TdxLayoutGroup
            Parent = dxLayoutAutoCreatedGroup1
            AlignHorz = ahLeft
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item5: TdxLayoutItem
            Parent = dxLayoutControl1Group28
            CaptionOptions.Text = 'cxDBRadioGroup2'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup2
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 136
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item7: TdxLayoutItem
            Parent = dxLayoutControl1Group28
            CaptionOptions.Text = 'cxLabel1'
            CaptionOptions.Visible = False
            Control = cxLabel1
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 88
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item8: TdxLayoutItem
            Parent = dxLayoutControl1Group29
            CaptionOptions.Text = 'cxLabel2'
            CaptionOptions.Visible = False
            Control = cxLabel2
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 87
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group29: TdxLayoutGroup
            Parent = dxLayoutControl1Group16
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item9: TdxLayoutItem
            Parent = dxLayoutControl1Group29
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup3'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup3
            ControlOptions.OriginalHeight = 22
            ControlOptions.OriginalWidth = 136
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item10: TdxLayoutItem
            Parent = dxLayoutControl1Group30
            CaptionOptions.Text = 'cxLabel4'
            CaptionOptions.Visible = False
            Control = cxLabel4
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 87
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group30: TdxLayoutGroup
            Parent = dxLayoutControl1Group16
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 3
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item11: TdxLayoutItem
            Parent = dxLayoutControl1Group30
            CaptionOptions.Text = 'cxDBRadioGroup4'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup4
            ControlOptions.OriginalHeight = 23
            ControlOptions.OriginalWidth = 136
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item22: TdxLayoutItem
            Parent = dxLayoutControl1Group31
            CaptionOptions.Text = 'cxLabel7'
            CaptionOptions.Visible = False
            Control = cxLabel7
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 86
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group31: TdxLayoutGroup
            Parent = dxLayoutControl1Group16
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 3
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 3
          end
          object dxLayoutControl1Item23: TdxLayoutItem
            Parent = dxLayoutControl1Group31
            CaptionOptions.Text = 'cxDBRadioGroup5'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup5
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 136
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item25: TdxLayoutItem
            Parent = dxLayoutControl1Group10
            CaptionOptions.Text = 'cxLabel8'
            CaptionOptions.Visible = False
            Control = cxLabel8
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 37
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item26: TdxLayoutItem
            Parent = dxLayoutControl1Group10
            CaptionOptions.Text = 'cxDBRadioGroup6'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup6
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 136
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item27: TdxLayoutItem
            Parent = dxLayoutControl1Group24
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel9'
            CaptionOptions.Visible = False
            Control = cxLabel9
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 117
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group24: TdxLayoutGroup
            Parent = dxLayoutAutoCreatedGroup1
            AlignHorz = ahClient
            AlignVert = avTop
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 1
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item29: TdxLayoutItem
            Parent = dxLayoutControl1Group29
            AlignHorz = ahClient
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel10'
            CaptionOptions.Visible = False
            Control = cxLabel10
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 100
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutControl1Group32: TdxLayoutGroup
            Parent = dxLayoutControl1Group22
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item34: TdxLayoutItem
            Parent = dxLayoutControl1Group30
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel11'
            CaptionOptions.Visible = False
            Control = cxLabel11
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 37
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutControl1Group33: TdxLayoutGroup
            Parent = dxLayoutControl1Group15
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item41: TdxLayoutItem
            Parent = dxLayoutControl1Group31
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel12'
            CaptionOptions.Visible = False
            Control = cxLabel12
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 56
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutControl1Group34: TdxLayoutGroup
            Parent = dxLayoutControl1Group15
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item42: TdxLayoutItem
            Parent = dxLayoutControl1Group24
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup7'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup7
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 142
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item43: TdxLayoutItem
            Parent = dxLayoutControl1Group29
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup8'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup8
            ControlOptions.OriginalHeight = 23
            ControlOptions.OriginalWidth = 147
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item44: TdxLayoutItem
            Parent = dxLayoutControl1Group30
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup9'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup9
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 143
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item45: TdxLayoutItem
            Parent = dxLayoutControl1Group31
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup10'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup10
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 142
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item30: TdxLayoutItem
            Parent = dxLayoutControl1Group35
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel13'
            CaptionOptions.Visible = False
            Control = cxLabel13
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 106
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group35: TdxLayoutGroup
            Parent = dxLayoutControl1Group39
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 2
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item32: TdxLayoutItem
            Parent = dxLayoutControl1Group36
            CaptionOptions.Text = 'cxLabel14'
            CaptionOptions.Visible = False
            Control = cxLabel14
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 108
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group36: TdxLayoutGroup
            Parent = dxLayoutControl1Group39
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 3
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item46: TdxLayoutItem
            Parent = dxLayoutAutoCreatedGroup2
            AlignHorz = ahClient
            AlignVert = avTop
            CaptionOptions.Text = 'cxLabel15'
            CaptionOptions.Visible = False
            Control = cxLabel15
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 69
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Group37: TdxLayoutGroup
            Parent = dxLayoutControl1Group39
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 3
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item47: TdxLayoutItem
            Parent = dxLayoutAutoCreatedGroup2
            AlignHorz = ahLeft
            AlignVert = avBottom
            CaptionOptions.Text = 'cxLabel16'
            CaptionOptions.Visible = False
            Control = cxLabel16
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 103
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group38: TdxLayoutGroup
            Parent = dxLayoutControl1Group39
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            LayoutDirection = ldHorizontal
            ShowBorder = False
            Index = 3
          end
          object dxLayoutControl1Item48: TdxLayoutItem
            Parent = dxLayoutControl1Group35
            CaptionOptions.Text = 'cxDBRadioGroup11'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup11
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 141
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item49: TdxLayoutItem
            Parent = dxLayoutControl1Group36
            CaptionOptions.Text = 'cxDBRadioGroup12'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup12
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 140
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item50: TdxLayoutItem
            Parent = dxLayoutAutoCreatedGroup3
            CaptionOptions.Text = 'cxDBRadioGroup13'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup13
            ControlOptions.OriginalHeight = 23
            ControlOptions.OriginalWidth = 139
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item51: TdxLayoutItem
            Parent = dxLayoutAutoCreatedGroup3
            AlignHorz = ahLeft
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup14'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup14
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 141
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Item4: TdxLayoutItem
            Parent = dxLayoutControl1Group38
            AlignHorz = ahLeft
            AlignVert = avClient
            CaptionOptions.Text = 'cxButton2'
            CaptionOptions.Visible = False
            Control = cxButton2
            ControlOptions.OriginalHeight = 25
            ControlOptions.OriginalWidth = 42
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutControl1Group39: TdxLayoutGroup
            Parent = dxLayoutControl1Group20
            CaptionOptions.Text = 'Hidden Group'
            ButtonOptions.Buttons = <>
            Hidden = True
            ItemIndex = 1
            ShowBorder = False
            Index = 2
          end
          object dxLayoutControl1Item31: TdxLayoutItem
            Parent = dxLayoutControl1Group21
            CaptionOptions.Text = 'cxDBRadioGroup15'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup15
            ControlOptions.OriginalHeight = 18
            ControlOptions.OriginalWidth = 120
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item28: TdxLayoutItem
            Parent = dxLayoutControl2Group7
            CaptionOptions.Text = 'cxDBRadioGroup16'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup16
            ControlOptions.OriginalHeight = 27
            ControlOptions.OriginalWidth = 120
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutControl1Item33: TdxLayoutItem
            Parent = dxLayoutControl2Group1
            CaptionOptions.Text = 'cxDBRadioGroup17'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup17
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 120
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutItem1: TdxLayoutItem
            Parent = dxLayoutControl1Group11
            CaptionOptions.Text = #3649#3614#3607#3618#3660#3612#3641#3657#3619#3634#3618#3591#3634#3609#3612#3621
            Control = cxDBLookupComboBox4
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 150
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
            Parent = dxLayoutControl1Group16
            LayoutDirection = ldHorizontal
            Index = 0
          end
          object dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup
            Parent = dxLayoutControl1Group37
            Index = 0
          end
          object dxLayoutAutoCreatedGroup2: TdxLayoutAutoCreatedGroup
            Parent = dxLayoutControl1Group37
            Index = 1
          end
          object dxLayoutItem2: TdxLayoutItem
            Parent = dxLayoutControl1Group35
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup18'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup18
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 228
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutItem3: TdxLayoutItem
            Parent = dxLayoutControl1Group37
            AlignHorz = ahLeft
            AlignVert = avTop
            CaptionOptions.Text = 'cxDBRadioGroup19'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup19
            ControlOptions.AutoColor = True
            ControlOptions.OriginalHeight = 30
            ControlOptions.OriginalWidth = 229
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutItem4: TdxLayoutItem
            Parent = dxLayoutControl1Group36
            AlignVert = avClient
            CaptionOptions.Text = 'cxDBRadioGroup20'
            CaptionOptions.Visible = False
            Control = cxDBRadioGroup20
            ControlOptions.AutoColor = True
            ControlOptions.OriginalHeight = 21
            ControlOptions.OriginalWidth = 230
            ControlOptions.ShowBorder = False
            Index = 2
          end
          object dxLayoutItem5: TdxLayoutItem
            Parent = dxLayoutControl1Group35
            CaptionOptions.Text = 'cxLabel17'
            CaptionOptions.Visible = False
            Control = cxLabel17
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 54
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutItem6: TdxLayoutItem
            CaptionOptions.Text = 'cxLabel18'
            CaptionOptions.Visible = False
            Control = cxLabel18
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 56
            ControlOptions.ShowBorder = False
            Index = -1
          end
          object dxLayoutItem7: TdxLayoutItem
            CaptionOptions.Text = 'cxLabel19'
            CaptionOptions.Visible = False
            Control = cxLabel19
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 77
            ControlOptions.ShowBorder = False
            Index = -1
          end
          object dxLayoutItem8: TdxLayoutItem
            AlignHorz = ahRight
            CaptionOptions.Text = 'cxLabel20'
            CaptionOptions.Visible = False
            Control = cxLabel20
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 143
            ControlOptions.ShowBorder = False
            Index = -1
          end
          object dxLayoutItem9: TdxLayoutItem
            Parent = dxLayoutControl1Group37
            CaptionOptions.Text = 'cxLabel21'
            CaptionOptions.Visible = False
            Control = cxLabel21
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 65
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutItem10: TdxLayoutItem
            Parent = dxLayoutControl1Group36
            CaptionOptions.Text = 'cxLabel22'
            CaptionOptions.Visible = False
            Control = cxLabel22
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 57
            ControlOptions.ShowBorder = False
            Index = 3
          end
          object dxLayoutItem11: TdxLayoutItem
            Parent = dxLayoutControl1Group14
            CaptionOptions.AlignVert = tavTop
            CaptionOptions.Text = 'cxButton6'
            CaptionOptions.Visible = False
            CaptionOptions.Layout = clTop
            Control = cxButton6
            ControlOptions.OriginalHeight = 25
            ControlOptions.OriginalWidth = 75
            ControlOptions.ShowBorder = False
            Index = 0
          end
          object dxLayoutItem12: TdxLayoutItem
            Parent = dxLayoutControl1Group11
            CaptionOptions.Text = #3649#3614#3607#3618#3660#3612#3641#3657#3605#3619#3623#3592#3619#3656#3634#3591#3585#3634#3618
            Control = cxDBLookupComboBox5
            ControlOptions.OriginalHeight = 24
            ControlOptions.OriginalWidth = 145
            ControlOptions.ShowBorder = False
            Index = 4
          end
          object dxLayoutItem13: TdxLayoutItem
            Parent = dxLayoutControl1Group21
            CaptionOptions.Text = #3618#3634#3648#3626#3614#3605#3636#3604
            CaptionOptions.Visible = False
            Control = cxLabel23
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 57
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutItem16: TdxLayoutItem
            Parent = dxLayoutControl2Group7
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel24'
            CaptionOptions.Visible = False
            Control = cxLabel24
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 119
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutItem17: TdxLayoutItem
            Parent = dxLayoutControl2Group1
            AlignVert = avClient
            CaptionOptions.Text = 'cxLabel25'
            CaptionOptions.Visible = False
            Control = cxLabel25
            ControlOptions.OriginalHeight = 20
            ControlOptions.OriginalWidth = 28
            ControlOptions.ShowBorder = False
            Index = 1
          end
          object dxLayoutSplitterItem1: TdxLayoutSplitterItem
            Parent = dxLayoutGroup1
            SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
            SizeOptions.SizableHorz = False
            SizeOptions.SizableVert = False
            CaptionOptions.Text = 'Splitter'
            Index = 1
          end
          object dxLayoutSplitterItem2: TdxLayoutSplitterItem
            Parent = dxLayoutControl1Group12
            SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
            SizeOptions.SizableHorz = False
            SizeOptions.SizableVert = False
            CaptionOptions.Text = 'Splitter'
            Index = 1
          end
          object BodyChartGroupBox1: TdxLayoutGroup
            Parent = dxLayoutControl1Group12
            CaptionOptions.Text = #3605#3619#3623#3592#3619#3656#3634#3591#3585#3634#3618
            SizeOptions.Height = 433
            ButtonOptions.Buttons = <>
            ShowBorder = False
            Index = 3
          end
          object BodyChartGroupBox: TdxLayoutItem
            Parent = BodyChartGroupBox1
            AlignHorz = ahClient
            AlignVert = avClient
            CaptionOptions.Text = #3605#3619#3623#3592#3619#3656#3634#3591#3585#3634#3618
            CaptionOptions.Visible = False
            Control = cxPagecontrol
            ControlOptions.AutoColor = True
            ControlOptions.OriginalHeight = 105
            ControlOptions.OriginalWidth = 185
            ControlOptions.ShowBorder = False
            Index = 0
          end
        end
      end
    end
    object cxTabSheet5: TcxTabSheet
      Caption = #3614#3620#3605#3636#3585#3619#3619#3617
      ImageIndex = 1
      object dxLayoutControl2: TdxLayoutControl
        Left = 0
        Top = 0
        Width = 1225
        Height = 707
        Align = alClient
        TabOrder = 0
        LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
        object cxDBCheckBox3: TcxDBCheckBox
          Left = 11
          Top = 37
          Caption = #3629#3629#3585#3585#3635#3621#3633#3591#3585#3634#3618
          DataBinding.DataField = 'ckup_scr_exercise'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 0
          Transparent = True
          OnClick = cxDBCheckBox3Click
          OnKeyPress = cxDBCheckBox1KeyPress
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 113
          Top = 37
          DataBinding.DataField = 'ckup_scr_exercise_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 1
          OnKeyPress = cxDBTextEdit1KeyPress
          Width = 351
        end
        object cxDBTextEdit4: TcxDBTextEdit
          Left = 575
          Top = 37
          DataBinding.DataField = 'ckup_scr_nutrition_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 5
          OnKeyPress = cxDBTextEdit1KeyPress
          Width = 347
        end
        object cxDBCheckBox6: TcxDBCheckBox
          Left = 471
          Top = 37
          Caption = #3585#3636#3609#3629#3634#3627#3634#3619#3648#3626#3619#3636#3617
          DataBinding.DataField = 'ckup_scr_nutrition'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 4
          Transparent = True
          OnClick = cxDBCheckBox6Click
          OnKeyPress = cxDBCheckBox1KeyPress
        end
        object cxDBTextEdit15: TcxDBTextEdit
          Left = 10000
          Top = 10000
          DataBinding.DataField = 'ckup_scr_operate_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 18
          Visible = False
          OnKeyPress = cxDBTextEdit1KeyPress
          Width = 351
        end
        object cxDBCheckBox12: TcxDBCheckBox
          Left = 11
          Top = 476
          Caption = #3611#3633#3592#3592#3640#3610#3633#3609#3652#3617#3656#3617#3637#3611#3619#3632#3592#3635#3648#3604#3639#3629#3609
          DataBinding.DataField = 'ckup_scr_women_no_menses'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 14
          Transparent = True
          OnClick = cxDBCheckBox12Click
        end
        object cxDBCurrencyEdit9: TcxDBCurrencyEdit
          Left = 126
          Top = 445
          DataBinding.DataField = 'ckup_scr_menses_first_age'
          DataBinding.DataSource = ScreenDS
          Properties.DisplayFormat = ',0'
          Style.HotTrack = False
          TabOrder = 12
          Width = 52
        end
        object cxLabel3: TcxLabel
          Left = 185
          Top = 445
          Caption = #3611#3637
          Style.HotTrack = False
          Transparent = True
        end
        object cxDBLookupComboBox3: TcxDBLookupComboBox
          Left = 294
          Top = 476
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
          TabOrder = 15
          Width = 187
        end
        object cxDBCheckBox26: TcxDBCheckBox
          Left = 161
          Top = 507
          Caption = #3651#3594#3657#3630#3629#3619#3660#3650#3617#3609
          DataBinding.DataField = 'ckup_scr_women_hormon'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 16
          Transparent = True
          OnClick = cxDBCheckBox26Click
        end
        object cxDBTextEdit21: TcxDBTextEdit
          Left = 340
          Top = 507
          DataBinding.DataField = 'ckup_scr_women_hormon_text'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 17
          Width = 330
        end
        object cxGrid4: TcxGrid
          Left = 11
          Top = 222
          Width = 541
          Height = 168
          TabOrder = 10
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
              OnGetDisplayText = cxGrid4DBTableView1Column1GetDisplayText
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
        object cxDBCheckBox27: TcxDBCheckBox
          Left = 471
          Top = 68
          Caption = #3594#3629#3610#3607#3634#3609#3629#3634#3627#3634#3619#3607#3629#3604
          DataBinding.DataField = 'ckup_scr_food_fried'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 6
          Transparent = True
          OnClick = cxDBCheckBox27Click
          OnKeyPress = cxDBCheckBox1KeyPress
        end
        object cxDBTextEdit22: TcxDBTextEdit
          Left = 605
          Top = 68
          DataBinding.DataField = 'ckup_scr_food_fried_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 7
          OnKeyPress = cxDBTextEdit1KeyPress
          Width = 347
        end
        object cxDBCheckBox28: TcxDBCheckBox
          Left = 11
          Top = 68
          Caption = #3604#3639#3656#3617#3585#3634#3649#3615
          DataBinding.DataField = 'ckup_scr_coffee'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 2
          Transparent = True
          OnClick = cxDBCheckBox28Click
          OnKeyPress = cxDBCheckBox1KeyPress
        end
        object cxDBTextEdit23: TcxDBTextEdit
          Left = 86
          Top = 68
          DataBinding.DataField = 'ckup_scr_coffee_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 3
          Width = 347
        end
        object cxGrid5: TcxGrid
          Left = 559
          Top = 222
          Width = 393
          Height = 166
          TabOrder = 11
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
        object cxDBTextEdit10: TcxDBTextEdit
          Left = 10000
          Top = 10000
          DataBinding.DataField = 'ckup_scr_admit_note'
          DataBinding.DataSource = ScreenDS
          Style.HotTrack = False
          TabOrder = 19
          Visible = False
          Width = 347
        end
        object cxDBCheckBox8: TcxDBCheckBox
          Left = 11
          Top = 147
          Caption = #3648#3611#3655#3609#3650#3619#3588#3652#3586#3617#3633#3609#3651#3609#3648#3626#3657#3609#3648#3621#3639#3629#3604#3626#3641#3591
          DataBinding.DataField = 'ckup_scr_hyperlipidemia'
          DataBinding.DataSource = ScreenDS
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          Style.HotTrack = False
          TabOrder = 8
          Transparent = True
        end
        object cxDBCheckBox11: TcxDBCheckBox
          Left = 186
          Top = 147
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
        object dxLayoutControl2Group_Root: TdxLayoutGroup
          AlignHorz = ahLeft
          AlignVert = avTop
          ButtonOptions.Buttons = <>
          Hidden = True
          ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Item5: TdxLayoutItem
          Parent = dxLayoutControl2Group3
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
          Control = cxDBTextEdit3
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
          Index = 0
        end
        object dxLayoutControl2Item9: TdxLayoutItem
          Parent = dxLayoutControl2Group22
          Control = cxDBTextEdit4
          ControlOptions.OriginalHeight = 24
          ControlOptions.OriginalWidth = 347
          ControlOptions.ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Item10: TdxLayoutItem
          Parent = dxLayoutControl2Group22
          CaptionOptions.Visible = False
          Control = cxDBCheckBox6
          ControlOptions.OriginalHeight = 20
          ControlOptions.OriginalWidth = 97
          ControlOptions.ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Group13: TdxLayoutGroup
          Parent = dxLayoutControl2Group9
          CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614
          ButtonOptions.Buttons = <>
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Item19: TdxLayoutItem
          Control = cxDBTextEdit15
          ControlOptions.OriginalHeight = 24
          ControlOptions.OriginalWidth = 351
          ControlOptions.ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Group4: TdxLayoutGroup
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Group15: TdxLayoutGroup
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = -1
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
        object dxLayoutControl2Group16: TdxLayoutGroup
          Parent = dxLayoutControl2Group_Root
          CaptionOptions.Text = #3626#3635#3627#3619#3633#3610#3626#3640#3616#3634#3614#3626#3605#3619#3637
          ButtonOptions.Buttons = <>
          Index = 3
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
        object dxLayoutControl2Group18: TdxLayoutGroup
          Parent = dxLayoutControl2Group16
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 1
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
        object dxLayoutControl2Group17: TdxLayoutGroup
          Parent = dxLayoutControl2Group16
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 0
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
        object dxLayoutControl2Group19: TdxLayoutGroup
          Parent = dxLayoutControl2Group18
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          ShowBorder = False
          Index = 1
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
        object dxLayoutControl2Group20: TdxLayoutGroup
          Parent = dxLayoutControl2Group19
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Item27: TdxLayoutItem
          Parent = dxLayoutControl2Group27
          Control = cxGrid4
          ControlOptions.OriginalHeight = 168
          ControlOptions.OriginalWidth = 541
          ControlOptions.ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Group21: TdxLayoutGroup
          Parent = dxLayoutControl2Group13
          CaptionOptions.Text = '`'
          ButtonOptions.Buttons = <>
          Hidden = True
          ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Group22: TdxLayoutGroup
          Parent = dxLayoutControl2Group12
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Group9: TdxLayoutGroup
          Parent = dxLayoutControl2Group_Root
          CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614
          ButtonOptions.Buttons = <>
          Index = 0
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
          Control = cxDBTextEdit22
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
        object dxLayoutControl2Group12: TdxLayoutGroup
          Parent = dxLayoutControl2Group13
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Item30: TdxLayoutItem
          Parent = dxLayoutControl2Group24
          CaptionOptions.Text = 'cxDBCheckBox28'
          CaptionOptions.Visible = False
          Control = cxDBCheckBox28
          ControlOptions.OriginalHeight = 20
          ControlOptions.OriginalWidth = 68
          ControlOptions.ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Item31: TdxLayoutItem
          Parent = dxLayoutControl2Group24
          Control = cxDBTextEdit23
          ControlOptions.OriginalHeight = 24
          ControlOptions.OriginalWidth = 347
          ControlOptions.ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Item32: TdxLayoutItem
          Parent = dxLayoutControl2Group27
          Control = cxGrid5
          ControlOptions.OriginalHeight = 166
          ControlOptions.OriginalWidth = 393
          ControlOptions.ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Group27: TdxLayoutGroup
          Parent = dxLayoutControl2Group_Root
          CaptionOptions.Text = #3614#3620#3605#3636#3585#3619#3619#3617#3626#3640#3586#3616#3634#3614' '#3629#3639#3656#3609#3654
          ButtonOptions.Buttons = <>
          LayoutDirection = ldHorizontal
          Index = 2
        end
        object dxLayoutControl2Item34: TdxLayoutItem
          Parent = dxLayoutControl2Group25
          Control = cxDBTextEdit10
          ControlOptions.OriginalHeight = 24
          ControlOptions.OriginalWidth = 347
          ControlOptions.ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Group2: TdxLayoutGroup
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Group24: TdxLayoutGroup
          Parent = dxLayoutControl2Group21
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = 1
        end
        object dxLayoutControl2Group25: TdxLayoutGroup
          CaptionOptions.Text = 'Hidden Group'
          ButtonOptions.Buttons = <>
          Hidden = True
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Group23: TdxLayoutGroup
          CaptionOptions.Text = 'New Group'
          ButtonOptions.Buttons = <>
          LayoutDirection = ldHorizontal
          ShowBorder = False
          Index = -1
        end
        object dxLayoutControl2Group11: TdxLayoutGroup
          Parent = dxLayoutControl2Group_Root
          CaptionOptions.Text = #3650#3619#3588#3611#3619#3632#3592#3635#3605#3633#3623
          ButtonOptions.Buttons = <>
          LayoutDirection = ldHorizontal
          Index = 1
        end
        object dxLayoutControl2Item12: TdxLayoutItem
          Parent = dxLayoutControl2Group11
          CaptionOptions.Text = 'cxDBCheckBox8'
          CaptionOptions.Visible = False
          Control = cxDBCheckBox8
          ControlOptions.OriginalHeight = 20
          ControlOptions.OriginalWidth = 168
          ControlOptions.ShowBorder = False
          Index = 0
        end
        object dxLayoutControl2Item15: TdxLayoutItem
          Parent = dxLayoutControl2Group11
          CaptionOptions.Text = 'cxDBCheckBox11'
          CaptionOptions.Visible = False
          Control = cxDBCheckBox11
          ControlOptions.OriginalHeight = 20
          ControlOptions.OriginalWidth = 88
          ControlOptions.ShowBorder = False
          Index = 1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #3605#3619#3623#3592' Package'
      ImageIndex = 1
      OnShow = cxTabSheet2Show
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 0
        Align = alTop
        Alignment = alCenterCenter
        TabOrder = 0
        DesignSize = (
          1225
          36)
        Height = 36
        Width = 1225
        object ResultLabXrayButton: TcxButton
          Left = 1073
          Top = 5
          Width = 148
          Height = 25
          Anchors = [akTop, akRight]
          Caption = #3585#3634#3619#3626#3633#3656#3591' Lab/X-ray'
          DropDownMenu = PopupMenu1
          Kind = cxbkDropDownButton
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
          TabOrder = 0
        end
      end
      object PageControlPackage: TcxPageControl
        Left = 0
        Top = 36
        Width = 1225
        Height = 671
        Align = alClient
        TabOrder = 1
        Properties.ActivePage = cxTabSheet7
        Properties.CustomButtons.Buttons = <>
        Properties.Images = cxImageList1
        ClientRectBottom = 671
        ClientRectRight = 1225
        ClientRectTop = 33
        object cxTabSheet7: TcxTabSheet
          Caption = 'Lab'
          ImageIndex = 0
          OnShow = cxTabSheet7Show
          object cxPageControl1: TcxPageControl
            Left = 0
            Top = 0
            Width = 1225
            Height = 638
            Align = alClient
            TabOrder = 0
            Properties.ActivePage = cxTabSheet9
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 638
            ClientRectRight = 1225
            ClientRectTop = 27
            object cxTabSheet9: TcxTabSheet
              Caption = #3626#3619#3640#3611#3612#3621' Lab'
              ImageIndex = 0
              object cxGrid3: TcxGrid
                Left = 0
                Top = 81
                Width = 1225
                Height = 530
                Align = alClient
                TabOrder = 0
                ExplicitLeft = 112
                ExplicitTop = 97
                object cxGridDBTableView2: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = MedProgrameDS
                  DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsCustomize.DataRowSizing = True
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.CellSelect = False
                  OptionsSelection.HideSelection = True
                  OptionsView.GroupByBox = False
                  OnCustomDrawGroupCell = cxGridDBTableView2CustomDrawGroupCell
                  object cxGridDBTableView2Column1: TcxGridDBColumn
                    Tag = 1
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
                    Properties.ReadOnly = True
                    OnGetDataText = cxGridDBTableView2Column1GetDataText
                    GroupSummaryAlignment = taCenter
                    HeaderAlignmentHorz = taCenter
                    Options.Editing = False
                    Width = 108
                  end
                  object cxGridDBTableView2Column2: TcxGridDBColumn
                    Tag = 2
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
                    Properties.ReadOnly = True
                    GroupSummaryAlignment = taCenter
                    HeaderAlignmentHorz = taCenter
                    Options.Editing = False
                    Width = 99
                  end
                  object cxGridDBTableView2Column4: TcxGridDBColumn
                    DataBinding.FieldName = 'nondrug_group_icode'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                    Properties.KeyFieldNames = 'icode'
                    Properties.ListColumns = <
                      item
                        FieldName = 'name'
                      end>
                    Properties.ListSource = BMSCheckupDM.NondrugItemsDS
                    OnGetDisplayText = cxGridDBTableView2Column4GetDisplayText
                    GroupSummaryAlignment = taCenter
                    HeaderAlignmentHorz = taCenter
                    Width = 84
                    IsCaptionAssigned = True
                  end
                  object cxGridDBColumn6: TcxGridDBColumn
                    Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
                    DataBinding.FieldName = 'ckup_med_serv_items_code'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                    Properties.KeyFieldNames = 'items_code'
                    Properties.ListColumns = <
                      item
                        FieldName = 'name'
                      end
                      item
                        FieldName = 'type_id'
                      end>
                    Properties.ListSource = ProgramNonDrugDS
                    HeaderAlignmentHorz = taCenter
                    Options.Editing = False
                    Width = 216
                  end
                  object cxGridDBColumn7: TcxGridDBColumn
                    Caption = #3612#3621
                    DataBinding.FieldName = 'ckup_med_serv_result'
                    HeaderAlignmentHorz = taCenter
                    Width = 183
                  end
                  object cxGridDBTableView2Column3: TcxGridDBColumn
                    Caption = 'Note'
                    DataBinding.FieldName = 'ckup_med_serv_note'
                    PropertiesClassName = 'TcxMemoProperties'
                    HeaderAlignmentHorz = taCenter
                    Width = 179
                  end
                  object cxGridDBColumn8: TcxGridDBColumn
                    Caption = #3627#3609#3656#3623#3618
                    DataBinding.FieldName = 'ckup_med_serv_items_code'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                    Properties.KeyFieldNames = 'lab_items_code'
                    Properties.ListColumns = <
                      item
                        FieldName = 'lab_items_unit'
                      end>
                    Properties.ListSource = BMSCheckupDM.LabItemsDS
                    HeaderAlignmentHorz = taCenter
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 81
                  end
                  object cxGridDBColumn9: TcxGridDBColumn
                    Caption = #3588#3656#3634#3611#3585#3605#3636
                    DataBinding.FieldName = 'ckup_med_serv_items_code'
                    PropertiesClassName = 'TcxLookupComboBoxProperties'
                    Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                    Properties.KeyFieldNames = 'lab_items_code'
                    Properties.ListColumns = <
                      item
                        FieldName = 'lab_items_normal_value'
                      end>
                    Properties.ListSource = BMSCheckupDM.LabItemsDS
                    HeaderAlignmentHorz = taCenter
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 112
                  end
                  object cxGridDBTableView2Column5: TcxGridDBColumn
                    Caption = #3623#3633#3609#3619#3634#3618#3591#3634#3609#3612#3621
                    DataBinding.FieldName = 'ckup_med_serv_result_date'
                    HeaderAlignmentHorz = taCenter
                    Width = 67
                  end
                end
                object cxGridLevel2: TcxGridLevel
                  GridView = cxGridDBTableView2
                end
              end
              object LabGroub: TcxGroupBox
                Left = 0
                Top = 0
                Align = alTop
                Caption = #3626#3619#3640#3611#3612#3621' Lab'
                Style.LookAndFeel.NativeStyle = False
                Style.LookAndFeel.SkinName = 'UserSkin'
                StyleDisabled.LookAndFeel.NativeStyle = False
                StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
                TabOrder = 1
                Height = 81
                Width = 1225
                object cxDBMemo4: TcxDBMemo
                  Left = 249
                  Top = 18
                  Align = alClient
                  DataBinding.DataField = 'ckup_lab_note'
                  DataBinding.DataSource = checkupOVSTDS
                  Properties.ScrollBars = ssVertical
                  TabOrder = 0
                  Height = 54
                  Width = 973
                end
                object Panel3: TPanel
                  Left = 3
                  Top = 18
                  Width = 246
                  Height = 54
                  Align = alLeft
                  TabOrder = 1
                  object cxLabel5: TcxLabel
                    Left = 16
                    Top = 14
                    Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
                    Transparent = True
                  end
                  object labNormalRadio: TcxRadioButton
                    Left = 96
                    Top = 17
                    Width = 73
                    Height = 17
                    Caption = #3611#3585#3605#3636
                    TabOrder = 1
                    GroupIndex = 1
                    Transparent = True
                  end
                  object labAbNormalRadio: TcxRadioButton
                    Left = 175
                    Top = 17
                    Width = 74
                    Height = 17
                    Caption = #3612#3636#3604#3611#3585#3605#3636
                    TabOrder = 2
                    GroupIndex = 1
                    Transparent = True
                  end
                end
              end
            end
            object cxTabSheet10: TcxTabSheet
              Caption = #3626#3619#3640#3611#3612#3621#3648#3614#3636#3656#3617#3648#3605#3636#3617
              ImageIndex = 1
              OnShow = cxTabSheet10Show
            end
          end
        end
        object cxTabSheet8: TcxTabSheet
          Caption = 'X-Ray'
          ImageIndex = 0
          OnShow = cxTabSheet8Show
          object cxGrid6: TcxGrid
            Left = 0
            Top = 65
            Width = 1225
            Height = 573
            Align = alClient
            TabOrder = 0
            object cxGridDBTableView3: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = MedProgrameDS
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <
                item
                  Links = <>
                  SummaryItems = <>
                end>
              OptionsCustomize.DataRowSizing = True
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.GroupByBox = False
              OnCustomDrawGroupCell = cxGridDBTableView2CustomDrawGroupCell
              object cxGridDBColumn5: TcxGridDBColumn
                Tag = 1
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
                Properties.ReadOnly = True
                OnGetDataText = cxGridDBTableView2Column1GetDataText
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 108
              end
              object cxGridDBColumn10: TcxGridDBColumn
                Tag = 2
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
                Properties.ReadOnly = True
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 99
              end
              object cxGridDBColumn12: TcxGridDBColumn
                Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
                DataBinding.FieldName = 'ckup_med_serv_items_code'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'items_code'
                Properties.ListColumns = <
                  item
                    FieldName = 'name'
                  end
                  item
                    FieldName = 'type_id'
                  end>
                Properties.ListSource = ProgramNonDrugDS
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 216
              end
              object cxGridDBColumn13: TcxGridDBColumn
                Caption = #3612#3621
                DataBinding.FieldName = 'ckup_med_serv_result'
                HeaderAlignmentHorz = taCenter
                Width = 183
              end
              object cxGridDBColumn14: TcxGridDBColumn
                Caption = 'Note'
                DataBinding.FieldName = 'ckup_med_serv_note'
                PropertiesClassName = 'TcxMemoProperties'
                HeaderAlignmentHorz = taCenter
                Width = 179
              end
              object cxGridDBColumn15: TcxGridDBColumn
                Caption = #3627#3609#3656#3623#3618
                DataBinding.FieldName = 'nondrug_icode'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'icode'
                Properties.ListColumns = <
                  item
                    FieldName = 'lab_items_normal_unit'
                  end>
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 81
              end
              object cxGridDBColumn16: TcxGridDBColumn
                Caption = #3588#3656#3634#3611#3585#3605#3636
                DataBinding.FieldName = 'nondrug_icode'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'icode'
                Properties.ListColumns = <
                  item
                    FieldName = 'lab_items_normal_value'
                  end>
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 112
              end
              object cxGridDBColumn17: TcxGridDBColumn
                Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
                DataBinding.FieldName = 'ckup_med_serv_result_date'
                HeaderAlignmentHorz = taCenter
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxGridDBTableView3
            end
          end
          object XrayGroup: TcxGroupBox
            Left = 0
            Top = 0
            Align = alTop
            Caption = #3626#3619#3640#3611#3612#3621' X-Ray'
            Style.LookAndFeel.NativeStyle = False
            Style.LookAndFeel.SkinName = 'UserSkin'
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
            TabOrder = 1
            Height = 65
            Width = 1225
            object cxLabel6: TcxLabel
              Left = 16
              Top = 24
              Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
              Transparent = True
            end
            object xrayNornalRadio: TcxRadioButton
              Left = 96
              Top = 27
              Width = 73
              Height = 17
              Caption = #3611#3585#3605#3636
              TabOrder = 1
              GroupIndex = 2
              Transparent = True
            end
            object xrayAbNormalRadio: TcxRadioButton
              Left = 175
              Top = 27
              Width = 74
              Height = 17
              Caption = #3612#3636#3604#3611#3585#3605#3636
              TabOrder = 2
              GroupIndex = 2
              Transparent = True
            end
            object cxDBMemo3: TcxDBMemo
              Left = 255
              Top = 18
              Align = alRight
              Anchors = [akLeft, akTop, akRight, akBottom]
              DataBinding.DataField = 'ckup_xray_note'
              DataBinding.DataSource = checkupOVSTDS
              TabOrder = 3
              Height = 38
              Width = 967
            end
          end
        end
        object OutLabXrayTabSheet: TcxTabSheet
          Caption = #3612#3621' Lab/X-Ray '#3616#3634#3618#3609#3629#3585
          ImageIndex = 0
          object cxGrid7: TcxGrid
            Left = 0
            Top = 0
            Width = 1225
            Height = 638
            Align = alClient
            TabOrder = 0
            OnEnter = cxGrid7Enter
            object cxGrid7DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Visible = True
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = OutLabXrayDS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsData.Appending = True
              OptionsView.GroupByBox = False
              object cxGrid7DBTableView1Column1: TcxGridDBColumn
                Caption = #3621#3635#3604#3633#3610
                OnGetDataText = cxGrid7DBTableView1Column1GetDataText
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 42
              end
              object cxGrid7DBTableView1Column2: TcxGridDBColumn
                Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
                DataBinding.FieldName = 'ckup_out_lab_xray_date'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.View = cavClassic
                HeaderAlignmentHorz = taCenter
                Width = 80
              end
              object cxGrid7DBTableView1Column3: TcxGridDBColumn
                Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
                DataBinding.FieldName = 'ckup_out_lab_xray_name'
                HeaderAlignmentHorz = taCenter
                Width = 182
              end
              object cxGrid7DBTableView1Column4: TcxGridDBColumn
                Caption = #3612#3621#3605#3619#3623#3592
                DataBinding.FieldName = 'ckup_out_lab_xray_result'
                HeaderAlignmentHorz = taCenter
                Width = 269
              end
              object cxGrid7DBTableView1Column5: TcxGridDBColumn
                Caption = #3627#3617#3634#3618#3648#3627#3605#3640
                DataBinding.FieldName = 'ckup_out_lab_xray_note'
                HeaderAlignmentHorz = taCenter
                Width = 232
              end
            end
            object cxGrid7Level1: TcxGridLevel
              GridView = cxGrid7DBTableView1
            end
          end
        end
        object ThootTabSheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3594#3656#3629#3591#3611#3634#3585
          ImageIndex = 0
        end
        object EyeTabSheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3605#3634
          ImageIndex = 0
        end
        object EarTabSheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3585#3634#3619#3652#3604#3657#3618#3636#3609
          ImageIndex = 0
        end
        object LungSheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3588#3623#3634#3617#3592#3640#3611#3629#3604
          ImageIndex = 0
        end
        object LeadSheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3626#3634#3619#3605#3632#3585#3633#3656#3623
          ImageIndex = 0
        end
        object SpecializedTabsheet: TcxTabSheet
          Caption = #3605#3619#3623#3592#3648#3593#3614#3634#3632#3604#3657#3634#3609#3629#3639#3656#3609#3654
          ImageIndex = 9
          OnShow = SpecializedTabsheetShow
        end
        object cxTabSheet6: TcxTabSheet
          Caption = #3619#3634#3618#3585#3634#3619' Package'
          ImageIndex = 8
          object cxGrid10: TcxGrid
            Left = 0
            Top = 0
            Width = 1225
            Height = 638
            Align = alClient
            TabOrder = 0
            object cxGridDBTableView4: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = MedProgrameDS
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.DataRowSizing = True
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.CellAutoHeight = True
              OptionsView.ColumnAutoWidth = True
              OptionsView.GroupByBox = False
              OnCustomDrawGroupCell = cxGridDBTableView2CustomDrawGroupCell
              object cxGridDBColumn11: TcxGridDBColumn
                Tag = 1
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
                Properties.ReadOnly = True
                Visible = False
                OnGetDataText = cxGridDBTableView2Column1GetDataText
                GroupIndex = 0
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 108
              end
              object cxGridDBColumn18: TcxGridDBColumn
                Tag = 2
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
                Properties.ReadOnly = True
                Visible = False
                GroupIndex = 1
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 99
              end
              object cxGridDBColumn19: TcxGridDBColumn
                DataBinding.FieldName = 'nondrug_group_icode'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'icode'
                Properties.ListColumns = <
                  item
                    FieldName = 'name'
                  end>
                Properties.ListSource = BMSCheckupDM.NondrugItemsDS
                Visible = False
                OnGetDisplayText = cxGridDBTableView2Column4GetDisplayText
                GroupIndex = 2
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 84
                IsCaptionAssigned = True
              end
              object cxGridDBColumn20: TcxGridDBColumn
                Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
                DataBinding.FieldName = 'nondrug_icode'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'icode'
                Properties.ListColumns = <
                  item
                    FieldName = 'name'
                  end>
                Properties.ListSource = ProgramNonDrugDS
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 216
              end
              object cxGridDBColumn21: TcxGridDBColumn
                Caption = #3612#3621
                DataBinding.FieldName = 'ckup_med_serv_result'
                HeaderAlignmentHorz = taCenter
                Width = 183
              end
              object cxGridDBColumn22: TcxGridDBColumn
                Caption = 'Note'
                DataBinding.FieldName = 'ckup_med_serv_note'
                PropertiesClassName = 'TcxMemoProperties'
                HeaderAlignmentHorz = taCenter
                Width = 179
              end
              object cxGridDBColumn23: TcxGridDBColumn
                Caption = #3627#3609#3656#3623#3618
                DataBinding.FieldName = 'ckup_med_serv_items_code'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'lab_items_code'
                Properties.ListColumns = <
                  item
                    FieldName = 'lab_items_unit'
                  end>
                Properties.ListSource = BMSCheckupDM.LabItemsDS
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 81
              end
              object cxGridDBColumn24: TcxGridDBColumn
                Caption = #3588#3656#3634#3611#3585#3605#3636
                DataBinding.FieldName = 'ckup_med_serv_items_code'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
                Properties.KeyFieldNames = 'lab_items_code'
                Properties.ListColumns = <
                  item
                    FieldName = 'lab_items_normal_value'
                  end>
                Properties.ListSource = BMSCheckupDM.LabItemsDS
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 112
              end
              object cxGridDBColumn25: TcxGridDBColumn
                Caption = #3623#3633#3609#3619#3634#3618#3591#3634#3609#3612#3621
                DataBinding.FieldName = 'ckup_med_serv_result_date'
                HeaderAlignmentHorz = taCenter
                Width = 67
              end
            end
            object cxGridLevel4: TcxGridLevel
              GridView = cxGridDBTableView4
            end
          end
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #3648#3614#3636#3656#3617#3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
      ImageIndex = 2
      TabVisible = False
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 1225
        Height = 707
        Align = alClient
        TabOrder = 0
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = MedicalDS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.Visible = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsData.Appending = True
          OptionsView.GroupByBox = False
          object cxGridDBColumn1: TcxGridDBColumn
            Caption = #3621#3635#3604#3633#3610
            OnGetDisplayText = cxGridDBColumn1GetDisplayText
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 47
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
            DataBinding.FieldName = 'ckup_medical_icode'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'icode'
            Properties.ListColumns = <
              item
                FieldName = 'name'
              end>
            Properties.ListSource = BMSCheckupDM.NondrugItemsDS
            HeaderAlignmentHorz = taCenter
            Options.Moving = False
            Width = 297
          end
          object cxGridDBColumn3: TcxGridDBColumn
            Caption = #3619#3634#3588#3634
            DataBinding.FieldName = 'ckup_medical_icode'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'icode'
            Properties.ListColumns = <
              item
                FieldName = 'price'
              end>
            Properties.ListSource = BMSCheckupDM.NondrugItemsDS
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Options.Focusing = False
            Width = 107
          end
          object cxGridDBColumn4: TcxGridDBColumn
            Caption = #3627#3609#3656#3623#3618
            DataBinding.FieldName = 'ckup_medical_icode'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'icode'
            Properties.ListColumns = <
              item
                FieldName = 'unit'
              end>
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Options.Focusing = False
            Width = 96
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
    object cxTabSheet1: TcxTabSheet
      Caption = #3588#3656#3634#3651#3594#3657#3592#3656#3634#3618
      ImageIndex = 0
      TabVisible = False
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 1225
        Height = 707
        Align = alClient
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = MedicalDS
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
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = #3621#3635#3604#3633#3610
            OnGetDisplayText = cxGrid1DBTableView1Column1GetDisplayText
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 39
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3619#3634#3618#3585#3634#3619
            DataBinding.FieldName = 'ckup_medical_icode'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'icode'
            Properties.ListColumns = <
              item
                FieldName = 'name'
              end>
            Properties.ListSource = BMSCheckupDM.NondrugItemsDS
            HeaderAlignmentHorz = taCenter
            Width = 315
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3619#3634#3588#3634
            DataBinding.FieldName = 'ckup_medical_visit_price'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object TabSheetDiag: TcxTabSheet
      Caption = #3585#3634#3619#3623#3636#3609#3636#3592#3593#3633#3618
      ImageIndex = 3
      OnShow = TabSheetDiagShow
    end
    object TabMedicationOrder: TcxTabSheet
      Caption = #3618#3634'/'#3588#3656#3634#3610#3619#3636#3585#3634#3619
      ImageIndex = 4
      OnShow = TabMedicationOrderShow
    end
    object TabDigitalCert: TcxTabSheet
      Caption = #3629#3629#3585#3651#3610#3619#3633#3610#3619#3629#3591' Digital'
      ImageIndex = 5
      OnShow = TabDigitalCertShow
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 175
    Width = 1225
    Height = 41
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 5
    object cxButton1: TcxButton
      Left = 9
      Top = 8
      Width = 120
      Height = 25
      Caption = #3611#3619#3632#3623#3633#3605#3636' Checkup'
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton3: TcxButton
      Left = 135
      Top = 8
      Width = 75
      Height = 25
      Caption = 'EMR'
      OptionsImage.ImageIndex = 12
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton3Click
    end
  end
  object MedProgramCDs: TClientDataSet
    Active = True
    Aggregates = <>
    CommandText = 'select * from ckup_medical_service limit 10'#13#10
    Params = <>
    BeforePost = MedProgramCDsBeforePost
    Left = 40
    Top = 128
    Data = {
      E00500009619E0BD01000000180000000C000A000000030000003C0417636B75
      705F6D65646963616C5F736572766963655F696404000100000002000950524F
      56464C4147530400018007000000064F524947494E020049802D00636B75705F
      6D65646963616C5F736572766963652E636B75705F6D65646963616C5F736572
      766963655F6964000D6E6F6E647275675F69636F646501004900000002000557
      49445448020002000A00064F524947494E020049802300636B75705F6D656469
      63616C5F736572766963652E6E6F6E647275675F69636F64650014636B75705F
      6D65645F736572765F726573756C740100490000000200055749445448020002
      00C800064F524947494E020049802A00636B75705F6D65646963616C5F736572
      766963652E636B75705F6D65645F736572765F726573756C740012636B75705F
      6D65645F736572765F6E6F7465010049000000020005574944544802000200C8
      00064F524947494E020049802800636B75705F6D65646963616C5F7365727669
      63652E636B75705F6D65645F736572765F6E6F7465000C636B75705F70726F67
      5F69640400010000000100064F524947494E020049802200636B75705F6D6564
      6963616C5F736572766963652E636B75705F70726F675F69640018636B75705F
      70726F675F64657461696C5F747970655F69640400010000000100064F524947
      494E020049802E00636B75705F6D65646963616C5F736572766963652E636B75
      705F70726F675F64657461696C5F747970655F69640015636B75705F6D656469
      63616C5F76697369745F69640400010000000100064F524947494E020049802B
      00636B75705F6D65646963616C5F736572766963652E636B75705F6D65646963
      616C5F76697369745F6964000B6C6173745F7570646174650800080000000100
      064F524947494E020049802100636B75705F6D65646963616C5F736572766963
      652E6C6173745F75706461746500057374616666010049000000020005574944
      544802000200C800064F524947494E020049801B00636B75705F6D6564696361
      6C5F736572766963652E737461666600136E6F6E647275675F67726F75705F69
      636F64650100490000000200055749445448020002000A00064F524947494E02
      0049802900636B75705F6D65646963616C5F736572766963652E6E6F6E647275
      675F67726F75705F69636F64650019636B75705F6D65645F736572765F726573
      756C745F646174650400060000000100064F524947494E020049802F00636B75
      705F6D65646963616C5F736572766963652E636B75705F6D65645F736572765F
      726573756C745F646174650018636B75705F6D65645F736572765F6974656D73
      5F636F64650400010000000100064F524947494E020049802E00636B75705F6D
      65646963616C5F736572766963652E636B75705F6D65645F736572765F697465
      6D735F636F64650001000B5052494D4152595F4B455902008200010000000100
      00500014D507000007333030313134371400000002000000450100000060F32E
      C3E3CC420161A800000000500014D60700000733303031303130140000000200
      0000450100000060F32EC3E3CC4201610500000000500014D707000007333030
      313035321400000002000000450100000060F32EC3E3CC420161430000000050
      0014D807000007333030313131331400000002000000450100000060F32EC3E3
      CC4201618300000000500014D907000007333030313030361400000002000000
      450100000060F32EC3E3CC4201610100000000500014DA070000073330303130
      30360F000000020000004601000000C8352FC3E3CC4201610100000000500014
      DB07000007333030313032360F000000020000004601000000C8352FC3E3CC42
      01611500000000500014DC07000007333030313036310F000000020000004601
      000000C8352FC3E3CC4201614D00000000500014DD0700000733303031303238
      0F000000020000004601000000C8352FC3E3CC4201611700000000500014DE07
      000007333030313032380F000000020000004601000000C8352FC3E3CC420161
      16010000}
  end
  object MedProgrameDS: TDataSource
    DataSet = MedProgramCDs
    Left = 96
    Top = 104
  end
  object MedicalCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = MedicalCDSBeforePost
    Left = 160
    Top = 248
  end
  object MedicalDS: TDataSource
    DataSet = MedicalCDS
    Left = 208
    Top = 248
  end
  object ProgramNonDrugCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 536
    Top = 344
  end
  object ProgramNonDrugDS: TDataSource
    DataSet = ProgramNonDrugCDS
    Left = 584
    Top = 344
  end
  object ScreenCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenCDSBeforePost
    Left = 440
    Top = 176
  end
  object ScreenDS: TDataSource
    DataSet = ScreenCDS
    Left = 496
    Top = 176
  end
  object ProgDetailTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 408
    Top = 344
  end
  object ProgDetailTypeDS: TDataSource
    DataSet = ProgDetailTypeCDS
    Left = 368
    Top = 344
  end
  object checkupOVSTCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = checkupOVSTCDSBeforePost
    Left = 216
    Top = 72
  end
  object checkupOVSTDS: TDataSource
    DataSet = checkupOVSTCDS
    Left = 272
    Top = 72
  end
  object visitStatusCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 592
    Top = 192
  end
  object visitStatusDS: TDataSource
    DataSet = visitStatusCDS
    Left = 640
    Top = 192
  end
  object RPatientCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 864
    Top = 328
  end
  object RPatientDS: TDataSource
    DataSet = RPatientCDS
    Left = 936
    Top = 328
  end
  object PopupMenu1: TPopupMenu
    AutoHotkeys = maManual
    Left = 824
    Top = 224
    object Visit2: TMenuItem
      Caption = #3604#3638#3591#3612#3621' Visit '#3611#3633#3592#3592#3640#3610#3633#3609
      Visible = False
      OnClick = Visit2Click
    end
    object visit1: TMenuItem
      Caption = #3604#3638#3591#3612#3621' visit '#3629#3639#3656#3609
      Visible = False
      OnClick = visit1Click
    end
    object visit3: TMenuItem
      Caption = #3651#3594#3657#3585#3634#3619#3626#3633#3656#3591' visit '#3629#3639#3656#3609
      OnClick = visit3Click
    end
  end
  object ScreenOtherListCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 376
    Top = 72
  end
  object ScreenOtherListDS: TDataSource
    DataSet = ScreenOtherListCDS
    Left = 448
    Top = 72
  end
  object ScreenOtherCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenOtherCDSBeforePost
    Left = 392
    Top = 232
  end
  object ScreenOtherDS: TDataSource
    DataSet = ScreenOtherCDS
    Left = 360
    Top = 216
  end
  object ScreenCheckCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = ScreenCheckCDSBeforePost
    Left = 480
    Top = 224
  end
  object ScreenCheckDS: TDataSource
    DataSet = ScreenCheckCDS
    Left = 552
    Top = 232
  end
  object ScreenCheckTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 656
    Top = 80
  end
  object ScreenCheckTypeDS: TDataSource
    DataSet = ScreenCheckTypeCDS
    Left = 696
    Top = 80
  end
  object OutLabXrayCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = OutLabXrayCDSBeforePost
    Left = 256
    Top = 160
  end
  object OutLabXrayDS: TDataSource
    DataSet = OutLabXrayCDS
    Left = 88
    Top = 400
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    Height = 24
    Width = 24
    FormatVersion = 1
    DesignInfo = 22020816
    ImageInfo = <
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          0000000000010000000400000004000000040000000400000004000000040000
          0004000000040000000400000004000000040000000300000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000027545454AB545454AB545454AB555555AB555555AB555555AB5555
          55AB555555AB555555AB545454AB525250AB3E3D3A9C0202021F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000002FF9F9F8FEF7F7F7FEF8F8F8FEF9F9F9FEFAFAFAFEFBFBFBFEFBFB
          FBFEFCFCFCFEFDFDFDFEFBFBFBFEEFEFEFFED1D0CEFE777775CE030303250000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000002FFAFAF9FFF8F8F8FFF8F8F8FEFBFBFBFFFBFBFBFFFBFBFBFEFDFD
          FDFFFDFDFDFFFEFEFEFFFBFBFBFEF0F0F0FFCDCCCCFEB8B7B6FF959696DC0606
          062D000000000000000000000000000000000000000000000000000000000000
          00000000002FF9F9F9FFF8F8F8FFF8F8F8FEFAFAFAFFFBFBFBFFFBFBFBFEFDFD
          FDFFFDFDFDFFFEFEFEFFFCFCFCFEF3F3F3FFD5D5D4FEAEADACFFE2E2E2FFA1A2
          A2E40707072F0000000000000000000000000000000000000000000000000000
          00000000002FF8F8F8FEF7F7F6FEF8F8F8FEF9F9F9FEFAFAFAFEFBFBFBFEFBFB
          FBFEFCFCFCFEFDFDFDFEFDFDFDFEF6F6F6FEE4E3E3FEC0BFBFFED3D3D2FEF6F6
          F6FE9C9D9DE10405042A00000000000000000000000000000000000000000000
          00000000002FF9F9F9FFF7F7F7FFF8F8F8FEFAFAFAFFFBFBFBFFFAFAFAFEFCFC
          FCFFFDFDFDFFFEFEFEFFFDFDFDFEFBFBFBFFF1F1F1FEDDDCDCFFBBBABAFFB7B6
          B6FECDCDCDFF888988D702020224000000000000000000000000000000000000
          00000000002FF9F9F9FFF7F7F7FFF7F7F7FEFAFAFAFFFBFBFBFFFAFAFAFEFCFC
          FCFFFDFDFDFFFDFDFDFFFDFDFDFEFEFEFEFFF9F9F9FEF2F2F2FFE3E3E3FFD2D2
          D2FECACAC9FFCECECDFF747371C7000000180000000000000000000000000000
          00000000002FF8F8F7FEF5F5F5FEF7F7F7FEF8F8F8FEF9F9F9FEFAFAFAFEFAFA
          FAFEFBFBFBFEFCFCFCFEFCFCFCFEFDFDFDFEFDFDFDFEFAFAFAFEF6F6F6FEF0F0
          F0FEEDEDEDFEEDEDEDFEF2F1F0FE000000300000000000000000000000000000
          00000000002FF8F8F8FFF6F6F5FFF6F6F6FEF9F9F9FFFAFAFAFFF9F9F9FEFBFB
          FBFFFCFCFCFFFCFCFCFFFCFCFCFEFDFDFDFFFDFDFDFEFEFEFEFFFDFDFDFFFBFB
          FBFEFBFBFBFFFBFBFBFFFCFBFBFE000000300000000000000000000000000000
          00000000002FF8F8F7FFF5F5F5FFF5F5F5FEF8F8F8FFF9F9F9FFF9F9F9FEFBFB
          FBFFFBFBFBFFFCFCFCFFFBFBFBFEFDFDFDFFFCFCFCFEFDFDFDFFFBFBFBFFF8F8
          F8FEF9F9F9FFFCFCFCFFFDFDFDFE000000300000000000000000000000000000
          00000000002FF7F7F7FFF4F4F4FFF5F5F4FEF7F7F7FFF8F8F8FFF9F9F9FEFAFA
          FAFFFBFBFBFFFBFBFBFFFBFBFBFEFCFCFCFFF5F5F5FEDBDBDBFFB9B9B9FFA6A6
          A6FEA7A7A7FFB9B9B9FFDBDBDBFE000000340000000000000000000000000000
          00000000002FF6F6F5FEF2F2F2FEF4F4F3FEF5F5F5FEF6F6F6FEF8F8F8FEF9F9
          F9FEF9F9F9FEFAFAFAFEFAFAFAFEECECECFEADADB6FE4E4EABFE1717B3FE0202
          B3FE0202B3FE1818B3FE4E4EABFE0000036A0000000E00000000000000000000
          00000000002FF6F6F6FFF2F2F2FFF3F3F2FEF5F5F5FFF6F6F6FFF7F7F6FEF9F9
          F9FFFAFAFAFFFAFAFAFFF1F1F1FE9D9DB7FF1616B8FE0000B1FF0008A6FF0015
          A7FE001BAAFF000FAAFF0000B0FE000095E80000095D00000009000000000000
          00000000002FF4F4F4FEF0F0F0FEF1F1F1FEF3F3F2FEF4F4F4FEF5F5F5FEF6F6
          F6FEF7F7F7FEF7F7F7FEC6C6CDFE1818B3FE0002ADFE0820ADFE0037B7FE004D
          C3FE0059C9FE0058C6FE083EBAFE0005AEFE00008CE500000133000000000000
          00000000002FF5F5F4FFF0F0EFFFF0F0F0FEF3F3F2FFF4F4F3FFF4F4F4FEF6F6
          F6FFF7F7F7FFF2F2F2FF6464B5FE0000B1FF081FADFEC4CDEAFF8EAFDEFF006C
          CEFE0176D4FF91BAE3FFC1D3ECFE0735B8FF0000B1FF00003095000000000000
          00000000002FF4F4F4FFEFEFEEFFEFEFEFFEF1F1F1FFF3F3F2FFF3F3F2FEF5F5
          F4FFF6F6F5FFE9E9E8FF2121ABFE000AB8FF0037BDFE8EA4D1FFFEFEFEFF8DB3
          D7FE91B8DAFFFEFEFEFF8AA5D1FE0046C5FF000CB9FF000078DA000000000000
          00000000002FF2F2F2FEEDEDECFEEEEEEDFEEFEFEEFEF0F0F0FEF1F1F1FEF2F2
          F2FEF3F3F3FEE3E3E4FE0303A7FE0018C1FE004DD4FE005CC6FE8D9FC4FEFDFD
          FDFEFDFDFDFE8A9BC3FE0053C4FE0042D0FE0012BFFE0000A2FA000000000000
          000000000030F3F3F2FFECECECFFEDEDECFEEFEFEEFFF0F0EFFFF0F0EFFEF2F2
          F1FFF3F3F2FFE9E9E9FF0303A0FE0019C1FF004FD5FE045CC7FF91A3C7FFFDFD
          FDFEFFFFFFFF8E9CC4FF0341BDFE0029CAFF0007BCFF00009BF9000000000000
          000000000030F2F1F1FFEBEBEAFFEBEBEAFEEDEDEDFFEEEEEEFFEEEEEEFEF0F0
          F0FFF1F1F1FFEFEFEEFF2929A4FE0713BBFF2457CAFE9AACD5FFFEFEFEFF99AB
          D4FE9CACD5FFFEFEFEFF969ECFFE242DBEFF0707B7FF000066D0000000000000
          000000000030F0EFEFFEE8E8E7FEEAEAE9FEEBEBEAFEECECEBFEEDEDECFEEEEE
          EDFEEFEFEEFEEFEFEEFE7E7EBEFE0708A8FE5365CCFED4D9F0FEAEBAE3FE5275
          D3FE526DD0FEAFB4E1FED2D2EDFE5252C6FE0707A7FE00002F76000000000000
          000000000030F0EFEFFFE8E7E6FFE8E8E7FEEAEAE9FFEBEBEAFFEBEBEAFEEDED
          ECFFEEEEEDFFEFEFEEFFE4E4E8FE2626A0FF3B3CBFFE838BDEFF808ADFFF8189
          E1FE8285E0FF7F80DCFF8181DAFE3A3ABFFF000076D40000040A000000000000
          000000000028545454AB535353AB535353AB535353AB535353AB545453AB5454
          54AB545454AB545454AB545454AB3F3F4AAB00006DE14545BBFF9C9CE2FFABAB
          E8FEACACE9FF9C9CE2FF4343BAFE000075D40000101F00000000000000000000
          0000000000010000000400000004000000040000000400000004000000040000
          0004000000040000000400000004000000040000030C00003E7303037ACD2121
          A5F82020A5F802027ACD00003F72000004090000000000000000}
      end
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000E0E0D121514141A14141319131312181313121813131218131312181313
          1218121211170F0E0E122E2E2E346E75727E97B4A6C79DD3BBEF9EDAC1F79CCB
          B6E495A59CB25558565D11121113000000000000000000000000000000000000
          00005F5C5975827F7A9F83807CA0807D789B807D799C807D799C807D799C807D
          779C7F7A759C887F7F979DABA0BF83CAA9EA4AC691FA25C081FF28C283FF3DC7
          90FF61C99CF598C8B0E0747A7683111211130000000000000000000000000000
          00009E9A95BECEC9C3F2D2CDC8F6D2CDC6F4D2CDC6F4D2CDC6F4D1CEC6F4D1CC
          C3F4DFD2D0F4C4D5C5F375D2A5FF1DC07DFF11BC78FF3BC486FF2FBE77FF12BB
          77FF12BD7AFF41C88FFF8AC6A7E5686F6A780B0C0B0D00000000000000000000
          0000A9A6A1C7E0DCD5FFE1DDD7FFE2DED8FFE2DED8FFE1DED7FFE1DED7FFE8DE
          DBFFE8E5DFFF85D4A9FF16BB74FF00B870FF58D0A0FFC2EAD4FF93D4A1FF27BC
          77FF06BA75FF0BBA76FF46C68CFF91B9A1D44045414B00000000000000000000
          0000A29F9BBCDDDAD5F9E4E0DBFFE4E1DCFFE4E1DCFFE3E1DBFFE5E0DCFFF0E2
          E3FFC3DFC8FF44C587FF0DBA73FF59D0A2FFD1F3E5FFFFFFFFFFE7F1DCFF5EC5
          87FF1EBC78FF0CBC7BFF20BE7CFF6EC598F379847B9200000000000000000000
          0000A5A29EBDE0DDD9F9E7E3DFFFE7E4E0FFE7E4E0FFE7E4E1FFEBE4E3FFEEE3
          E1FF9AD4ACFF37C485FF54D0A0FFCCF0E2FFFFFEFDFFE9F7EEFFFFFFFFFFB0DC
          B1FF49BF7BFF1BBC79FF27C385FF5CC692F6839D8AB400000000000000000000
          0000A7A4A0BDE4E1DDF9EAE7E4FFE9E8E5FFEAE8E5FFEBE8E6FFEFEAE8FFEDE5
          E0FF8BCF9DFF40C686FF91E0BDFFE7F3E8FFB7E2C5FF7FD09FFFDAF4E8FFF7F7
          EAFF95CE94FF45BB72FF3BC588FF5EC894F77DA085BA00000000000000000000
          0000A9A8A4BDE7E5E2F9EEECE8FFEFEDE9FFEFEDE9FFF0EDEAFFF3EEECFFF1E8
          E8FF97CFA0FF4DBE71FF62C680FF88D099FF6BC687FF4FBB73FFA0DBB4FFFBFE
          FEFFD9E9CCFF79C47AFF41B861FF60C081F67F9B83B400000000000000000000
          0000AAA9A6BDEAE8E5F9F1F0EDFFF1EFEEFFF3F0EEFFF3F0EFFFF4F1F1FFFBF2
          FAFFBAD6B4FF5BAE48FF47AC3EFF5CBC68FF5ABE71FF57BE72FF63C37CFFC9EC
          D6FFFFFFFFFFBCDEB2FF57B046FF68B15DF27482749500000000000000000000
          0000ADABA8BDEDEBEAF9F4F4F3FFF5F4F4FFF6F5F4FFF6F5F3FFF6F4F4FFFCF6
          FCFFE8E9E4FF82B761FF449D19FF4CA933FF60B758FF5EB85DFF50B452FF80C8
          7FFFD6ECCFFFAAD18FFF66AD3EFF84A871D73D423D4B00000000000000000000
          0000AFADACBDF0F0EFF9F9F9F8FFFAFAF9FFFAFAF9FFFAFAF8FFFAF9F9FFF9F8
          F8FFFFF8FFFFCBDABEFF77AF53FF499A19FF4EA023FF55A630FF4FA42CFF50A5
          2BFF6CB148FF79B453FF8BB272EB60665B770B0B0B0D00000000000000000000
          0000B1B0AEBDF3F3F3F9FDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFBFB
          FAFFFEFBFEFFFEF7FFFFCBD9C3FF86B568FF62A336FF5B9F2BFF599D28FF5C9F
          2DFF63A43AFE7FA46ADE666C6280131313160000000000000000000000000000
          0000B3B1B0BDF5F6F6F9FEFEFEFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFD
          FDFFFBFBFBFFFFFCFFFFFFFAFFFFE9EAE8FFBCD1B0FF9ABE84FF96BC7DFFA7C3
          91FFAEBBA5E35C5F5B6F07070708000000000000000000000000000000000000
          0000B3B3B2BDF6F7F7F9FEFEFEFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFD
          FDFFFDFDFDFFFCFCFCFFFAFAF9FFF9F6F9FFFAF3FCFFFEF5FFFFFEF5FFFFFAEF
          F9FF969390AE2222202A00000000000000000000000000000000000000000000
          0000B3B4B2BDF6F8F7F9FEFEFEFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFD
          FDFFFDFDFDFFFDFDFDFFFCFCFCFFF9F8F8FFF5F4F3FFF2EFEEFFEEEDEBFFECE8
          E3FF9C9994B62929273200000000000000000000000000000000000000000000
          0000B3B4B2BDF6F7F7F9FFFFFFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFDFD
          FDFFFDFDFDFFFDFDFDFFFDFDFDFFFAFAF9FFF6F5F2FFF1F1EEFFEEEDEBFFEBE9
          E5FF9E9A97B72A29283300000000000000000000000000000000000000000000
          0000B3B4B2BDF6F7F7F9FFFFFFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFDFD
          FDFFFDFDFDFFFDFDFDFFFDFDFCFFFBFAF9FFF7F6F5FFF4F4F1FFF0EFEDFFEDEA
          E8FFA3A09CBD2E2D2B3700000000000000000000000000000000000000000000
          0000B3B4B2BDF6F7F7F9FFFFFFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFDFD
          FDFFFDFDFDFFFDFDFDFFFDFDFCFFFBFAFAFFF7F5F4FFF0EFEDFFEDECE9FFEAE8
          E4FF9A9894B42423222B00000000000000000000000000000000000000000000
          0000B3B4B2BDF6F7F7F9FFFFFFFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFDFD
          FDFFFDFDFDFFFDFDFDFFFDFDFDFFFAF9F9FFF3F1EEFFEDEBE9FFEDECE9FFCFCE
          CAE65D5B596E0C0C0C0F00000000000000000000000000000000000000000000
          0000B3B4B2BDF6F8F7F9FEFEFEFFFDFDFDFFFEFEFEFFFEFEFEFFFEFEFEFFFDFD
          FDFFFDFDFDFFFDFDFDFFFDFDFCFFF6F5F5FFF0EEEBFFF2F2F0FFE8E7E6F0706F
          6E7C0E0E0E110000000000000000000000000000000000000000000000000000
          0000B3B4B2BDF6F8F7F9FEFEFEFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFD
          FDFFFDFDFDFFFDFDFDFFFBFBFAFFF5F4F2FFF1F0EEFFEDEDECF28C8C8B8E1414
          1416000000000000000000000000000000000000000000000000000000000000
          0000B6B7B6BFF8F8F8F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFDFDFDFFF5F3F2FFE5E3E1F7989795A21919191B0101
          0101000000000000000000000000000000000000000000000000000000000000
          0000BEBCBBCEF2F1EFFFF4F3F1FFF5F3F1FFF5F3F1FFF5F3F1FFF5F3F1FFF4F3
          F1FFF3F2F0FFF1F0EFFFEFEEEDFFE7E5E2FF969491AA1F1F1E22010101010000
          0000000000000000000000000000000000000000000000000000}
      end>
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
    Left = 736
    Top = 152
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
  object AdmitDS: TDataSource
    DataSet = AdmitCDS
    Left = 320
    Top = 280
  end
  object AdmitCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = AdmitCDSBeforePost
    Left = 264
    Top = 296
  end
  object OperatorDS: TDataSource
    DataSet = OperatorCDS
    Left = 208
    Top = 296
  end
  object OperatorCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = OperatorCDSBeforePost
    Left = 152
    Top = 296
  end
  object otherVisitLabXrayCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 744
    Top = 32
  end
  object otherVisitLabXrayDS: TDataSource
    DataSet = otherVisitLabXrayCDS
    Left = 840
    Top = 48
  end
  object DoctorCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 504
    Top = 16
  end
  object DoctorDS: TDataSource
    DataSet = DoctorCDS
    Left = 576
    Top = 16
  end
  object JvFormStorage1: TJvFormStorage
    AppStoragePath = '%FORM_NAME%\'
    StoredValues = <>
    Left = 936
    Top = 120
  end
end
