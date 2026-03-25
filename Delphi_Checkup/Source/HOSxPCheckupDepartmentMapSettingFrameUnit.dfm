object HOSxPCheckupDepartmentMapSettingFrame: THOSxPCheckupDepartmentMapSettingFrame
  Left = 0
  Top = 0
  Width = 966
  Height = 542
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object Panel1: TPanel
    Left = 0
    Top = 501
    Width = 966
    Height = 41
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      966
      41)
    object cxButton2: TcxButton
      Left = 792
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3610#3633#3609#3607#3638#3585
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton2Click
    end
    object cxButton1: TcxButton
      Left = 12
      Top = 8
      Width = 109
      Height = 25
      Caption = #3586#3657#3629#3617#3641#3621#3614#3639#3657#3609#3600#3634#3609
      OptionsImage.ImageIndex = 12
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton1Click
    end
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 40
    Align = alClient
    Caption = #3648#3594#3639#3656#3629#3617#3650#3618#3591' '#3627#3609#3657#3634#3592#3629#3605#3619#3623#3592' '#3649#3621#3632#3610#3619#3636#3585#3634#3619
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 1
    DesignSize = (
      966
      455)
    Height = 461
    Width = 966
    object cxVerticalGrid1: TcxVerticalGrid
      Left = 0
      Top = 24
      Width = 465
      Height = 341
      Align = alCustom
      Anchors = [akLeft, akTop, akBottom]
      OptionsView.RowHeaderWidth = 257
      TabOrder = 0
      Version = 1
      object cxVerticalGrid1CategoryRow2: TcxCategoryRow
        Properties.Caption = #3648#3594#3639#3656#3629#3617#3650#3618#3591#3627#3609#3657#3634#3592#3629#3605#3619#3623#3592
        ID = 0
        ParentID = -1
        Index = 0
        Version = 1
      end
      object EyeVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3605#3634
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 1
        ParentID = -1
        Index = 1
        Version = 1
      end
      object ThootVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3594#3656#3629#3591#3611#3634#3585
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 2
        ParentID = -1
        Index = 2
        Version = 1
      end
      object EarVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3585#3634#3619#3652#3604#3657#3618#3636#3609
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 3
        ParentID = -1
        Index = 3
        Version = 1
      end
      object ScreenVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3588#3633#3604#3585#3619#3629#3591
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 4
        ParentID = -1
        Index = 4
        Version = 1
      end
      object LungVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3588#3623#3634#3617#3592#3640#3611#3629#3604
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 5
        ParentID = -1
        Index = 5
        Version = 1
      end
      object LeadVertical: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3626#3634#3619#3605#3632#3585#3633#3656#3623
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'ckup_service_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'ckup_service_name'
          end>
        Properties.EditProperties.ListSource = ServiceDS
        Properties.Value = Null
        ID = 6
        ParentID = -1
        Index = 6
        Version = 1
      end
      object UseSpecializeOther: TcxEditorRow
        Properties.Caption = #3627#3609#3657#3634#3592#3629#3605#3619#3623#3592#3648#3593#3614#3634#3632#3604#3657#3634#3609#3629#3639#3656#3609#3654
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.DisplayChecked = 'true'
        Properties.EditProperties.DisplayUnchecked = 'false'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 7
        ParentID = -1
        Index = 7
        Version = 1
      end
      object OpenServiceVertical: TcxEditorRow
        Properties.Caption = #3649#3626#3604#3591#3610#3619#3636#3585#3634#3619#3605#3619#3623#3592#3607#3640#3585#3627#3657#3629#3591#3605#3619#3623#3592
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.Alignment = taLeftJustify
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 8
        ParentID = -1
        Index = 8
        Version = 1
      end
      object cxVerticalGrid1CategoryRow1: TcxCategoryRow
        Properties.Caption = 'Options'
        ID = 9
        ParentID = -1
        Index = 9
        Version = 1
      end
      object PositionSTDIDVertical: TcxEditorRow
        Properties.Caption = #3605#3633#3657#3591#3588#3656#3634' Doctor postion STD ID'
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'doctor_position_std_id'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'doctor_position_std_name'
          end>
        Properties.EditProperties.ListSource = BMSCheckupDM.PosSTDDS
        Properties.Value = Null
        ID = 10
        ParentID = -1
        Index = 10
        Version = 1
      end
      object FormListDoctorSTDVertica: TcxEditorRow
        Properties.Caption = #3594#3639#3656#3629' Form '#3649#3626#3604#3591' Doctor '#3605#3634#3617' STD ID'
        Properties.EditPropertiesClassName = 'TcxButtonEditProperties'
        Properties.EditProperties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.EditProperties.OnButtonClick = FormListDoctorSTDVerticaEditPropertiesButtonClick
        Properties.Value = Null
        ID = 11
        ParentID = -1
        Index = 11
        Version = 1
      end
      object CheckOrderLabVertical: TcxEditorRow
        Properties.Caption = #3605#3619#3623#3592' Order Lab '#3585#3656#3629#3609#3626#3633#3656#3591
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 12
        ParentID = -1
        Index = 12
        Version = 1
      end
      object CheckOrderXRayVertical: TcxEditorRow
        Properties.Caption = #3605#3619#3623#3592' Order XRay '#3585#3656#3629#3609#3626#3633#3656#3591
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 13
        ParentID = -1
        Index = 13
        Version = 1
      end
      object CutProiceVertical: TcxEditorRow
        Properties.Caption = #3621#3604#3619#3634#3588#3634#3648#3617#3639#3656#3629#3618#3585#3648#3621#3636#3585#3619#3634#3618#3585#3634#3619#3651#3609' package'
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 14
        ParentID = -1
        Index = 14
        Version = 1
      end
      object SplitFormLabVertical: TcxEditorRow
        Properties.Caption = #3649#3618#3585#3651#3610#3649#3621#3611#3605#3634#3617' Lab Items Group'
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        Visible = False
        ID = 15
        ParentID = -1
        Index = 15
        Version = 1
      end
      object UseOldVisitVertical: TcxEditorRow
        Properties.Caption = #3651#3594#3657' Visit '#3648#3585#3656#3634#3651#3609#3623#3633#3609
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 16
        ParentID = -1
        Index = 16
        Version = 1
      end
      object NewVisitWithPreDate: TcxEditorRow
        Properties.Caption = #3648#3611#3636#3604' Visit '#3605#3619#3591#3585#3633#3610#3623#3633#3609#3607#3637#3656#3648#3605#3619#3637#3618#3617#3605#3619#3623#3592
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 17
        ParentID = -1
        Index = 17
        Version = 1
      end
      object cxVerticalGrid1CategoryRow3: TcxCategoryRow
        Expanded = False
        Properties.Caption = 'Mobile Link HL7'
        ID = 18
        ParentID = -1
        Index = 18
        Version = 1
      end
      object MobileLinkActiveVertical: TcxEditorRow
        Properties.Caption = #3651#3594#3657#3591#3634#3609#3619#3632#3610#3610' '#3626#3656#3591#3629#3629#3585' HL7'
        Properties.EditPropertiesClassName = 'TcxCheckBoxProperties'
        Properties.EditProperties.NullStyle = nssUnchecked
        Properties.EditProperties.ValueChecked = 'Y'
        Properties.EditProperties.ValueUnchecked = 'N'
        Properties.Value = Null
        ID = 19
        ParentID = 18
        Index = 0
        Version = 1
      end
      object ReporterOptionVertical: TcxEditorRow
        Properties.Caption = #3605#3633#3657#3591#3588#3656#3634#3612#3641#3657#3619#3634#3618#3591#3634#3609#3612#3621
        Properties.EditPropertiesClassName = 'TcxRadioGroupProperties'
        Properties.EditProperties.DefaultValue = 'ReportCodeLink'
        Properties.EditProperties.Items = <
          item
            Caption = #3651#3594#3657#3594#3639#3656#3629#3612#3641#3657#3619#3634#3618#3591#3634#3609' '#3592#3634#3585#3652#3615#3621#3660' HL7'
            Value = 'ReportCodeLink'
          end
          item
            Caption = #3652#3617#3656#3651#3594#3657#3594#3639#3656#3629#3612#3641#3657#3619#3634#3618#3591#3634#3609
            Value = 'ReportNoName'
          end
          item
            Caption = #3651#3594#3657#3594#3639#3656#3629#3612#3641#3657#3619#3634#3618#3591#3634#3609#3612#3621#3607#3637#3656#3648#3621#3639#3629#3585
            Value = 'ReportReplace'
          end>
        Properties.Value = Null
        ID = 20
        ParentID = 18
        Index = 1
        Version = 1
      end
      object ReplaceReporterVertical: TcxEditorRow
        Properties.Caption = #3612#3641#3657#3619#3634#3618#3591#3634#3609#3612#3621#3607#3637#3656#3648#3621#3639#3629#3585
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'code'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'name'
          end>
        Properties.EditProperties.ListSource = BMSCheckupDM.DoctorDS
        Properties.Value = Null
        ID = 21
        ParentID = 20
        Index = 0
        Version = 1
      end
      object ReplaceApproversVerticalGrid: TcxEditorRow
        Properties.Caption = #3612#3641#3657#3618#3639#3609#3618#3633#3609#3612#3621#3607#3637#3656#3648#3621#3639#3629#3585
        Properties.EditPropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.EditProperties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.EditProperties.KeyFieldNames = 'code'
        Properties.EditProperties.ListColumns = <
          item
            FieldName = 'name'
          end>
        Properties.EditProperties.ListSource = BMSCheckupDM.DoctorDS
        Properties.Value = Null
        ID = 22
        ParentID = 20
        Index = 1
        Version = 1
      end
      object cxVerticalGrid1CategoryRow4: TcxCategoryRow
        Properties.Caption = 'Digital Certificate'
        ID = 23
        ParentID = -1
        Index = 19
        Version = 1
      end
      object cxVerticalGrid1EditorRow1: TcxEditorRow
        Properties.Caption = #3649#3610#3610#3615#3629#3619#3660#3617#3626#3635#3627#3619#3633#3610#3629#3629#3585#3648#3629#3585#3626#3634#3619#3619#3633#3610#3619#3629#3591' Digital'
        Properties.Value = Null
        ID = 24
        ParentID = -1
        Index = 20
        Version = 1
      end
    end
    object cxGroupBox2: TcxGroupBox
      Left = 552
      Top = 24
      Caption = 'Test DoctorEarScreenEntryForm'
      TabOrder = 1
      Visible = False
      Height = 121
      Width = 337
      object cxLabel1: TcxLabel
        Left = 24
        Top = 49
        Caption = 'VN test'
        Visible = False
      end
      object cxButton3: TcxButton
        Left = 240
        Top = 48
        Width = 75
        Height = 25
        Caption = #3605#3585#3621#3591
        Enabled = False
        TabOrder = 1
        OnClick = cxButton3Click
      end
      object cxTextEdit1: TcxTextEdit
        Left = 77
        Top = 48
        Enabled = False
        TabOrder = 2
        Width = 157
      end
    end
    object UseDoctorHPICheckbox: TcxCheckBox
      Left = 12
      Top = 415
      Anchors = [akLeft, akBottom]
      Caption = #3648#3611#3636#3604#3651#3594#3657#3619#3632#3610#3610#3595#3633#3585#3611#3619#3632#3623#3633#3605#3636#3604#3657#3623#3618' HPI '#3627#3657#3629#3591#3605#3619#3623#3592#3649#3614#3607#3618#3660
      Properties.ValueChecked = 'Y'
      Properties.ValueUnchecked = 'N'
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
    end
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 966
    Height = 40
    Align = alTop
    Caption = 'Setting Options'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    ImageIndex = 0
  end
  object SysVarCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 488
    Top = 104
  end
  object SysDS: TDataSource
    DataSet = SysVarCDS
    Left = 440
    Top = 96
  end
  object ServiceCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 464
    Top = 192
  end
  object ServiceDS: TDataSource
    DataSet = ServiceCDS
    Left = 520
    Top = 208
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
      4A0076004E0061007600500061006E0065006C00480065006100640065007200
      310001005000610063006B006100670065002000150E230E270E080E2A0E380E
      020E200E320E1E0E01000D000A0063007800470072006F007500700042006F00
      780031000100230E320E220E250E300E400E2D0E350E220E140E410E1E0E470E
      040E400E010E080E01000D000A00630078004C006100620065006C0031000100
      270E310E190E170E350E480E01000D000A00630078004C006100620065006C00
      320001005000610063006B0061006700650001000D000A00630078004C006100
      620065006C00330001001B0E350E01000D000A00630078004C00610062006500
      6C0034000100230E320E040E320E01000D000A00630078004C00610062006500
      6C00350001002A0E480E270E190E250E140E01000D000A00630078004C006100
      620065006C0036000100250001000D000A00630078004C006100620065006C00
      37000100230E320E040E320E230E320E220E010E320E230E230E270E210E0100
      0D000A00630078004400420043006800650063006B0042006F00780031000100
      220E010E400E250E340E010E010E320E230E430E0A0E490E01000D000A006300
      78004C006100620065006C003800010049006E0063006F006D00650001000D00
      0A006300780042007500740074006F006E0034000100400E250E370E2D0E010E
      230E320E220E010E320E230E01000D000A006300780044004200430068006500
      63006B0042006F00780032000100410E220E010E430E1A0E20004C0061006200
      2000150E320E210E2B0E490E2D0E070E150E230E270E080E01000D000A006300
      7800470072006F007500700042006F00780032000100230E320E220E010E320E
      230E1A0E230E340E010E320E230E01000D000A00630078004700720069006400
      3100440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0031000100250E330E140E310E1A0E01000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E00330001001A0E230E340E010E320E230E150E230E
      270E080E01000D000A0063007800470072006F007500700042006F0078003300
      0100230E320E220E010E320E230E150E230E270E080E01000D000A0063007800
      47007200690064003300440042005400610062006C0065005600690065007700
      310043006F006C0075006D006E0031000100250E330E140E310E1A0E01000D00
      0A006300780047007200690064003300440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0032000100230E320E220E010E
      320E230E150E230E270E080E01000D000A0055007300650044006F0063007400
      6F00720048005000490043006800650063006B0062006F0078000100170E310E
      490E070E2B0E210E140E01000D000A0063007800470072006900640032004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0031000100250E330E140E310E1A0E01000D000A0063007800470072006900
      64003200440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E00320001002B0E490E2D0E070E150E230E270E080E01000D00
      0A004E0031000100250E1A0E230E320E220E010E320E230E01000D000A004E00
      32000100250E1A0E230E320E220E010E320E230E01000D000A00630078004200
      7500740074006F006E00350001004C006F00670001000D000A00730074004800
      69006E00740073005F0055006E00690063006F00640065000D000A0073007400
      44006900730070006C00610079004C006100620065006C0073005F0055006E00
      690063006F00640065000D000A007300740046006F006E00740073005F005500
      6E00690063006F00640065000D000A00540048004F0053007800500043006800
      650063006B0055007000500072006F006700720061006D0045006E0074007200
      790046006F0072006D0001004D0053002000530061006E007300200053006500
      72006900660001000D000A004A0076004E0061007600500061006E0065006C00
      480065006100640065007200310001004D0053002000530061006E0073002000
      5300650072006900660001000D000A00730074004D0075006C00740069004C00
      69006E00650073005F0055006E00690063006F00640065000D000A0073007400
      44006C0067007300430061007000740069006F006E0073005F0055006E006900
      63006F00640065000D000A005700610072006E0069006E006700010057006100
      72006E0069006E00670001000D000A004500720072006F007200010045007200
      72006F00720001000D000A0049006E0066006F0072006D006100740069006F00
      6E00010049006E0066006F0072006D006100740069006F006E0001000D000A00
      43006F006E006600690072006D00010043006F006E006600690072006D000100
      0D000A005900650073000100260059006500730001000D000A004E006F000100
      26004E006F0001000D000A004F004B0001004F004B0001000D000A0043006100
      6E00630065006C000100430061006E00630065006C0001000D000A0041006200
      6F007200740001002600410062006F007200740001000D000A00520065007400
      72007900010026005200650074007200790001000D000A00490067006E006F00
      7200650001002600490067006E006F007200650001000D000A0041006C006C00
      0100260041006C006C0001000D000A004E006F00200054006F00200041006C00
      6C0001004E0026006F00200074006F00200041006C006C0001000D000A005900
      65007300200054006F00200041006C006C000100590065007300200074006F00
      2000260041006C006C0001000D000A00480065006C0070000100260048006500
      6C00700001000D000A007300740053007400720069006E00670073005F005500
      6E00690063006F00640065000D000A00730074004F0074006800650072005300
      7400720069006E00670073005F0055006E00690063006F00640065000D000A00
      630078004400420043006800650063006B0042006F00780031002E0050007200
      6F0070006500720074006900650073002E0044006900730070006C0061007900
      43006800650063006B00650064000100540072007500650001000D000A006300
      78004400420043006800650063006B0042006F00780031002E00500072006F00
      70006500720074006900650073002E0044006900730070006C00610079005500
      6E0063006800650063006B00650064000100460061006C007300650001000D00
      0A0063007800440042004C006F006F006B007500700043006F006D0062006F00
      42006F00780033002E00500072006F0070006500720074006900650073002E00
      4B00650079004600690065006C0064004E0061006D0065007300010069006E00
      63006F006D00650001000D000A0063007800440042004C006F006F006B007500
      700043006F006D0062006F0042006F00780033002E00500072006F0070006500
      720074006900650073002E004C006900730074004600690065006C0064004E00
      61006D006500730001006E0061006D00650001000D000A006300780044004200
      43006800650063006B0042006F00780032002E00500072006F00700065007200
      74006900650073002E0044006900730070006C00610079004300680065006300
      6B00650064000100540072007500650001000D000A0063007800440042004300
      6800650063006B0042006F00780032002E00500072006F007000650072007400
      6900650073002E0044006900730070006C006100790055006E00630068006500
      63006B00650064000100460061006C007300650001000D000A00630078004700
      7200690064003100440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0033002E00500072006F0070006500720074006900
      650073002E004B00650079004600690065006C0064004E0061006D0065007300
      010063006B00750070005F0073006500720076006900630065005F0069006400
      01000D000A006300780047007200690064003100440042005400610062006C00
      65005600690065007700310043006F006C0075006D006E0033002E0050007200
      6F0070006500720074006900650073002E004C00690073007400460069006500
      6C0064004E0061006D0065007300010063006B00750070005F00730065007200
      76006900630065005F006E0061006D00650001000D000A006300780047007200
      690064003100440042005400610062006C006500560069006500770031004300
      6F006C0075006D006E0033002E00500072006F00700065007200740069006500
      730043006C006100730073004E0061006D00650001005400630078004C006F00
      6F006B007500700043006F006D0062006F0042006F007800500072006F007000
      65007200740069006500730001000D000A006300780047007200690064003300
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0032002E00500072006F0070006500720074006900650073002E004B00
      650079004600690065006C0064004E0061006D00650073000100690063006F00
      6400650001000D000A0063007800470072006900640033004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0032002E00
      500072006F0070006500720074006900650073002E004C006900730074004600
      690065006C0064004E0061006D006500730001006E0061006D00650001000D00
      0A006300780047007200690064003300440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0032002E00500072006F007000
      65007200740069006500730043006C006100730073004E0061006D0065000100
      5400630078004C006F006F006B007500700043006F006D0062006F0042006F00
      7800500072006F00700065007200740069006500730001000D000A0055007300
      650044006F00630074006F00720048005000490043006800650063006B006200
      6F0078002E00500072006F0070006500720074006900650073002E0044006900
      730070006C006100790043006800650063006B00650064000100540072007500
      650001000D000A0055007300650044006F00630074006F007200480050004900
      43006800650063006B0062006F0078002E00500072006F007000650072007400
      6900650073002E0044006900730070006C006100790055006E00630068006500
      63006B00650064000100460061006C007300650001000D000A00630078004700
      7200690064003200440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032002E00500072006F0070006500720074006900
      650073002E004B00650079004600690065006C0064004E0061006D0065007300
      010064006500700063006F006400650001000D000A0063007800470072006900
      64003200440042005400610062006C0065005600690065007700310043006F00
      6C0075006D006E0032002E00500072006F007000650072007400690065007300
      2E004C006900730074004600690065006C0064004E0061006D00650073000100
      6400650070006100720074006D0065006E00740001000D000A00630078004700
      7200690064003200440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032002E00500072006F0070006500720074006900
      6500730043006C006100730073004E0061006D00650001005400630078004C00
      6F006F006B007500700043006F006D0062006F0042006F007800500072006F00
      700065007200740069006500730001000D000A004A0076005200650071007500
      69007200650064004600690065006C006400560061006C006900640061007400
      6F00720031002E004500720072006F0072004D00650073007300610067006500
      0100220E310E070E440E210E480E010E230E2D0E010E0A0E370E480E2D0E410E
      1E0E470E040E400E010E080E01000D000A004A00760052006500710075006900
      7200650064004600690065006C006400560061006C0069006400610074006F00
      720032002E004500720072006F0072004D006500730073006100670065000100
      220E310E070E440E210E480E010E230E2D0E010E230E320E040E320E01000D00
      0A00730074004C006F00630061006C00650073005F0055006E00690063006F00
      640065000D000A007300740043006F006C006C0065006300740069006F006E00
      73005F0055006E00690063006F00640065000D000A0063007800440042004C00
      6F006F006B007500700043006F006D0062006F0042006F00780033002E005000
      72006F0070006500720074006900650073002E004C0069007300740043006F00
      6C0075006D006E0073005B0030005D002E00430061007000740069006F006E00
      01006E0061006D00650001000D000A0063007800470072006900640031004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0033002E00500072006F0070006500720074006900650073002E004C006900
      7300740043006F006C0075006D006E0073005B0030005D002E00430061007000
      740069006F006E00010063006B00750070005F00730065007200760069006300
      65005F006E0061006D00650001000D000A006300780047007200690064003300
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0032002E00500072006F0070006500720074006900650073002E004C00
      69007300740043006F006C0075006D006E0073005B0030005D002E0043006100
      7000740069006F006E0001006E0061006D00650001000D000A00630078004700
      7200690064003200440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032002E00500072006F0070006500720074006900
      650073002E004C0069007300740043006F006C0075006D006E0073005B003000
      5D002E00430061007000740069006F006E000100640065007000610072007400
      6D0065006E00740001000D000A00730074004300680061007200530065007400
      73005F0055006E00690063006F00640065000D000A00540048004F0053007800
      500043006800650063006B0055007000500072006F006700720061006D004500
      6E0074007200790046006F0072006D000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004A0076004E0061007600
      500061006E0065006C0048006500610064006500720031000100440045004600
      410055004C0054005F00430048004100520053004500540001000D000A00}
  end
end
