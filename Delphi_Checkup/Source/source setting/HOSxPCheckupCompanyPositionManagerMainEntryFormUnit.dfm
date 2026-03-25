object HOSxPCheckupCompanyPositionManagerMainEntryForm: THOSxPCheckupCompanyPositionManagerMainEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupCompanyPositionManagerMainEntryForm'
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
    Caption = #3605#3635#3649#3627#3609#3656#3591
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
  object label1: TcxLabel
    Left = 23
    Top = 57
    Caption = #3594#3639#3656#3629#3605#3635#3649#3627#3609#3656#3591
    Transparent = True
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 85
    Top = 56
    Anchors = [akLeft, akTop, akRight]
    DataBinding.DataField = 'ckup_comp_position_name'
    DataBinding.DataSource = CompanyPositionDS
    TabOrder = 3
    Width = 276
  end
  object CompanyPositionCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 168
  end
  object CompanyPositionDS: TDataSource
    DataSet = CompanyPositionCDS
    Left = 264
  end
end
