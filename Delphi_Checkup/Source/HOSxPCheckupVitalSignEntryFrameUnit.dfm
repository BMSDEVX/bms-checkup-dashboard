object HOSxPCheckupVitalSignEntryFrame: THOSxPCheckupVitalSignEntryFrame
  Left = 0
  Top = 0
  Width = 913
  Height = 223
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
    Width = 913
    Height = 223
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 88
      Top = 26
      DataBinding.DataField = 'ckup_scr_weight'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 0
      OnKeyPress = cxDBCurrencyEdit1KeyPress
      Width = 70
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 353
      Top = 57
      DataBinding.DataField = 'ckup_scr_pulse'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 9
      OnKeyPress = cxDBCurrencyEdit2KeyPress
      Width = 70
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 396
      Top = 26
      DataBinding.DataField = 'ckup_scr_temperature'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 3
      OnKeyPress = cxDBCurrencyEdit3KeyPress
      Width = 69
    end
    object cxDBCurrencyEdit4: TcxDBCurrencyEdit
      Left = 542
      Top = 26
      DataBinding.DataField = 'ckup_scr_waist'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 4
      OnKeyPress = cxDBCurrencyEdit4KeyPress
      Width = 63
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 88
      Top = 57
      DataBinding.DataField = 'ckup_scr_bps'
      DataBinding.DataSource = ScreenDS
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      Style.HotTrack = False
      TabOrder = 6
      OnKeyPress = cxDBCurrencyEdit5KeyPress
      Width = 54
    end
    object cxDBCurrencyEdit6: TcxDBCurrencyEdit
      Left = 160
      Top = 57
      DataBinding.DataField = 'ckup_scr_bpd'
      DataBinding.DataSource = ScreenDS
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ' ,0;- ,0'
      Style.HotTrack = False
      TabOrder = 7
      OnKeyPress = cxDBCurrencyEdit6KeyPress
      Width = 53
    end
    object cxDBCurrencyEdit7: TcxDBCurrencyEdit
      Left = 237
      Top = 26
      DataBinding.DataField = 'ckup_scr_height'
      DataBinding.DataSource = ScreenDS
      Properties.OnChange = cxDBCurrencyEdit7PropertiesChange
      Style.HotTrack = False
      TabOrder = 1
      OnKeyPress = cxDBCurrencyEdit7KeyPress
      Width = 69
    end
    object cxDBCurrencyEdit8: TcxDBCurrencyEdit
      Left = 457
      Top = 57
      DataBinding.DataField = 'ckup_scr_bmi'
      DataBinding.DataSource = ScreenDS
      Properties.DecimalPlaces = 3
      Properties.DisplayFormat = ' ,0.000;- ,0.000'
      Properties.ReadOnly = True
      Style.HotTrack = False
      TabOrder = 10
      Width = 58
    end
    object cxLabel1: TcxLabel
      Left = 313
      Top = 26
      Caption = 'Cm.'
      Style.HotTrack = False
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 612
      Top = 26
      Caption = 'Cm.'
      Style.HotTrack = False
      Transparent = True
    end
    object cxDBMemo1: TcxDBMemo
      Left = 88
      Top = 89
      DataBinding.DataField = 'ckup_scr_physical_exam'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 13
      OnKeyPress = cxDBMemo1KeyPress
      Height = 56
      Width = 823
    end
    object cxDBTextEdit24: TcxDBTextEdit
      Left = 88
      Top = 152
      DataBinding.DataField = 'ckup_scr_drug_use'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 14
      OnKeyPress = cxDBTextEdit24KeyPress
      Width = 823
    end
    object cxDBCurrencyEdit10: TcxDBCurrencyEdit
      Left = 10000
      Top = 10000
      Style.HotTrack = False
      TabOrder = 18
      Visible = False
      Width = 63
    end
    object cxLabel4: TcxLabel
      Left = 522
      Top = 57
      Caption = 'Ml.'
      Style.HotTrack = False
    end
    object cxButton2: TcxButton
      Left = 220
      Top = 57
      Width = 42
      Height = 25
      Caption = #3585#3634#3619#3623#3633#3604
      TabOrder = 8
      OnClick = cxButton2Click
    end
    object cxDBCheckBox17: TcxDBCheckBox
      Left = 550
      Top = 57
      Caption = #3617#3637#3619#3634#3618#3585#3634#3619#3605#3619#3623#3592' X-Ray'
      DataBinding.DataField = 'ckup_scr_xray_check'
      DataBinding.DataSource = ScreenDS
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.HotTrack = False
      TabOrder = 12
      Transparent = True
    end
    object dxLayoutGroup1: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      ButtonOptions.Buttons = <>
      Hidden = True
      Padding.AssignedValues = [lpavTop]
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl1Item2: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      AlignHorz = ahLeft
      AlignVert = avTop
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3609#3657#3635#3627#3609#3633#3585
      Control = cxDBCurrencyEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 70
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = dxLayoutGroup2
      CaptionOptions.Text = #3629#3633#3605#3619#3634#3648#3605#3657#3609#3594#3637#3614#3592#3619
      Control = cxDBCurrencyEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 70
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl1Item3: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = #3629#3640#3603#3627#3616#3641#3617#3636
      Control = cxDBCurrencyEdit3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 69
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl1Item4: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = 'C    '#3619#3629#3610#3648#3629#3623
      Control = cxDBCurrencyEdit4
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 63
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object dxLayoutControl1Item5: TdxLayoutItem
      Parent = dxLayoutGroup2
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3588#3623#3634#3617#3604#3633#3609#3650#3621#3627#3636#3605
      Control = cxDBCurrencyEdit5
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 54
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item6: TdxLayoutItem
      Parent = dxLayoutGroup2
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = '/'
      Control = cxDBCurrencyEdit6
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 53
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutGroup2: TdxLayoutGroup
      Parent = dxLayoutGroup3
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Group2: TdxLayoutGroup
      Parent = dxLayoutGroup1
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item7: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = 'Kg.   '#3626#3656#3623#3609#3626#3641#3591
      Control = cxDBCurrencyEdit7
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 69
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item8: TdxLayoutItem
      Parent = dxLayoutGroup2
      CaptionOptions.Text = 'BMI'
      Control = cxDBCurrencyEdit8
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 58
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object dxLayoutControl1Item9: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Control = cxLabel1
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 27
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item10: TdxLayoutItem
      Parent = dxLayoutControl1Group2
      CaptionOptions.Visible = False
      Control = cxLabel2
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 27
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object dxLayoutControl1Item11: TdxLayoutItem
      Parent = dxLayoutGroup1
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = 'Physical Exam'
      Control = cxDBMemo1
      ControlOptions.OriginalHeight = 56
      ControlOptions.OriginalWidth = 784
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutGroup3: TdxLayoutGroup
      Parent = dxLayoutGroup1
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item22: TdxLayoutItem
      Parent = dxLayoutGroup1
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.Text = #3618#3634#3607#3637#3656#3651#3594#3657#3611#3619#3632#3592#3635
      Control = cxDBTextEdit24
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 784
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object dxLayoutControl1Item20: TdxLayoutItem
      CaptionOptions.Text = #3588#3623#3634#3617#3592#3640#3611#3629#3604
      Control = cxDBCurrencyEdit10
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 63
      ControlOptions.ShowBorder = False
      Index = -1
    end
    object dxLayoutControl1Item23: TdxLayoutItem
      Parent = dxLayoutGroup3
      Visible = False
      CaptionOptions.Text = 'cxLabel4'
      CaptionOptions.Visible = False
      Control = cxLabel4
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 21
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Item25: TdxLayoutItem
      Parent = dxLayoutGroup2
      CaptionOptions.Text = 'cxButton2'
      CaptionOptions.Visible = False
      Control = cxButton2
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 42
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutControl1Item26: TdxLayoutItem
      Parent = dxLayoutGroup3
      CaptionOptions.Text = 'cxDBCheckBox17'
      CaptionOptions.Visible = False
      Control = cxDBCheckBox17
      ControlOptions.OriginalHeight = 20
      ControlOptions.OriginalWidth = 134
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutItem2: TdxLayoutItem
      Parent = dxLayoutGroup1
      AlignHorz = ahClient
      CaptionOptions.Text = '  '
      Index = 0
    end
  end
  object ScreenDS: TDataSource
    Left = 352
    Top = 104
  end
end
