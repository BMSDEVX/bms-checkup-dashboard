object HOSxPCheckupEarEntryFrame: THOSxPCheckupEarEntryFrame
  Left = 0
  Top = 0
  Width = 1163
  Height = 682
  Align = alClient
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  ExplicitWidth = 451
  ExplicitHeight = 304
  object dxLayoutControl3: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 1163
    Height = 682
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = BMSCheckupDM.dxLayoutSkinLookAndFeel1
    ExplicitWidth = 451
    ExplicitHeight = 304
    object cxDBMemo3: TcxDBMemo
      Left = 113
      Top = 339
      DataBinding.DataField = 'ckup_ear_head_note'
      DataBinding.DataSource = EarDS
      Style.HotTrack = False
      TabOrder = 5
      Height = 108
      Width = 498
    end
    object Chart1: TChart
      Left = 627
      Top = 34
      Width = 660
      Height = 413
      BackWall.Brush.Gradient.Direction = gdBottomTop
      BackWall.Brush.Gradient.EndColor = clWhite
      BackWall.Brush.Gradient.StartColor = 15395562
      BackWall.Brush.Gradient.Visible = True
      BackWall.Transparent = False
      Foot.Font.Name = 'Verdana'
      Gradient.Direction = gdBottomTop
      Gradient.EndColor = clWhite
      Gradient.MidColor = 15395562
      Gradient.StartColor = 15395562
      Gradient.Visible = True
      LeftWall.Color = 14745599
      Legend.Alignment = laTop
      Legend.Font.Name = 'Verdana'
      Legend.TopPos = 0
      RightWall.Color = 14745599
      SubFoot.Font.Name = 'Verdana'
      SubTitle.Font.Name = 'Verdana'
      Title.Font.Color = clBlack
      Title.Font.Name = 'Verdana'
      Title.Text.Strings = (
        #3619#3632#3604#3633#3610#3585#3634#3619#3652#3604#3657#3618#3636#3609)
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.Axis.Color = 4210752
      BottomAxis.ExactDateTime = False
      BottomAxis.Grid.Color = 11119017
      BottomAxis.Increment = 10.000000000000000000
      BottomAxis.LabelsSeparation = 0
      BottomAxis.LabelStyle = talPointValue
      BottomAxis.Logarithmic = True
      BottomAxis.LogarithmicBase = 2.718281828459050000
      BottomAxis.Maximum = 12000.000000000000000000
      BottomAxis.Minimum = 200.000000000000000000
      BottomAxis.MinorTickCount = 0
      BottomAxis.MinorTickLength = 4
      BottomAxis.StartPosition = 5.000000000000000000
      BottomAxis.EndPosition = 95.000000000000000000
      BottomAxis.RoundFirstLabel = False
      BottomAxis.TicksInner.Color = 11119017
      BottomAxis.Title.Caption = #3588#3623#3634#3617#3606#3637#3656' Hz'
      BottomAxis.Title.Font.Color = clBlue
      BottomAxis.Title.Font.Name = 'Verdana'
      BottomAxis.Title.Font.Style = [fsBold]
      BottomAxis.Title.Visible = False
      DepthAxis.Axis.Color = 4210752
      DepthAxis.Grid.Color = 11119017
      DepthAxis.TicksInner.Color = 11119017
      DepthAxis.Title.Font.Name = 'Verdana'
      DepthTopAxis.Axis.Color = 4210752
      DepthTopAxis.Grid.Color = 11119017
      DepthTopAxis.TicksInner.Color = 11119017
      DepthTopAxis.Title.Font.Name = 'Verdana'
      LeftAxis.Automatic = False
      LeftAxis.AutomaticMaximum = False
      LeftAxis.AutomaticMinimum = False
      LeftAxis.Axis.Color = 4210752
      LeftAxis.Grid.Color = 11119017
      LeftAxis.Inverted = True
      LeftAxis.Maximum = 100.000000000000000000
      LeftAxis.MaximumOffset = 80
      LeftAxis.TicksInner.Color = 11119017
      LeftAxis.Title.Caption = #3619#3632#3604#3633#3610#3648#3626#3637#3618#3591' dB'
      LeftAxis.Title.Font.Color = clRed
      LeftAxis.Title.Font.Name = 'Verdana'
      LeftAxis.Title.Font.Style = [fsBold]
      RightAxis.Automatic = False
      RightAxis.AutomaticMaximum = False
      RightAxis.AutomaticMinimum = False
      RightAxis.Axis.Color = 4210752
      RightAxis.Grid.Color = 11119017
      RightAxis.TicksInner.Color = 11119017
      RightAxis.Title.Font.Name = 'Verdana'
      TopAxis.Automatic = False
      TopAxis.AutomaticMaximum = False
      TopAxis.AutomaticMinimum = False
      TopAxis.Axis.Color = 4210752
      TopAxis.Grid.Color = 11119017
      TopAxis.LogarithmicBase = 5.000000000000000000
      TopAxis.TicksInner.Color = 11119017
      TopAxis.Title.Font.Name = 'Verdana'
      View3D = False
      Color = 16053234
      TabOrder = 7
      PrintMargins = (
        15
        23
        15
        23)
      object Series1: TFastLineSeries
        LegendTitle = #3627#3641#3586#3623#3634
        Depth = 0
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Emboss.Color = 8487297
        Marks.Shadow.Color = 8487297
        Marks.Visible = False
        ShowInLegend = False
        Title = 'Right'
        LinePen.Color = clRed
        LinePen.Style = psDashDot
        LinePen.Width = 2
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
        Data = {0000000000}
      end
      object Series2: TFastLineSeries
        LegendTitle = #3627#3641#3595#3657#3634#3618
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        ShowInLegend = False
        Title = 'Left'
        LinePen.Color = clGreen
        LinePen.Width = 2
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
        Data = {02020000000000000000000000FFFFFF1F0000000000000000FFFFFF1F}
      end
      object Series3: TLineSeries
        LegendTitle = #3588#3656#3634#3617#3634#3605#3619#3600#3634#3609
        Marks.Arrow.Width = 2
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Width = 2
        Marks.Callout.Arrow.Visible = True
        Marks.Bevel = bvLowered
        Marks.BevelWidth = 3
        Marks.Frame.Width = 2
        Marks.Visible = False
        SeriesColor = clBlue
        Title = 'Standart'
        Brush.BackColor = clDefault
        ClickableLine = False
        Pointer.Brush.Gradient.EndColor = clBlue
        Pointer.Gradient.EndColor = clBlue
        Pointer.InflateMargins = True
        Pointer.Pen.Color = clBlue
        Pointer.Pen.Width = 2
        Pointer.Style = psRectangle
        Pointer.Transparency = 24
        Pointer.Visible = False
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
        Data = {
          01060000000000000000406F4000000000000039400000000000407F40000000
          00000039400000000000408F4000000000000039400000000000409F40000000
          0000003940000000000040AF400000000000003940000000000040BF40000000
          0000003940}
      end
      object Series4: TPointSeries
        LegendTitle = #3627#3641#3586#3623#3634
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = clRed
        Title = 'RigthDot'
        ClickableLine = False
        Pointer.Brush.Gradient.EndColor = clRed
        Pointer.Gradient.EndColor = clRed
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        Pointer.Visible = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
        Data = {0000000000}
      end
      object Series5: TPointSeries
        LegendTitle = #3627#3641#3595#3657#3634#3618
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = clGreen
        Title = 'LeftDot'
        ClickableLine = False
        Pointer.Brush.Gradient.EndColor = clGreen
        Pointer.Gradient.EndColor = clGreen
        Pointer.HorizSize = 5
        Pointer.InflateMargins = True
        Pointer.Style = psDiamond
        Pointer.VertSize = 5
        Pointer.Visible = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
        Data = {0000000000}
      end
    end
    object cxGrid1: TcxGrid
      Left = 11
      Top = 37
      Width = 600
      Height = 200
      TabOrder = 0
      OnEnter = cxGrid1Enter
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = EarDetailDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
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
          Width = 39
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = #3588#3623#3634#3617#3606#3637#3656' (Hz)'
          DataBinding.FieldName = 'ckup_ear_hertz'
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 105
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          Caption = #3585#3634#3619#3652#3604#3657#3618#3636#3609#3627#3641#3586#3623#3634' (dB)'
          DataBinding.FieldName = 'ckup_ear_right_db'
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          Caption = #3585#3634#3619#3652#3604#3657#3618#3636#3609#3627#3641#3595#3657#3634#3618' (dB)'
          DataBinding.FieldName = 'ckup_ear_left_db'
          HeaderAlignmentHorz = taCenter
          Width = 117
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxButton1: TcxButton
      Left = 627
      Top = 2
      Width = 75
      Height = 25
      Caption = #3649#3626#3604#3591#3585#3619#3634#3615
      TabOrder = 6
      OnClick = cxButton1Click
    end
    object cxDBRadioGroup1: TcxDBRadioGroup
      Left = 313
      Top = 244
      Caption = #3612#3621#3627#3641#3595#3657#3634#3618
      DataBinding.DataField = 'ckup_ear_head_left_result'
      DataBinding.DataSource = EarDS
      Properties.Columns = 2
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'Y'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'N'
        end>
      Properties.OnChange = cxDBRadioGroup1PropertiesChange
      TabOrder = 2
      Height = 57
      Width = 273
    end
    object cxDBRadioGroup2: TcxDBRadioGroup
      Left = 11
      Top = 244
      Caption = #3612#3621#3627#3641#3586#3623#3634
      DataBinding.DataField = 'ckup_ear_head_right_result'
      DataBinding.DataSource = EarDS
      Properties.Columns = 2
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Caption = #3611#3585#3605#3636
          Value = 'Y'
        end
        item
          Caption = #3612#3636#3604#3611#3585#3605#3636
          Value = 'N'
        end>
      Properties.OnChange = cxDBRadioGroup2PropertiesChange
      TabOrder = 1
      Height = 57
      Width = 295
    end
    object cxDBLookupComboBox1: TcxDBLookupComboBox
      Left = 113
      Top = 308
      DataBinding.DataField = 'ckup_ear_abnor_right_type_id'
      DataBinding.DataSource = EarDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_ear_abnormal_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_ear_abnormal_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.EarAbnormalTypeDS
      Style.HotTrack = False
      TabOrder = 3
      Width = 204
    end
    object cxDBLookupComboBox2: TcxDBLookupComboBox
      Left = 429
      Top = 308
      DataBinding.DataField = 'ckup_ear_abnor_left_type_id'
      DataBinding.DataSource = EarDS
      Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
      Properties.KeyFieldNames = 'ckup_ear_abnormal_type_id'
      Properties.ListColumns = <
        item
          FieldName = 'ckup_ear_abnormal_type_name'
        end>
      Properties.ListSource = BMSCheckupDM.EarAbnormalTypeDS
      Style.HotTrack = False
      TabOrder = 4
      Width = 182
    end
    object dxLayoutGroup1: TdxLayoutGroup
      AlignHorz = ahLeft
      AlignVert = avTop
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object dxLayoutControl3Group3: TdxLayoutGroup
      Parent = dxLayoutControl3Group2
      CaptionOptions.Text = #3605#3619#3623#3592#3585#3634#3619#3652#3604#3657#3618#3636#3609
      ButtonOptions.Buttons = <>
      Index = 0
    end
    object dxLayoutControl3Item19: TdxLayoutItem
      Parent = dxLayoutControl3Group3
      AlignVert = avClient
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3627#3617#3634#3618#3648#3627#3605#3640
      Control = cxDBMemo3
      ControlOptions.OriginalHeight = 108
      ControlOptions.OriginalWidth = 467
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object dxLayoutControl3Item3: TdxLayoutItem
      Parent = dxLayoutControl3Group4
      Control = Chart1
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 413
      ControlOptions.OriginalWidth = 660
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group1: TdxLayoutGroup
      Parent = dxLayoutControl3Group3
      AlignHorz = ahClient
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item4: TdxLayoutItem
      Parent = dxLayoutControl3Group3
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      Control = cxGrid1
      ControlOptions.OriginalHeight = 200
      ControlOptions.OriginalWidth = 532
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item1: TdxLayoutItem
      Parent = dxLayoutControl3Group4
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxButton1'
      CaptionOptions.Visible = False
      Control = cxButton1
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group2: TdxLayoutGroup
      Parent = dxLayoutGroup1
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Group4: TdxLayoutGroup
      Parent = dxLayoutControl3Group2
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item2: TdxLayoutItem
      Parent = dxLayoutControl3Group1
      CaptionOptions.Text = 'cxDBRadioGroup1'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup1
      ControlOptions.OriginalHeight = 57
      ControlOptions.OriginalWidth = 273
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Item5: TdxLayoutItem
      Parent = dxLayoutControl3Group1
      CaptionOptions.Text = 'cxDBRadioGroup2'
      CaptionOptions.Visible = False
      Control = cxDBRadioGroup2
      ControlOptions.OriginalHeight = 57
      ControlOptions.OriginalWidth = 295
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item6: TdxLayoutItem
      Parent = dxLayoutControl3Group5
      CaptionOptions.AlignHorz = taRightJustify
      CaptionOptions.AlignVert = tavTop
      CaptionOptions.Text = #3588#3623#3634#3617#3612#3636#3604#3611#3585#3605#3636#3627#3641#3586#3623#3634
      Control = cxDBLookupComboBox1
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 204
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutControl3Item7: TdxLayoutItem
      Parent = dxLayoutControl3Group5
      CaptionOptions.Text = #3588#3623#3634#3617#3612#3636#3604#3611#3585#3605#3636#3627#3641#3595#3657#3634#3618
      Control = cxDBLookupComboBox2
      ControlOptions.OriginalHeight = 24
      ControlOptions.OriginalWidth = 182
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutControl3Group5: TdxLayoutGroup
      Parent = dxLayoutControl3Group3
      CaptionOptions.Text = 'Hidden Group'
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
  end
  object EarCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = EarCDSBeforePost
    Left = 200
    Top = 88
  end
  object EarDS: TDataSource
    DataSet = EarCDS
    Left = 248
    Top = 88
  end
  object EarDetailCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = EarDetailCDSBeforePost
    Left = 208
    Top = 184
  end
  object EarDetailDS: TDataSource
    DataSet = EarDetailCDS
    Left = 256
    Top = 184
  end
  object HertzCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 64
    Top = 104
  end
  object HertzDS: TDataSource
    Left = 104
    Top = 120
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
      080E2A0E380E020E200E320E1E0E01000D000A0063007800470072006F007500
      700042006F00780031000100230E320E220E250E300E400E2D0E350E220E140E
      410E1E0E470E040E400E010E080E01000D000A00630078004C00610062006500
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
