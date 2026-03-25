object HOSxPCheckupRecommendSelectForm: THOSxPCheckupRecommendSelectForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupRecommendSelectForm'
  ClientHeight = 479
  ClientWidth = 777
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 777
    Height = 40
    Align = alTop
    Caption = #3588#3635#3649#3609#3632#3609#3635#3586#3629#3591#3649#3614#3607#3618#3660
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
    Top = 438
    Width = 777
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    DesignSize = (
      777
      41)
    object cxButton1: TcxButton
      Left = 695
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton2: TcxButton
      Left = 614
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3605#3585#3621#3591
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        61000003364944415478DA6D935F4C53571CC7BFA7F75FB9943F1D571901A713
        82A3951A276929CB1E66328CC6184322C640628C3133013586F8E7C9D72624BE
        B94DA3C9E28B645B4818CB4C6185884B86E1419D4A91856485965256C805AFDC
        DBDE3FADA71762F0CF39F93C9C7BCFF9DC737EF77B08DE6BD507AA596FD07BB8
        B9A1B9B5A6A26627F220F3CBF3B127D34F46A213D181993F66F4CDF3C9E681FF
        8ABFF548F0C80F755575B50E87032CC3821002C33490D13278197B198F4C44CE
        4FDC9818F840B0F7F2DEEFDABF6EFF9EE77946E4453805273886B305A66922A3
        67A06A2A12C944BE2FDC7735F96BB2F7AD60FB99EDFB0F060F0E979596312EC1
        8522BE084ECE09D6C1DA33AC9C05DDD4A16654A8AA8AC7CF1FE7C7C6C7DAD411
        7580B8FC2E87E75BCF64636DE31762910851106D01CFF2EF08324A06A58E52C4
        B538941505F77EBB97B012561DA9E9AC69953E9386EA77D4A3B8A8D816089C60
        0B1807631FCF5AB37062CF09CCAECE62707A10EAAA8AF068186A4A3D4EBC17BC
        BD8BB9C54B014F00A273FDEC0501C77228143297CDA16357075A1A5B107E1AC6
        DD7FEE42533444C622D017F4DBC4D7E3FBE5D9AB67C702DE00CA4BCA6D019B67
        E1625D3005137EA71FDD07BA915A4DE1FA83EB9892A7202FC97834FE082445FE
        24DE8BDE9F27B5C976F7A76E345437601BBB0D5DFBBA208802427F8570E7E81D
        BCB65EA367A80732EDBAAAE3C5F40BACCCAC802C9061E2B9E00945B3D1ABF804
        A8902AD02435E1DA57D710FC3C8887CF1F821617A7EE9FC2FFB41B5903B1640C
        CBB3CB401C60D2CC4D527FB2FE9BB8181FD5DC1A500EF02E1E922021F465089D
        7B3A713A7C1AE3DA38144D415A4EC3583280795AD9394054C4365219A8244C13
        F334E94CFAB085BE28A58885BF47D056D9867EB91F34CE4086B24A49AD2F6616
        98FFC4B4B8CB0E92EFACAF256A451F985B4D0ED286C449A131B01717D2FF8A92
        A62450D841CEADBB0FC9A3F2D0DB287BBA3D1D53D9A99FF25BF21CDCF4413185
        2B8480A252E48DAFA7604996746EE9FED28F1F5C261AAA96349BBE9515B3BBE1
        DAD8418EB2B62EE015FE5F77CEDDB5F8FB62E4A3B7B1D0AA9AAB88502BEC5F13
        D65A1543D999B7F2A484298995196523C69C313CF7F79CB579FE1BF111437BE1
        77598E0000000049454E44AE426082}
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton2Click
    end
  end
  object cxGroupBox2: TcxGroupBox
    Left = 0
    Top = 40
    Align = alClient
    Caption = #3619#3634#3618#3585#3634#3619
    Style.LookAndFeel.NativeStyle = True
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = True
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    Height = 398
    Width = 777
    object cxGrid1: TcxGrid
      Left = 2
      Top = 21
      Width = 773
      Height = 375
      Align = alClient
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = RecommendDS
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          Caption = #3621#3635#3604#3633#3610
          OnGetDisplayText = cxGrid1DBTableView1Column1GetDisplayText
          Width = 50
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          Caption = #3648#3621#3639#3629#3585
          DataBinding.FieldName = 'chk'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'Y'
          Properties.ValueUnchecked = 'N'
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 50
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = #3588#3635#3649#3609#3632#3609#3635
          DataBinding.FieldName = 'ckup_recommend_name'
          Width = 650
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
  object RecommendCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 400
    Top = 248
  end
  object RecommendDS: TDataSource
    DataSet = RecommendCDS
    Left = 472
    Top = 248
  end
end
