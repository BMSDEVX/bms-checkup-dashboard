object HOSxPCheckupDocumentPrintForm: THOSxPCheckupDocumentPrintForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupDocumentPrintForm'
  ClientHeight = 493
  ClientWidth = 509
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 509
    Height = 40
    Align = alTop
    Caption = #3614#3636#3617#3614#3660#3648#3629#3585#3626#3634#3619
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
    object cxLabel2: TcxLabel
      Left = 112
      Top = 5
      Caption = '...'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clYellow
      Style.Font.Height = -21
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object ModuleCombobox: TcxComboBox
      Left = 160
      Top = 6
      TabOrder = 1
      Text = 'Module Report Form'
      Width = 297
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 452
    Width = 509
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      509
      41)
    object cxButton1: TcxButton
      Left = 422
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
      Left = 341
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3614#3636#3617#3614#3660
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton2Click
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3648#3629#3585#3626#3634#3619' 1'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 2
    Height = 99
    Width = 509
    object PrintCombo1: TcxComboBox
      Left = 76
      Top = 55
      TabOrder = 0
      Text = ' -- '#3648#3621#3639#3629#3585' Printer --'
      Width = 413
    end
    object cxLabel15: TcxLabel
      Left = 15
      Top = 56
      Caption = #3648#3588#3619#3639#3656#3629#3591#3614#3636#3617#3614#3660
      Transparent = True
    end
    object checkPrint1: TcxCheckBox
      Left = 15
      Top = 24
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 2
      Transparent = True
    end
  end
  object cxGroupBox2: TcxGroupBox
    Left = 0
    Top = 347
    Align = alClient
    Caption = #3648#3629#3585#3626#3634#3619' 4'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 3
    Height = 105
    Width = 509
    object PrintCombo4: TcxComboBox
      Left = 76
      Top = 56
      TabOrder = 0
      Text = ' -- '#3648#3621#3639#3629#3585' Printer --'
      Width = 413
    end
    object cxLabel3: TcxLabel
      Left = 15
      Top = 57
      Caption = #3648#3588#3619#3639#3656#3629#3591#3614#3636#3617#3614#3660
      Transparent = True
    end
    object checkPrint4: TcxCheckBox
      Left = 15
      Top = 24
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 2
      Transparent = True
    end
    object FormCombo4: TcxComboBox
      Left = 126
      Top = 24
      Properties.OnInitPopup = FormCombo4PropertiesInitPopup
      TabOrder = 3
      Text = ' -- '#3648#3621#3639#3629#3585#3649#3610#3610' Form --'
      Width = 363
    end
    object cxLabel6: TcxLabel
      Left = 67
      Top = 25
      Caption = #3649#3610#3610' Form'
      Transparent = True
    end
  end
  object cxGroupBox3: TcxGroupBox
    Left = 0
    Top = 139
    Align = alTop
    Caption = #3648#3629#3585#3626#3634#3619' 2'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 4
    Height = 104
    Width = 509
    object PrintCombo2: TcxComboBox
      Left = 76
      Top = 56
      TabOrder = 0
      Text = ' -- '#3648#3621#3639#3629#3585' Printer --'
      Width = 413
    end
    object cxLabel1: TcxLabel
      Left = 15
      Top = 57
      Caption = #3648#3588#3619#3639#3656#3629#3591#3614#3636#3617#3614#3660
      Transparent = True
    end
    object checkPrint2: TcxCheckBox
      Left = 15
      Top = 24
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 2
      Transparent = True
    end
    object FormCombo2: TcxComboBox
      Left = 126
      Top = 24
      Properties.OnInitPopup = FormCombo2PropertiesInitPopup
      TabOrder = 3
      Text = ' -- '#3648#3621#3639#3629#3585#3649#3610#3610' Form --'
      Width = 363
    end
    object cxLabel5: TcxLabel
      Left = 65
      Top = 25
      Caption = #3649#3610#3610' Form'
      Transparent = True
    end
  end
  object FormCombo1: TcxComboBox
    Left = 126
    Top = 71
    Properties.OnInitPopup = FormCombo1PropertiesInitPopup
    TabOrder = 5
    Text = ' -- '#3648#3621#3639#3629#3585#3649#3610#3610' Form --'
    Width = 363
  end
  object cxLabel4: TcxLabel
    Left = 65
    Top = 72
    Caption = #3649#3610#3610' Form'
    Transparent = True
  end
  object cxGroupBox4: TcxGroupBox
    Left = 0
    Top = 243
    Align = alTop
    Caption = #3648#3629#3585#3626#3634#3619' 3'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 7
    Height = 104
    Width = 509
    object PrintCombo3: TcxComboBox
      Left = 76
      Top = 56
      TabOrder = 0
      Text = ' -- '#3648#3621#3639#3629#3585' Printer --'
      Width = 413
    end
    object cxLabel7: TcxLabel
      Left = 15
      Top = 57
      Caption = #3648#3588#3619#3639#3656#3629#3591#3614#3636#3617#3614#3660
      Transparent = True
    end
    object checkPrint3: TcxCheckBox
      Left = 15
      Top = 24
      Caption = #3614#3636#3617#3614#3660
      TabOrder = 2
      Transparent = True
    end
    object FormCombo3: TcxComboBox
      Left = 126
      Top = 24
      Properties.OnInitPopup = FormCombo3PropertiesInitPopup
      TabOrder = 3
      Text = ' -- '#3648#3621#3639#3629#3585#3649#3610#3610' Form --'
      Width = 363
    end
    object cxLabel8: TcxLabel
      Left = 65
      Top = 25
      Caption = #3649#3610#3610' Form'
      Transparent = True
    end
  end
end
