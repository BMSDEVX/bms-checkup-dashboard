object HOSxPCheckupHistoryEntryFrom: THOSxPCheckupHistoryEntryFrom
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupHistoryEntryFrom'
  ClientHeight = 550
  ClientWidth = 1007
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 1007
    Height = 40
    Align = alTop
    Caption = #3611#3619#3632#3623#3633#3605#3636#3585#3634#3619#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 509
    Width = 1007
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1007
      41)
    object cxButton1: TcxButton
      Left = 917
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 40
    Width = 1007
    Height = 469
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 469
    ClientRectRight = 1007
    ClientRectTop = 27
    object cxTabSheet1: TcxTabSheet
      Caption = #3619#3634#3618#3621#3632#3648#3629#3637#3618#3604#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
      ImageIndex = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 265
        Height = 442
        Align = alLeft
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellClick = cxGrid1DBTableView1CellClick
          DataController.DataSource = VisitDS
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
            OnGetDataText = cxGrid1DBTableView1Column1GetDataText
            HeaderAlignmentHorz = taCenter
            Width = 34
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
            DataBinding.FieldName = 'vstdate'
            HeaderAlignmentHorz = taCenter
            Width = 99
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = 'Package'
            DataBinding.FieldName = 'ckup_prog_name'
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object InformationPanel: TPanel
        Left = 265
        Top = 0
        Width = 742
        Height = 442
        Align = alClient
        TabOrder = 1
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Graph'
      ImageIndex = 1
      OnShow = cxTabSheet2Show
      object ChartPageControl: TcxPageControl
        Left = 0
        Top = 73
        Width = 1007
        Height = 369
        Align = alClient
        TabOrder = 0
        Properties.ActivePage = GeneralTabSheet
        Properties.CustomButtons.Buttons = <>
        Properties.Rotate = True
        Properties.TabPosition = tpLeft
        ClientRectBottom = 369
        ClientRectLeft = 45
        ClientRectRight = 1007
        ClientRectTop = 0
        object GeneralTabSheet: TcxTabSheet
          Caption = #3607#3633#3656#3623#3652#3611
          ImageIndex = 0
          object GeneralPageControl: TcxPageControl
            Left = 0
            Top = 0
            Width = 962
            Height = 369
            Align = alClient
            TabOrder = 0
            Properties.ActivePage = cxTabSheet3
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 369
            ClientRectRight = 962
            ClientRectTop = 27
            object cxTabSheet3: TcxTabSheet
              Caption = #3609#3657#3635#3627#3609#3633#3585
              ImageIndex = 0
              object ChartWeight: TChart
                Left = 0
                Top = 0
                Width = 962
                Height = 342
                BackWall.Brush.Gradient.Direction = gdBottomTop
                BackWall.Brush.Gradient.EndColor = clWhite
                BackWall.Brush.Gradient.StartColor = 15395562
                BackWall.Brush.Gradient.Visible = True
                BackWall.Transparent = False
                Border.Color = clGreen
                Foot.Font.Name = 'Verdana'
                Gradient.Direction = gdBottomTop
                Gradient.EndColor = clWhite
                Gradient.MidColor = 15395562
                Gradient.StartColor = 15395562
                Gradient.Visible = True
                LeftWall.Color = 14745599
                Legend.CheckBoxesStyle = cbsRadio
                Legend.Font.Name = 'Verdana'
                Legend.LegendStyle = lsValues
                Legend.TextStyle = ltsXAndValue
                RightWall.Color = 14745599
                SubFoot.Font.Name = 'Verdana'
                SubTitle.Font.Name = 'Verdana'
                Title.Font.Name = 'Verdana'
                Title.Text.Strings = (
                  #3609#3657#3635#3627#3609#3633#3585' Chart')
                BottomAxis.Automatic = False
                BottomAxis.AutomaticMinimum = False
                BottomAxis.Axis.Color = 4210752
                BottomAxis.Grid.Color = 11119017
                BottomAxis.Minimum = 36890.000000000000000000
                BottomAxis.TicksInner.Color = 11119017
                BottomAxis.Title.Font.Name = 'Verdana'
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
                LeftAxis.Maximum = 300.000000000000000000
                LeftAxis.TicksInner.Color = 11119017
                LeftAxis.Title.Caption = #3609#3657#3635#3627#3609#3633#3585
                LeftAxis.Title.Font.Name = 'Verdana'
                RightAxis.Automatic = False
                RightAxis.AutomaticMaximum = False
                RightAxis.AutomaticMinimum = False
                RightAxis.Axis.Color = 4210752
                RightAxis.Grid.Color = 11119017
                RightAxis.Labels = False
                RightAxis.LabelsOnAxis = False
                RightAxis.LabelsSeparation = 0
                RightAxis.LabelStyle = talValue
                RightAxis.RoundFirstLabel = False
                RightAxis.TicksInner.Color = 11119017
                RightAxis.Title.Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
                RightAxis.Title.Font.Name = 'Verdana'
                TopAxis.Axis.Color = 4210752
                TopAxis.Grid.Color = 11119017
                TopAxis.Labels = False
                TopAxis.LabelsOnAxis = False
                TopAxis.RoundFirstLabel = False
                TopAxis.TicksInner.Color = 11119017
                TopAxis.Title.Font.Name = 'Verdana'
                View3D = False
                Align = alClient
                TabOrder = 0
                PrintMargins = (
                  15
                  33
                  15
                  33)
                ColorPaletteIndex = 13
                object Series1: TLineSeries
                  Marks.Arrow.Visible = True
                  Marks.Callout.Brush.Color = clBlack
                  Marks.Callout.Arrow.Visible = True
                  Marks.Visible = False
                  Title = #3609#3657#3635#3627#3609#3633#3585
                  Brush.BackColor = clDefault
                  Dark3D = False
                  LinePen.Width = 2
                  Pointer.Brush.Gradient.EndColor = 10708548
                  Pointer.Gradient.EndColor = 10708548
                  Pointer.InflateMargins = True
                  Pointer.Style = psRectangle
                  Pointer.Visible = False
                  XValues.DateTime = True
                  XValues.Name = 'X'
                  XValues.Order = loAscending
                  YValues.Name = 'Y'
                  YValues.Order = loNone
                end
              end
            end
            object cxTabSheet4: TcxTabSheet
              Caption = #3619#3629#3610#3648#3629#3623
              ImageIndex = 1
              object ChartWaist: TChart
                Left = 0
                Top = 0
                Width = 962
                Height = 342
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
                Legend.Font.Name = 'Verdana'
                Legend.LegendStyle = lsValues
                Legend.TextStyle = ltsXAndValue
                RightWall.Color = 14745599
                SubFoot.Font.Name = 'Verdana'
                SubTitle.Font.Name = 'Verdana'
                Title.Font.Name = 'Verdana'
                Title.Text.Strings = (
                  #3619#3629#3610#3648#3629#3623' Chart')
                BottomAxis.Axis.Color = 4210752
                BottomAxis.Grid.Color = 11119017
                BottomAxis.TicksInner.Color = 11119017
                BottomAxis.Title.Font.Name = 'Verdana'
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
                LeftAxis.Maximum = 120.000000000000000000
                LeftAxis.TicksInner.Color = 11119017
                LeftAxis.Title.Font.Name = 'Verdana'
                RightAxis.Automatic = False
                RightAxis.AutomaticMaximum = False
                RightAxis.AutomaticMinimum = False
                RightAxis.Axis.Color = 4210752
                RightAxis.Grid.Color = 11119017
                RightAxis.TicksInner.Color = 11119017
                RightAxis.Title.Font.Name = 'Verdana'
                TopAxis.Axis.Color = 4210752
                TopAxis.Grid.Color = 11119017
                TopAxis.TicksInner.Color = 11119017
                TopAxis.Title.Font.Name = 'Verdana'
                View3D = False
                Align = alClient
                TabOrder = 0
                PrintMargins = (
                  15
                  33
                  15
                  33)
                ColorPaletteIndex = 13
                object LineSeries1: TLineSeries
                  Marks.Arrow.Visible = True
                  Marks.Callout.Brush.Color = clBlack
                  Marks.Callout.Arrow.Visible = True
                  Marks.Visible = False
                  SeriesColor = clGreen
                  Title = #3619#3629#3610#3648#3629#3623
                  Brush.BackColor = clDefault
                  Dark3D = False
                  LinePen.Width = 2
                  Pointer.Brush.Gradient.EndColor = clGreen
                  Pointer.Gradient.EndColor = clGreen
                  Pointer.InflateMargins = True
                  Pointer.Style = psRectangle
                  Pointer.Visible = False
                  XValues.DateTime = True
                  XValues.Name = 'X'
                  XValues.Order = loAscending
                  YValues.Name = 'Y'
                  YValues.Order = loNone
                  Data = {
                    0019000000000000000018854000000000008086400000000000388840000000
                    0000E0854000000000005485400000000000B484400000000000888340000000
                    00002082400000000000107D400000000000D07B400000000000F07E40000000
                    0000E07F400000000000587B4000000000007C804000000000005C8240000000
                    0000D8834000000000004080400000000000307B400000000000C87E40000000
                    0000C87E40000000000038834000000000003C84400000000000848740000000
                    0000EC88400000000000408540}
                end
              end
            end
            object cxTabSheet5: TcxTabSheet
              Caption = #3588#3623#3634#3617#3604#3633#3609
              ImageIndex = 2
              object ChartPress: TChart
                Left = 0
                Top = 0
                Width = 962
                Height = 342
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
                Legend.Font.Name = 'Verdana'
                Legend.LegendStyle = lsSeries
                Legend.TextStyle = ltsRightValue
                RightWall.Color = 14745599
                SubFoot.Font.Name = 'Verdana'
                SubTitle.Font.Name = 'Verdana'
                Title.Font.Name = 'Verdana'
                Title.Text.Strings = (
                  #3588#3623#3634#3617#3604#3633#3609' Chart')
                BottomAxis.Axis.Color = 4210752
                BottomAxis.Grid.Color = 11119017
                BottomAxis.TicksInner.Color = 11119017
                BottomAxis.Title.Font.Name = 'Verdana'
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
                LeftAxis.LabelStyle = talValue
                LeftAxis.Maximum = 200.000000000000000000
                LeftAxis.Minimum = 50.000000000000000000
                LeftAxis.TicksInner.Color = 11119017
                LeftAxis.Title.Font.Name = 'Verdana'
                RightAxis.Automatic = False
                RightAxis.AutomaticMaximum = False
                RightAxis.AutomaticMinimum = False
                RightAxis.Axis.Color = 4210752
                RightAxis.Grid.Color = 11119017
                RightAxis.TicksInner.Color = 11119017
                RightAxis.Title.Font.Name = 'Verdana'
                TopAxis.Axis.Color = 4210752
                TopAxis.Grid.Color = 11119017
                TopAxis.TicksInner.Color = 11119017
                TopAxis.Title.Font.Name = 'Verdana'
                View3D = False
                Align = alClient
                TabOrder = 0
                PrintMargins = (
                  15
                  33
                  15
                  33)
                ColorPaletteIndex = 13
                object LineSeries2: TLineSeries
                  Marks.Arrow.Visible = True
                  Marks.Callout.Brush.Color = clBlack
                  Marks.Callout.Arrow.Visible = True
                  Marks.Visible = False
                  Title = 'BPs'
                  Brush.BackColor = clDefault
                  Dark3D = False
                  LinePen.Width = 2
                  Pointer.Brush.Gradient.EndColor = 10708548
                  Pointer.Gradient.EndColor = 10708548
                  Pointer.InflateMargins = True
                  Pointer.Style = psRectangle
                  Pointer.Visible = False
                  XValues.DateTime = True
                  XValues.Name = 'X'
                  XValues.Order = loAscending
                  YValues.Name = 'Y'
                  YValues.Order = loNone
                  Data = {
                    00190000000000000000607D4000000000007C80400000000000D87D40000000
                    0000A881400000000000CC804000000000007082400000000000607D40000000
                    0000E4814000000000007082400000000000507E400000000000787940000000
                    0000787E4000000000008081400000000000A07E400000000000987C40000000
                    0000807B400000000000D076400000000000006E400000000000407540000000
                    000030714000000000009877400000000000987C400000000000087640000000
                    0000A87B400000000000007E40}
                end
                object Series2: TLineSeries
                  Marks.Arrow.Visible = True
                  Marks.Callout.Brush.Color = clBlack
                  Marks.Callout.Arrow.Visible = True
                  Marks.Visible = False
                  Title = 'BPd'
                  Brush.BackColor = clDefault
                  LinePen.Width = 2
                  Pointer.InflateMargins = True
                  Pointer.Style = psRectangle
                  Pointer.Visible = False
                  XValues.DateTime = True
                  XValues.Name = 'X'
                  XValues.Order = loAscending
                  YValues.Name = 'Y'
                  YValues.Order = loNone
                  Data = {
                    0019000000000000000088774000000000003C75400000000000247440000000
                    00004E74400000000000CC744000000000002A764000000000008A7340000000
                    000012754000000000006073400000000000A470400000000000006E40000000
                    0000A069400000000000EC64400000000000A867400000000000446440000000
                    0000C061400000000000E85E4000000000004057400000000000905840000000
                    0000805C400000000000A860400000000000A859400000000000305B40000000
                    0000F055400000000000B85540}
                end
              end
            end
            object cxTabSheet6: TcxTabSheet
              Caption = 'BMI'
              ImageIndex = 3
              object ChartBMI: TChart
                Left = 0
                Top = 0
                Width = 962
                Height = 342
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
                Legend.Font.Name = 'Verdana'
                RightWall.Color = 14745599
                SubFoot.Font.Name = 'Verdana'
                SubTitle.Font.Name = 'Verdana'
                Title.Font.Name = 'Verdana'
                Title.Text.Strings = (
                  'BMI Chart')
                BottomAxis.Axis.Color = 4210752
                BottomAxis.Grid.Color = 11119017
                BottomAxis.TicksInner.Color = 11119017
                BottomAxis.Title.Font.Name = 'Verdana'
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
                LeftAxis.Maximum = 100.000000000000000000
                LeftAxis.TicksInner.Color = 11119017
                LeftAxis.Title.Font.Name = 'Verdana'
                RightAxis.Automatic = False
                RightAxis.AutomaticMaximum = False
                RightAxis.AutomaticMinimum = False
                RightAxis.Axis.Color = 4210752
                RightAxis.Grid.Color = 11119017
                RightAxis.TicksInner.Color = 11119017
                RightAxis.Title.Font.Name = 'Verdana'
                TopAxis.Axis.Color = 4210752
                TopAxis.Grid.Color = 11119017
                TopAxis.TicksInner.Color = 11119017
                TopAxis.Title.Font.Name = 'Verdana'
                View3D = False
                Align = alClient
                TabOrder = 0
                PrintMargins = (
                  15
                  33
                  15
                  33)
                ColorPaletteIndex = 13
                object LineSeries3: TLineSeries
                  Marks.Arrow.Visible = True
                  Marks.Callout.Brush.Color = clBlack
                  Marks.Callout.Arrow.Visible = True
                  Marks.Visible = False
                  SeriesColor = clMaroon
                  Title = 'BMI'
                  Brush.BackColor = clDefault
                  Dark3D = False
                  LinePen.Width = 2
                  Pointer.Brush.Gradient.EndColor = clMaroon
                  Pointer.Gradient.EndColor = clMaroon
                  Pointer.InflateMargins = True
                  Pointer.Style = psRectangle
                  Pointer.Visible = False
                  XValues.DateTime = True
                  XValues.Name = 'X'
                  XValues.Order = loAscending
                  YValues.Name = 'Y'
                  YValues.Order = loNone
                end
              end
            end
          end
        end
        object LabTabSheet: TcxTabSheet
          Caption = 'LAB'
          ImageIndex = 1
          object Splitter1: TSplitter
            Left = 193
            Top = 0
            Height = 369
            ExplicitLeft = 216
            ExplicitTop = 2
            ExplicitHeight = 333
          end
          object ChartLab: TChart
            Left = 196
            Top = 0
            Width = 766
            Height = 369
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
            Legend.Font.Name = 'Verdana'
            Legend.LegendStyle = lsValues
            Legend.TextStyle = ltsXAndValue
            RightWall.Color = 14745599
            SubFoot.Font.Name = 'Verdana'
            SubTitle.Font.Name = 'Verdana'
            Title.Font.Name = 'Verdana'
            Title.Text.Strings = (
              'Lab Chart')
            BottomAxis.Automatic = False
            BottomAxis.AutomaticMinimum = False
            BottomAxis.Axis.Color = 4210752
            BottomAxis.Grid.Color = 11119017
            BottomAxis.Minimum = 41655.000000000000000000
            BottomAxis.TicksInner.Color = 11119017
            BottomAxis.Title.Font.Name = 'Verdana'
            DepthAxis.Axis.Color = 4210752
            DepthAxis.Grid.Color = 11119017
            DepthAxis.TicksInner.Color = 11119017
            DepthAxis.Title.Font.Name = 'Verdana'
            DepthTopAxis.Axis.Color = 4210752
            DepthTopAxis.Grid.Color = 11119017
            DepthTopAxis.TicksInner.Color = 11119017
            DepthTopAxis.Title.Font.Name = 'Verdana'
            LeftAxis.Automatic = False
            LeftAxis.AutomaticMinimum = False
            LeftAxis.Axis.Color = 4210752
            LeftAxis.Grid.Color = 11119017
            LeftAxis.TicksInner.Color = 11119017
            LeftAxis.Title.Font.Name = 'Verdana'
            RightAxis.Automatic = False
            RightAxis.AutomaticMaximum = False
            RightAxis.AutomaticMinimum = False
            RightAxis.Axis.Color = 4210752
            RightAxis.Grid.Color = 11119017
            RightAxis.TicksInner.Color = 11119017
            RightAxis.Title.Font.Name = 'Verdana'
            TopAxis.Axis.Color = 4210752
            TopAxis.Grid.Color = 11119017
            TopAxis.TicksInner.Color = 11119017
            TopAxis.Title.Font.Name = 'Verdana'
            View3D = False
            Align = alClient
            TabOrder = 0
            ColorPaletteIndex = 13
            object Series3: TLineSeries
              Marks.Arrow.Visible = True
              Marks.Callout.Brush.Color = clBlack
              Marks.Callout.Arrow.Visible = True
              Marks.Visible = False
              SeriesColor = clBlue
              ShowInLegend = False
              Brush.BackColor = clDefault
              Dark3D = False
              LinePen.Width = 2
              Pointer.Brush.Gradient.EndColor = clBlue
              Pointer.Gradient.EndColor = clBlue
              Pointer.InflateMargins = True
              Pointer.Style = psRectangle
              Pointer.Visible = False
              XValues.DateTime = True
              XValues.Name = 'X'
              XValues.Order = loAscending
              YValues.Name = 'Y'
              YValues.Order = loNone
              Data = {
                011900000000000000E056E4400000000000C06C40000000000057E440000000
                0000405F40000000002057E4400000000000906A40000000004057E440000000
                0000E06F40000000006057E4400000000000206C40000000008057E440000000
                000040754000000000A057E4400000000000B8704000000000C057E440000000
                000020674000000000E057E4400000000000E87240000000000058E440000000
                0000206C40000000002058E4400000000000907040000000004058E440000000
                0000B06D40000000006058E4400000000000507440000000008058E440000000
                000080764000000000A058E4400000000000E8774000000000C058E440000000
                0000C0774000000000E058E4400000000000607D40000000000059E440000000
                0000588140000000002059E4400000000000208240000000004059E440000000
                0000D08140000000006059E4400000000000188040000000008059E440000000
                0000A4804000000000A059E4400000000000587B4000000000C059E440000000
                000080764000000000E059E4400000000000406F40}
            end
          end
          object cxGrid2: TcxGrid
            Left = 0
            Top = 0
            Width = 193
            Height = 369
            Align = alLeft
            TabOrder = 1
            object cxGrid2DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnFocusedRecordChanged = cxGrid2DBTableView1FocusedRecordChanged
              DataController.DataSource = LabItemsDS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              object cxGrid2DBTableView1Column1: TcxGridDBColumn
                Caption = #3621#3635#3604#3633#3610
                OnGetDataText = cxGrid2DBTableView1Column1GetDataText
                Width = 46
              end
              object cxGrid2DBTableView1Column2: TcxGridDBColumn
                Caption = 'Lab'
                DataBinding.FieldName = 'lab_items_name'
                Width = 151
              end
            end
            object cxGrid2Level1: TcxGridLevel
              GridView = cxGrid2DBTableView1
            end
          end
        end
      end
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 0
        Align = alTop
        Caption = #3649#3626#3604#3591#3612#3621
        TabOrder = 1
        Height = 73
        Width = 1007
        object cxDateEdit1: TcxDateEdit
          Left = 46
          Top = 24
          Properties.ShowTime = False
          Properties.View = cavClassic
          TabOrder = 0
          Width = 129
        end
        object cxDateEdit2: TcxDateEdit
          Left = 206
          Top = 24
          Properties.ShowTime = False
          Properties.View = cavClassic
          TabOrder = 1
          Width = 129
        end
        object cxLabel1: TcxLabel
          Left = 16
          Top = 25
          Caption = #3623#3633#3609#3607#3637#3656
          Transparent = True
        end
        object cxLabel2: TcxLabel
          Left = 183
          Top = 25
          Caption = #3606#3638#3591
          Transparent = True
        end
        object cxButton2: TcxButton
          Left = 348
          Top = 24
          Width = 75
          Height = 25
          Caption = #3649#3626#3604#3591
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = BMSCheckupDM.cxImageList1
          TabOrder = 4
          OnClick = cxButton2Click
        end
      end
    end
  end
  object VisitCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 80
    Top = 88
  end
  object VisitDS: TDataSource
    DataSet = VisitCDS
    Left = 128
    Top = 88
  end
  object LabItemsDS: TDataSource
    DataSet = LabItemsCDS
    Left = 520
    Top = 88
  end
  object LabItemsCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 480
    Top = 104
  end
end
