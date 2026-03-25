object HOSxPCheckupSpecializedFrame: THOSxPCheckupSpecializedFrame
  Left = 0
  Top = 0
  Width = 1114
  Height = 488
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1114
    Height = 488
    Align = alClient
    TabOrder = 0
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 640
      Height = 486
      Align = alLeft
      Caption = 'Panel2'
      TabOrder = 0
      object cxGroupBox1: TcxGroupBox
        Left = 1
        Top = 1
        Align = alTop
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592#3588#3621#3639#3656#3609#3652#3615#3615#3657#3634#3627#3633#3623#3651#3592' (EKG)'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 0
        Height = 224
        Width = 638
        object Panel4: TPanel
          Left = 3
          Top = 18
          Width = 632
          Height = 35
          Align = alTop
          TabOrder = 0
          DesignSize = (
            632
            35)
          object cxLabel1: TcxLabel
            Left = 457
            Top = 7
            Anchors = [akRight, akBottom]
            Caption = #3612#3621
            Transparent = True
          end
          object cxDBLookupComboBox1: TcxDBLookupComboBox
            Left = 480
            Top = 6
            Anchors = [akRight, akBottom]
            DataBinding.DataField = 'ckup_specialize_ekg_result_id'
            DataBinding.DataSource = SpecializeDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_specialize_result_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_specialize_result_name'
              end>
            Properties.ListSource = SpecializeResultDS
            TabOrder = 1
            Width = 145
          end
          object cxLabel2: TcxLabel
            Left = 9
            Top = 9
            Caption = #3648#3614#3636#3656#3617#3648#3605#3636#3617
            Transparent = True
          end
        end
        object cxDBMemo1: TcxDBMemo
          Left = 3
          Top = 53
          Align = alClient
          DataBinding.DataField = 'ckup_specialize_ekg'
          DataBinding.DataSource = SpecializeDS
          TabOrder = 1
          Height = 162
          Width = 632
        end
      end
      object cxGroupBox2: TcxGroupBox
        Left = 1
        Top = 225
        Align = alClient
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592#3588#3623#3634#3617#3627#3609#3634#3649#3609#3656#3609#3586#3629#3591#3585#3619#3632#3604#3641#3585' (BMD)'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 1
        Height = 260
        Width = 638
        object Panel5: TPanel
          Left = 3
          Top = 18
          Width = 632
          Height = 35
          Align = alTop
          TabOrder = 0
          DesignSize = (
            632
            35)
          object cxLabel3: TcxLabel
            Left = 457
            Top = 7
            Anchors = [akRight, akBottom]
            Caption = #3612#3621
            Transparent = True
          end
          object cxDBLookupComboBox2: TcxDBLookupComboBox
            Left = 480
            Top = 5
            Anchors = [akRight, akBottom]
            DataBinding.DataField = 'ckup_specialize_bmd_result_id'
            DataBinding.DataSource = SpecializeDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_specialize_result_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_specialize_result_name'
              end>
            Properties.ListSource = SpecializeResult2DS
            TabOrder = 1
            Width = 145
          end
          object cxLabel4: TcxLabel
            Left = 9
            Top = 10
            Caption = #3648#3614#3636#3656#3617#3648#3605#3636#3617
            Transparent = True
          end
        end
        object cxDBMemo2: TcxDBMemo
          Left = 3
          Top = 53
          Align = alClient
          DataBinding.DataField = 'ckup_specialize_bmd'
          DataBinding.DataSource = SpecializeDS
          TabOrder = 1
          Height = 198
          Width = 632
        end
      end
    end
    object Panel3: TPanel
      Left = 649
      Top = 1
      Width = 464
      Height = 486
      Align = alClient
      TabOrder = 1
      object cxGroupBox3: TcxGroupBox
        Left = 1
        Top = 1
        Align = alTop
        Caption = #3612#3621#3585#3634#3619#3605#3619#3623#3592#3626#3617#3619#3619#3606#3616#3634#3614#3627#3633#3623#3651#3592#3604#3657#3623#3618#3585#3634#3619#3623#3636#3656#3591#3626#3634#3618#3614#3634#3609' (EST)'
        Style.LookAndFeel.NativeStyle = False
        Style.LookAndFeel.SkinName = 'UserSkin'
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
        TabOrder = 0
        Height = 224
        Width = 462
        object Panel6: TPanel
          Left = 3
          Top = 18
          Width = 456
          Height = 35
          Align = alTop
          TabOrder = 0
          DesignSize = (
            456
            35)
          object cxLabel5: TcxLabel
            Left = 281
            Top = 7
            Anchors = [akTop, akRight]
            Caption = #3612#3621
            Transparent = True
          end
          object cxDBLookupComboBox3: TcxDBLookupComboBox
            Left = 304
            Top = 5
            Anchors = [akTop, akRight]
            DataBinding.DataField = 'ckup_specialize_est_result_id'
            DataBinding.DataSource = SpecializeDS
            Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
            Properties.KeyFieldNames = 'ckup_specialize_result_id'
            Properties.ListColumns = <
              item
                FieldName = 'ckup_specialize_result_name'
              end>
            Properties.ListSource = SpecializeResult3DS
            TabOrder = 1
            Width = 145
          end
          object cxLabel6: TcxLabel
            Left = 9
            Top = 10
            Caption = #3648#3614#3636#3656#3617#3648#3605#3636#3617
            Transparent = True
          end
        end
        object cxDBMemo3: TcxDBMemo
          Left = 3
          Top = 53
          Align = alClient
          DataBinding.DataField = 'ckup_specialize_est'
          DataBinding.DataSource = SpecializeDS
          TabOrder = 1
          Height = 162
          Width = 456
        end
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 641
      Top = 1
      Width = 8
      Height = 486
    end
  end
  object SpecializeCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = SpecializeCDSBeforePost
    Left = 712
    Top = 272
  end
  object SpecializeDS: TDataSource
    DataSet = SpecializeCDS
    Left = 768
    Top = 280
  end
  object SpecializeResultCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 704
    Top = 352
  end
  object SpecializeResultDS: TDataSource
    DataSet = SpecializeResultCDS
    Left = 776
    Top = 352
  end
  object SpecializeResult3CDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 872
    Top = 344
  end
  object SpecializeResult3DS: TDataSource
    DataSet = SpecializeResult3CDS
    Left = 944
    Top = 352
  end
  object SpecializeResult2CDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 704
    Top = 424
  end
  object SpecializeResult2DS: TDataSource
    DataSet = SpecializeResult2CDS
    Left = 784
    Top = 432
  end
end
