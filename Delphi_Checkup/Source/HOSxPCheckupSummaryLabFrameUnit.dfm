object HOSxPCheckupSummaryLabFrame: THOSxPCheckupSummaryLabFrame
  Left = 0
  Top = 0
  Width = 1000
  Height = 588
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 0
    Align = alClient
    Caption = #3626#3619#3640#3611#3612#3621' Lab '#3648#3614#3636#3656#3617#3648#3605#3636#3617
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'MS Sans Serif'
    Style.Font.Style = []
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'UserSkin'
    Style.IsFontAssigned = True
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
    TabOrder = 0
    Height = 588
    Width = 1000
    object cxGroupBox2: TcxGroupBox
      Left = 670
      Top = 18
      Align = alClient
      Caption = #3619#3634#3618#3585#3634#3619' Lab Group'
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = 'UserSkin'
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
      TabOrder = 0
      Height = 561
      Width = 327
      object cxGrid1: TcxGrid
        Left = 3
        Top = 18
        Width = 321
        Height = 534
        Align = alClient
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = LabGroupListDS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = #3621#3635#3604#3633#3610
            OnGetDisplayText = cxGrid1DBTableView1Column1GetDisplayText
            Width = 50
          end
          object cxGrid1DBTableView1Column7: TcxGridDBColumn
            Caption = #3612#3636#3604#3611#3585#3605#3636
            DataBinding.FieldName = 'abnormal_result'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = cxImageList1
            Properties.IncrementalFiltering = True
            Properties.Items = <
              item
                Description = 'N'
                ImageIndex = 0
                Value = 'N'
              end
              item
                Description = 'null'
                ImageIndex = 0
              end
              item
                Description = 'Y'
                ImageIndex = 1
                Value = 'Y'
              end>
            Properties.ShowDescriptions = False
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = #3594#3639#3656#3629#3585#3621#3640#3656#3617
            DataBinding.FieldName = 'lab_type_name'
            Width = 120
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3594#3639#3656#3629#3619#3634#3618#3585#3634#3619
            DataBinding.FieldName = 'lab_items_name'
            Width = 200
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3612#3621
            DataBinding.FieldName = 'lab_order_result'
            Width = 100
          end
          object cxGrid1DBTableView1Column5: TcxGridDBColumn
            Caption = #3588#3656#3634#3611#3585#3605#3636
            DataBinding.FieldName = 'lab_items_normal_value'
            Width = 100
          end
          object cxGrid1DBTableView1Column6: TcxGridDBColumn
            Caption = #3627#3609#3656#3623#3618
            DataBinding.FieldName = 'lab_items_unit'
            Width = 90
          end
        end
        object cxGrid1DBCardView1: TcxGridDBCardView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.CardIndent = 7
          object cxGrid1DBCardView1Row1: TcxGridDBCardViewRow
            Position.BeginsLayer = True
          end
          object cxGrid1DBCardView1Row2: TcxGridDBCardViewRow
            Position.BeginsLayer = True
          end
          object cxGrid1DBCardView1Row3: TcxGridDBCardViewRow
            Position.BeginsLayer = True
          end
          object cxGrid1DBCardView1Row4: TcxGridDBCardViewRow
            Position.BeginsLayer = True
          end
          object cxGrid1DBCardView1Row5: TcxGridDBCardViewRow
            Position.BeginsLayer = True
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object Panel1: TPanel
      Left = 3
      Top = 18
      Width = 662
      Height = 561
      Align = alLeft
      TabOrder = 1
      object cxGroupBox4: TcxGroupBox
        Left = 1
        Top = 1
        Align = alTop
        Caption = #3626#3619#3640#3611#3612#3621#3648#3614#3636#3656#3617#3648#3605#3636#3617' Lab Group'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 0
        Height = 180
        Width = 660
        object cxGrid3: TcxGrid
          Left = 3
          Top = 18
          Width = 654
          Height = 153
          Align = alClient
          TabOrder = 0
          object cxGrid3DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnFocusedRecordChanged = cxGrid3DBTableView1FocusedRecordChanged
            DataController.DataSource = LabGroupDS
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsView.GroupByBox = False
            object cxGrid3DBTableView1Column1: TcxGridDBColumn
              Caption = #3621#3635#3604#3633#3610
              OnGetDisplayText = cxGrid3DBTableView1Column1GetDisplayText
              Options.Editing = False
              Options.Focusing = False
              Width = 50
            end
            object cxGrid3DBTableView1Column2: TcxGridDBColumn
              Caption = #3594#3639#3656#3629#3619#3634#3618#3585#3634#3619
              DataBinding.FieldName = 'lab_name'
              Options.Editing = False
              Options.Focusing = False
              Width = 250
            end
            object cxGrid3DBTableView1Column3: TcxGridDBColumn
              Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
              DataBinding.FieldName = 'ckup_sum_lab_result_type_id'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
              Properties.KeyFieldNames = 'ckup_sum_lab_result_type_id'
              Properties.ListColumns = <
                item
                  FieldName = 'ckup_sum_lab_result_type_name'
                end>
              Properties.ListSource = LabResultTypeDS
              Width = 150
            end
            object cxGrid3DBTableView1Column4: TcxGridDBColumn
              Caption = #3627#3617#3634#3618#3648#3627#3605#3640
              DataBinding.FieldName = 'lab_result_note'
              Width = 150
            end
          end
          object cxGrid3Level1: TcxGridLevel
            GridView = cxGrid3DBTableView1
          end
        end
      end
      object cxGroupBox3: TcxGroupBox
        Left = 1
        Top = 186
        Align = alClient
        Caption = #3626#3619#3640#3611#3612#3621#3648#3614#3636#3656#3617#3648#3605#3636#3617' Lab Items'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 1
        Height = 374
        Width = 660
        object cxgrid2: TcxGrid
          Left = 3
          Top = 18
          Width = 654
          Height = 347
          Align = alClient
          TabOrder = 0
          object cxGridDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = LabItemsDS
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FixedGroups = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsView.GroupByBox = False
            object cxGridDBColumn1: TcxGridDBColumn
              Caption = #3621#3635#3604#3633#3610
              OnGetDisplayText = cxGrid1DBTableView1Column1GetDisplayText
              Options.Editing = False
              Options.Focusing = False
              Width = 50
            end
            object cxGridDBColumn3: TcxGridDBColumn
              Caption = #3594#3639#3656#3629#3619#3634#3618#3585#3634#3619
              DataBinding.FieldName = 'lab_items_name'
              Options.Editing = False
              Options.Focusing = False
              Width = 200
            end
            object cxGridDBColumn4: TcxGridDBColumn
              Caption = #3612#3621
              DataBinding.FieldName = 'lab_order_result'
              Options.Editing = False
              Options.Focusing = False
              Width = 100
            end
            object cxGridDBColumn5: TcxGridDBColumn
              Caption = #3588#3656#3634#3611#3585#3605#3636
              DataBinding.FieldName = 'lab_items_normal_value'
              Options.Editing = False
              Options.Focusing = False
              Width = 100
            end
            object cxGridDBColumn6: TcxGridDBColumn
              Caption = #3627#3609#3656#3623#3618
              DataBinding.FieldName = 'lab_items_unit'
              Options.Editing = False
              Options.Focusing = False
              Width = 80
            end
            object cxGridDBColumn7: TcxGridDBColumn
              Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592
              DataBinding.FieldName = 'ckup_sum_lab_result_type_id'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
              Properties.KeyFieldNames = 'ckup_sum_lab_result_type_id'
              Properties.ListColumns = <
                item
                  FieldName = 'ckup_sum_lab_result_type_name'
                end>
              Properties.ListSource = LabResultTypeDS
              Width = 100
            end
            object cxGridDBTableView1Column1: TcxGridDBColumn
              Caption = #3627#3617#3634#3618#3648#3627#3605#3640
              DataBinding.FieldName = 'lab_result_note'
              Width = 150
            end
          end
          object cxGridDBCardView1: TcxGridDBCardView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsView.CardIndent = 7
            object cxGridDBCardViewRow1: TcxGridDBCardViewRow
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow2: TcxGridDBCardViewRow
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow3: TcxGridDBCardViewRow
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow4: TcxGridDBCardViewRow
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow5: TcxGridDBCardViewRow
              Position.BeginsLayer = True
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
      object cxSplitter2: TcxSplitter
        Left = 1
        Top = 181
        Width = 660
        Height = 5
        AlignSplitter = salTop
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 665
      Top = 18
      Width = 5
      Height = 561
    end
  end
  object LabItemsCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 208
    Top = 264
  end
  object LabItemsDS: TDataSource
    DataSet = LabItemsCDS
    Left = 264
    Top = 264
  end
  object LabGroupCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 224
    Top = 64
  end
  object LabGroupDS: TDataSource
    DataSet = LabGroupCDS
    Left = 288
    Top = 64
  end
  object SummaryCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 456
    Top = 272
  end
  object SummaryDS: TDataSource
    DataSet = SummaryCDS
    Left = 520
    Top = 272
  end
  object LabGroupListCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 752
    Top = 104
  end
  object LabGroupListDS: TDataSource
    DataSet = LabGroupListCDS
    Left = 816
    Top = 104
  end
  object LabResultTypeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 736
    Top = 376
  end
  object LabResultTypeDS: TDataSource
    DataSet = LabResultTypeCDS
    Left = 808
    Top = 376
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 18874704
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          61000003194944415478DA5D935B4814611886DF7F76760E7B70D74C33B3560D
          EC40C4905051D085A049171DAC2844D80B0F0515D14D4474B809BAAD08CC4CE8
          26900E5694279204E9A62C90A848C352C956D16AD75D7766767666FA762CCB06
          867FFEE17B9FEFCCF0DF73F945B552E02F3DB2DCB7BADCEB0E8632FFE68CE8D8
          64E2F3F3C9C448F3E9ED7707FFB5677F3ECEF46E93733C85572B4AEAEB784EE0
          E2A919C0CE583032E2E01773904AAB56EF97D6D698367DF252799FBA0038D6B9
          465EE62BE9DEBC62F70ED58843E67D105C1EF09CDB31B1EC3452A60A3D9D84C8
          7BF072E271FFF7E4D7AA2B556F550770BC6BED4D25BFA22123F0B88304F01340
          5E0098043008A0A513481AB3302C1D8393CF5AAE55BD6F64E147B94A71B6F226
          28E5715E2148808003C878A2549CF44CCB804E8099E4047E6A539078095175CA
          1A8DBE2D63754F0A9A5605D71F95F92CCC03B2E076898EF70C80E744B8980B91
          F81894BC5D28C9DE885B83A728A218C6631F6EB0C68E95434BBD2B4B25F29829
          18EFE2E7BDD3C991D0E9829EC4CED00928CBCA9DFB9D7717F1F1471FA613E3C3
          ACA1A350F389019163320EADBB84B83E83DE6FD7E19524308E41D30DEC0D5DC0
          A6FC0A47FC3AD283B6A1B3D4171B31754667E1274B3459F0885B0B6A11DE70D9
          317A15E944DBE8290A88A1A6E81ACAF22B7F8BBB717BE8185C5458DBB429B239
          9DD53C928744492CF5F07938B7A507F9BEA2DF90A794BB9BC43B9DFB40A40B2D
          9FC294960D3B4DAD35014D5587D9C176BE49905C4799CB869F2FC485CDBD0429
          5E349D03939D681A3948354A939803E8B54D0E5A327583EDBFCF145EC41B2A3A
          C7093602EE10CE2B7D0B9081A94EB444AA61311D268D8DA9C381580667A554B3
          CC19A4FD0F7153F0A281DA0BB70FC84208B5CB9B316B4CA33D5D0F26E830E680
          5402309234173A436A0E2DF7F7D88DF3800790A9F5DD720E76887E400C007407
          2F031C4F116B248E037A6CFE547FA2DF4CA1EAC13EA80BCB74E0310DA088ABBE
          02D47973C1095904A088320B9501E8B340721A56228256129FBCB71B7F97E9DF
          E7700F14C18F235236CA451F9C75D6E318D3A2784E2934B75562D13AFF02E2DB
          33814961788F0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000022B4944415478DAA5935D48145114C7FF77EE8CB35FADED22CA4A1FCB
          624298203E68149B5A444168111119220412BDE46BAFF5D47BBE441414881141
          98D0433EB86B14B18805B1B0B9F4E14362932123B83B3BBB73EFEDCE480B526D
          1B1D381CB8F79EDFF99F3F5C82FF0C52EB92BF0A24C06DA124D9E77F06386925
          81C8D58C30B382227550E9E39FEA063CBD0972AADB7F5B699BBA2C2A9B10CB63
          775EE6ED2BFDE3107501F8BC72806B431916190D0856025DBF57942A7A95233C
          FB5740EA16946447705289DD18365642E08E85586C15FCFBC4C377CBD648F718
          784D809CDEC3D4632FD4E8217DF50387704A684D9870CC3736C5DBA4F462E18F
          80C5BB503BF7EC78A2EEBA38480883B12487C9155ADA4DB8AB38C6EB998F6BD6
          D9FD2360BF05B09432E0685DB30D2D6D2A08C77ADEF58C23DA6E01C246D9F8EA
          A8E5A5E3F4284FFF02C84D428B87FDCFF5786580680E4029CC5C50DACE10E92C
          C0F55FB006D8393267D8F6C9F87954B6019C5932E8E8E1697DEF8602551EC874
          8A0444561A10F0AC93C24BF99D5C2D6D0C6927C4B32A60F9317C4DAC713E70B8
          D8437409D6E0E5976B5128418ED6EB26BC791577131F0A733463850B7DCDA761
          7B80F28C728135364DF9F67D235EB3AB8002D6A22E4102FE8EB294832AC47ADF
          2CA8B536AC9F118F3C80351D79A077854609DDF41A3D5D3F97DBF2D193EFA5E3
          7A1141296BDC0F9C2B5CF29EF134EDB55602E3CC2C6B62AB59549BC536BB855B
          69482BFB775B13B49F2DD4FC8DF5C40F32C1E611270328640000000049454E44
          AE426082}
      end>
  end
end
