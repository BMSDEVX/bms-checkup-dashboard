object HOSxPCheckupChoiceProgramGridFrame: THOSxPCheckupChoiceProgramGridFrame
  Left = 0
  Top = 0
  Width = 861
  Height = 435
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 0
    Align = alTop
    Caption = #3648#3621#3639#3629#3585' Package'
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 0
    Height = 81
    Width = 861
    object cxLabel1: TcxLabel
      Left = 24
      Top = 33
      Caption = #3588#3657#3609#3627#3634
      Transparent = True
    end
    object cxTextEdit1: TcxTextEdit
      Left = 64
      Top = 32
      TabOrder = 1
      OnKeyUp = cxTextEdit1KeyUp
      Width = 329
    end
    object cxButton1: TcxButton
      Left = 408
      Top = 32
      Width = 75
      Height = 25
      Caption = #3605#3585#3621#3591
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000000000011E1E1E2E3434
        34513E3E3E614747476E4B4B4B745252527F5152517F5152517F5252527F4B4B
        4B744747476F3F3F3F62353535521E1E1E2F0000000100000000171717232929
        2940313332504C625594549F71EB3FB06AFD34B164FE35B165FE44AE6EFC5894
        6FDC424F47793233335029292940171717230000000000000000000000000103
        0206206C409831B569FE31B669FF31B669FF31B669FF31B669FF31B669FF31B6
        69FF30AE64F416472B6400000000000000000000000000000000000100022081
        4CB12EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA6EFF2EBA
        6EFF2EBA6EFF2EB96EFE1451306F000000000000000000000000135433722CBE
        72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE72FF2CBE
        72FF2CBE72FF2CBE72FF2BBB70FB07211431000000000104030926B36DEC29C1
        77FF29C177FF29C177FF29C177FF74D6A6FF9CE2BFFF2BC277FF29C177FF29C1
        77FF29C177FF29C177FF29C177FF1C8652B1000000000A35214E27C57BFF27C5
        7BFF27C57BFF2DC77EFFA5E6C7FFFEFEFEFFFFFFFFFFAFE9CEFF2AC67CFF27C5
        7BFF27C57BFF27C57BFF27C57BFF26C179FA0107050E12643F7F25C97FFF25C9
        7FFF41D08FFFD2F3E4FFFFFFFFFFF8FDFBFFF7FDFAFFFFFFFFFFB6ECD3FF29CA
        81FF25C97FFF25C97FFF25C97FFF25C97FFF0724173A1571488C23CC82FF23CC
        82FF73DFB0FFFEFEFEFFE2F8EFFF4DD69AFF53D79DFFF0FBF7FFFFFFFFFFBCEF
        D8FF2ACD86FF23CC82FF23CC82FF25CD83FF082E1E471461407822CF86FF21CF
        85FF21CF85FF6DDFAFFF32D28FFF21CF85FF21CF85FF4CD89DFFEDFBF5FFFFFF
        FFFFC2F1DDFF2AD08AFF21CF85FF2BD28AFF06211533072C1D3F30D691FF20D1
        89FF20D189FF20D189FF20D189FF20D189FF20D189FF20D189FF45D99CFFE9FA
        F3FFF7FDFBFF49DA9FFF20D189FF2FCC8AF3010402070001010232BD83DC1ED4
        8BFF1ED48BFF1ED48BFF1ED48BFF1ED48BFF1ED48BFF1ED48BFF1ED48BFF3EDA
        9CFF54DEA7FF1ED48BFF24D58EFF21845B9A00000000000000000D422D503BDC
        9AFE1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD68EFF1DD6
        8EFF1DD68EFF1DD68EFF40D195EF03140D1B0000000000000000000000001C72
        50833FDF9FFF1BD890FF1BD890FF1BD890FF1BD890FF1BD890FF1BD890FF1BD8
        90FF1ED891FF48DB9FF70C3B2846000000000000000000000000000000000000
        000012563C6448D79CF03CE09FFF1CD992FF1BD992FF1BD992FF21DA94FF45E2
        A3FF40C18DD8082D1F3700000000000000000000000000000000000000000000
        000000000000020B0711135E426D359E74B03FB787CC3EB484C82E9169A20D48
        32550002020400000000000000000000000000000000}
      TabOrder = 2
      OnClick = cxButton1Click
    end
    object cxRadioGroup1: TcxRadioGroup
      Left = 489
      Top = 29
      Alignment = alCenterCenter
      Properties.Columns = 2
      Properties.Items = <
        item
          Caption = #3648#3621#3639#3629#3585#3651#3627#3617#3656
        end
        item
          Caption = #3623#3633#3609#3609#3637#3657'/'#3618#3633#3591#3607#3635#3652#3617#3656#3588#3619#3610
        end>
      Properties.OnChange = cxRadioGroup1PropertiesChange
      Style.BorderStyle = ebsNone
      TabOrder = 3
      Height = 31
      Width = 224
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 81
    Width = 861
    Height = 354
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = ChProgramDS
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
        Width = 42
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3594#3656#3623#3591#3648#3623#3621#3634
        DataBinding.FieldName = 'vstdate'
        OnGetDisplayText = cxGrid1DBTableView1Column5GetDisplayText
        Width = 45
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3639#3656#3629' Package'
        DataBinding.FieldName = 'ckup_prog_name'
        Width = 379
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = 'Icode'
        DataBinding.FieldName = 'ckup_prog_icode'
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = #3619#3634#3588#3634
        DataBinding.FieldName = 'ckup_prog_price'
        Width = 79
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object ChProgramCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 344
    Top = 176
  end
  object ChProgramDS: TDataSource
    DataSet = ChProgramCDS
    Left = 392
    Top = 160
  end
end
