object HOSxPCheckupScreenHistoryWorkFrame: THOSxPCheckupScreenHistoryWorkFrame
  Left = 0
  Top = 0
  Width = 750
  Height = 97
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
    Width = 750
    Height = 97
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 140
      Top = 2
      DataBinding.DataField = 'ckup_scr_old_workplace'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 0
      Width = 619
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 140
      Top = 33
      DataBinding.DataField = 'ckup_scr_old_position'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 1
      Width = 234
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 529
      Top = 33
      DataBinding.DataField = 'ckup_scr_access_position'
      DataBinding.DataSource = ScreenDS
      Style.HotTrack = False
      TabOrder = 2
      Width = 230
    end
    object dxLayoutControl1Group_Root: TdxLayoutGroup
      AlignHorz = ahParentManaged
      AlignVert = avTop
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl1Item1: TdxLayoutItem
      Parent = dxLayoutControl1Group_Root
      CaptionOptions.Text = #3626#3606#3634#3609#3607#3637#3656#3607#3635#3591#3634#3609#3588#3619#3633#3657#3591#3627#3621#3633#3591#3626#3640#3604
      Control = cxDBTextEdit1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 583
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item2: TdxLayoutItem
      Parent = dxLayoutControl1Group1
      CaptionOptions.Text = #3605#3635#3649#3627#3609#3656#3591#3588#3619#3633#3657#3591#3627#3621#3633#3591#3626#3640#3604
      Control = cxDBTextEdit2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 234
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl1Item3: TdxLayoutItem
      Parent = dxLayoutControl1Group1
      CaptionOptions.Text = #3605#3635#3649#3627#3609#3656#3591#3607#3637#3656#3592#3632#3652#3604#3657#3619#3633#3610#3585#3634#3619#3610#3619#3619#3592#3640
      Control = cxDBTextEdit3
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 230
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl1Group1: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
  end
  object ScreenDS: TDataSource
    Left = 296
    Top = 32
  end
end
