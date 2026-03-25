inherited HOSxPCheckupRoomServiceListFrame: THOSxPCheckupRoomServiceListFrame
  Width = 943
  Height = 497
  ExplicitWidth = 943
  ExplicitHeight = 497
  object JvNavPanelHeader1: TJvNavPanelHeader [0]
    Left = 0
    Top = 0
    Width = 943
    Height = 40
    Align = alTop
    Caption = #3627#3657#3629#3591#3605#3619#3623#3592' '#3649#3621#3632#3619#3634#3618#3585#3634#3619#3610#3619#3636#3585#3634#3619#3605#3619#3623#3592
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 456
    Width = 943
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    object cxButton2: TcxButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Caption = #3648#3614#3636#3656#3617
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton2Click
    end
    object cxButton3: TcxButton
      Left = 97
      Top = 8
      Width = 75
      Height = 25
      Caption = #3649#3585#3657#3652#3586
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton3Click
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 105
    Width = 385
    Height = 351
    Align = alLeft
    TabOrder = 2
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
      DataController.DataSource = RoomServDS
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
        Width = 44
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3627#3657#3629#3591#3605#3619#3623#3592
        DataBinding.FieldName = 'department'
        HeaderAlignmentHorz = taCenter
        Width = 315
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxGroupBox1: TcxGroupBox [3]
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3627#3657#3629#3591#3605#3619#3623#3592
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 3
    Height = 65
    Width = 943
    object cxTextEdit1: TcxTextEdit
      Left = 53
      Top = 23
      TabOrder = 0
      Width = 197
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 24
      Caption = #3588#3657#3609#3627#3634
    end
    object cxButton1: TcxButton
      Left = 256
      Top = 23
      Width = 75
      Height = 25
      Caption = #3588#3657#3609#3627#3634
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E000000000000000000000000001F14120FC72420
        1AEE0000003C0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000014120FC7918477FF988B
        7FFF403932F20000003C00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000025201AEE978A7EFFC6BF
        B7FFBDB4AAFF49433DF20000003C000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000003E413A33F3BBB2
        A9FFE4E0DDFFC7BFB7FF4A433EF20000003C00000000000000230000004C0000
        004B0000002000000000000000000000000000000000000000000000003E4A45
        3EF3C6BEB5FFE5E2DEFFBDB4ABFF2C2823ED1D1916CB625A51FF8B8379FF8A81
        78FF5F574EFE191613C400000036000000000000000000000000000000000000
        003E4B453EF3C6BEB5FFDDD8D3FF9E9388FFB8AD9AFFD4C9B0FFDCD3BEFFDCD2
        BDFFD3C8AEFFB6AB99FF595149F9000000530000000000000000000000000000
        00000000003E302C28EC9D9287FFBDAE8EFFD8C48CFFE7DAB0FFEEE5C5FFEEE4
        C3FFE6D8ADFFD5C088FFBCAE90FF4F4943F50000002300000000000000000000
        0000000000000F0E0DA9B2A590FFCEB56BFFE2D192FFEBDFABFFEEE4B6FFEEE4
        B5FFEBDEA9FFE0CE8EFFCBB269FFAEA390FF0908089900000000000000000000
        0000000000014B4742F1BAA571FFD5BC68FFE3D185FFE7D794FFE9DA9BFFE9DA
        9BFFE7D793FFE2CF83FFD3B965FFB8A575FF3D3935E300000000000000000000
        00000000000F69635EFFBBA25FFFD6BC63FFE0CC77FFE2CF7FFFE3D081FFE2D0
        80FFE1CD7AFFDEC86FFFD2B657FFB8A05FFF5E5A55FE00000000000000000000
        00000000000564605BFCBDA870FFDAC475FFE3D084FFE5D48BFFE5D58EFFE4D3
        88FFE1CE7DFFDCC569FFCDB049FFB49D5DFF55514EF300000000000000000000
        0000000000002C2C2ACABCAD8CFFDECD8FFFE6D79AFFE9DB9FFFEADCA1FFEADC
        A1FFE9DB9FFFE6D799FFDDCB8DFFBCAE91FF20201EBB00000000000000000000
        00000000000000000067AEA9A2FFC6B485FFECE2BCFFEFE5BFFFF0E7C0FFF0E7
        C0FFEFE5BFFFECE1BBFFC4B286FFA5A09BFF0000005800000000000000000000
        00000000000000000006272624D0CBC4BBFFC5B693FFE8DEC1FFF9F5EAFFF9F5
        EAFFE6DCBEFFC5B693FFC9C3BCFF1E1D1CC40000000200000000000000000000
        000000000000000000000000001D2A2927D4C2BEB9FFD3CBC0FFC9BCA1FFC9BD
        A2FFD4CDC3FFBFBBB7FF242221CC000000160000000000000000000000000000
        00000000000000000000000000000000000902020275343332CF6D6C6AF96C6B
        6AF8313130CB0101016E000000060000000000000000}
      TabOrder = 2
      OnClick = cxButton1Click
    end
  end
  object cxGroupBox2: TcxGroupBox [4]
    Left = 385
    Top = 105
    Align = alClient
    Caption = #3619#3634#3618#3585#3634#3619#3605#3619#3623#3592
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 4
    Height = 351
    Width = 558
    object cxGrid2: TcxGrid
      Left = 3
      Top = 18
      Width = 552
      Height = 324
      Align = alClient
      TabOrder = 0
      object cxGridDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = ItemsDS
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
        object cxGridDBColumn1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDataText = cxGrid1DBTableView1Column1GetDataText
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = #3619#3634#3618#3585#3634#3619#3610#3619#3636#3585#3634#3619#3605#3619#3623#3592
          DataBinding.FieldName = 'ckup_service_name'
          HeaderAlignmentHorz = taCenter
          Width = 312
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
  end
  object RoomServCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 256
    Top = 112
  end
  object RoomServDS: TDataSource
    DataSet = RoomServCDS
    Left = 320
    Top = 120
  end
  object ItemsCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 448
    Top = 56
  end
  object ItemsDS: TDataSource
    DataSet = ItemsCDS
    Left = 512
    Top = 64
  end
end
