object HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm: THOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupScreenOtherCheckTypeManagerMainEntryForm'
  ClientHeight = 138
  ClientWidth = 388
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  DesignSize = (
    388
    138)
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 388
    Height = 40
    Align = alTop
    Caption = #3619#3634#3618#3585#3634#3619#3588#3633#3604#3585#3619#3629#3591#3649#3610#3610#3648#3621#3639#3629#3585
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 97
    Width = 388
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    DesignSize = (
      388
      41)
    object cxButton1: TcxButton
      Left = 306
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
      Left = 225
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton2Click
    end
    object cxButton3: TcxButton
      Left = 8
      Top = 8
      Width = 75
      Height = 25
      Caption = #3621#3610
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      OnClick = cxButton3Click
    end
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 72
    Top = 56
    Anchors = [akLeft, akTop, akRight]
    DataBinding.DataField = 'ckup_scr_other_chk_type_name'
    DataBinding.DataSource = ServiceDS
    TabOrder = 2
    Width = 289
  end
  object label1: TcxLabel
    Left = 25
    Top = 57
    Caption = #3588#3633#3604#3585#3619#3629#3591
    Transparent = True
  end
  object serviceCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 296
    Top = 16
  end
  object ServiceDS: TDataSource
    DataSet = serviceCDS
    Left = 248
    Top = 16
  end
end
