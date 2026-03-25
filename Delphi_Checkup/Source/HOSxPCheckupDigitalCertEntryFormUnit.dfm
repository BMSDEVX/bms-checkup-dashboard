object HOSxPCheckupDigitalCertEntryForm: THOSxPCheckupDigitalCertEntryForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupDigitalCertEntryForm'
  ClientHeight = 711
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object PatientInformationDetailGroupBox: TcxGroupBox
    Left = 0
    Top = 40
    Align = alTop
    Caption = #3586#3657#3629#3617#3641#3621#3612#3641#3657#3611#3656#3623#3618
    Style.LookAndFeel.NativeStyle = False
    Style.LookAndFeel.SkinName = 'userskin'
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleDisabled.LookAndFeel.SkinName = 'userskin'
    TabOrder = 0
    Height = 228
    Width = 980
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 980
    Height = 40
    Align = alTop
    Caption = #3629#3629#3585#3651#3610#3619#3633#3610#3619#3629#3591#3612#3621#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614' Digital Certificate'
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
    Top = 670
    Width = 980
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      980
      41)
    object cxButton1: TcxButton
      Left = 892
      Top = 7
      Width = 77
      Height = 26
      Anchors = [akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton4: TcxButton
      Left = 797
      Top = 7
      Width = 89
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3610#3633#3609#3607#3638#3585
      Enabled = False
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 1
      OnClick = cxButton4Click
    end
    object cxButton3: TcxButton
      Left = 19
      Top = 6
      Width = 89
      Height = 25
      Caption = #3621#3610
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = BMSCheckupDM.cxImageList1
      TabOrder = 2
      Visible = False
    end
    object cxComboBox1: TcxComboBox
      Left = 320
      Top = 6
      Anchors = [akRight, akBottom]
      Properties.OnEditValueChanged = cxComboBox1PropertiesEditValueChanged
      TabOrder = 3
      Visible = False
      Width = 273
    end
    object PrintCheckBox: TcxCheckBox
      Left = 618
      Top = 11
      Anchors = [akRight, akBottom]
      Caption = #3614#3636#3617#3614#3660#3651#3610#3619#3633#3610#3619#3629#3591#3612#3621#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      OnClick = PrintCheckBoxClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 276
    Width = 980
    Height = 394
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 3
    object cxGroupBox1: TcxGroupBox
      Left = 1
      Top = 1
      Align = alLeft
      Caption = #3586#3657#3629#3617#3641#3621#3651#3610#3619#3633#3610#3619#3629#3591#3612#3621#3605#3619#3623#3592#3626#3640#3586#3616#3634#3614
      TabOrder = 0
      Height = 392
      Width = 416
      object cxDBCheckBox1: TcxCheckBox
        Left = 88
        Top = 77
        Caption = #3629#3629#3585#3651#3610#3619#3633#3610#3619#3629#3591#3649#3610#3610#3629#3636#3648#3621#3655#3585#3607#3619#3629#3609#3636#3585#3626#3660' (INET)'
        Style.TransparentBorder = False
        TabOrder = 0
        Transparent = True
      end
      object QRGenCheckbox: TcxCheckBox
        Left = 88
        Top = 103
        Caption = 'Generate QR Code '#3651#3609#3651#3610#3619#3633#3610#3619#3629#3591#3649#3610#3610#3629#3636#3648#3621#3655#3585#3607#3619#3629#3609#3636#3585#3626#3660' (INET)'
        Style.TransparentBorder = False
        TabOrder = 1
        Transparent = True
      end
      object UATTestCheckbox: TcxCheckBox
        Left = 88
        Top = 129
        Caption = #3648#3611#3655#3609#3586#3657#3629#3617#3641#3621#3607#3604#3626#3629#3610' (INET)'
        Style.TransparentBorder = False
        TabOrder = 2
        Transparent = True
      end
      object cxButton5: TcxButton
        Left = 88
        Top = 155
        Width = 145
        Height = 41
        Caption = #3629#3629#3585#3651#3610#3619#3633#3610#3619#3629#3591
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000000970485973000000EC000000EC01792871BD0000001974455874536F
          667477617265007777772E696E6B73636170652E6F72679BEE3C1A0000048F49
          4441545885B5975B6C145518C77F6766A77BA18552BA0B02A5B450484B740D48
          B988A1041F1A838DA21125408222828D8A3C99102BF1410C8D114D502451883E
          690D86070249A1A69A70A93148B8585DA1D05AA1740BECB6DDFB9CE343E9B6DB
          EEB2DBBAFEDFCEF96EBF39F3CD77328224DA74E4EF2986A96FD6907A327B2AE5
          C968CEF3DE9E251A687784EEFFC1E93C3FD247A29951DD3CF4F5DA993D009664
          890C53DBAA94FCE05E248A42640C7017418B6EA5B6BD1D4D490AEFFAD6ED2D9E
          9DE02350D80DCB44A02E25804059FD9128537275CA0A1D19030098E4729E300B
          2F5C65E1BD00FB94C9B7556E003CDE001E6F905C532E1FF44F0A00A01494153A
          58BBA0005B4AAF1472171074D9B0375E665AA797D75B2E73EFD527686E33F078
          8328643C63DAD4360BE4DB12F78E1FBF40281849196377E450FDB41BA98376E2
          3286E716855FFECCF4671E1BE53BD66703201A8DD1DB174E69B758067AD77CAA
          021880107FDCE2E18616983C3D3580524A987B9AB6F45DFBEB0D8734F1F75831
          54112C2D4A08AAA9599431EC7088BC6BB7D93725C2AEB2D2B83DE133ABB357D5
          0BC51E6B6FD02EEEF462EBF6636DBD89B8D58B7C7446C645474A9539112688AB
          DD3883216649D376E8C7C31F016871A70F9BDC28B553F97D8895A7D06B8FA0D5
          9C45C908E2D71B687FDE1E370080B96601FFAC980F802B1CB60FEEC75F8194AC
          56315313C51E44592700625E27A2622AEAE26CB4733790F35C691B3099162E2A
          A1B8B890EB8F9771A6BD97470201390A00408422A04686DF1F446AC090AE01D3
          E9A0D3C55C65B68E02D0946892A0D49522A14ABB10255DA86BD3505766820073
          713130B6064CA59B3946FC08E30062D7AADF62BB4F7C87D4D7C9A34B1202D43C
          17AA7C2A00DB5EFB8AAE2EDF980AEED851CDCAAAF2A4B6845760D95DFD626CE7
          D12891D806A409BA4E785131DAFAA1A73EF0C5CB632A9E4EA306917EC95767C2
          86C175FFDBF3C91B761F256B42BB2387EA6A777600A2423935355451F8C25094
          3B644FD28483932F2B001A9A73F8A7A0F94209F66C34E103010057C06AF8EA57
          564CDAF18B07CD9F0890AC091F9A96CF670736670940AABEFDD5EEC3BF4F74BC
          7564E3129E33CC04F3FFDE8496C64D0D5BB6762E2014C59FEF20EC2EC09E2C32
          89524DC9C1499811C07FD178A6645601C6D3A0190388D66E2C1F9F864E3F144D
          22F6E63254B973CC05474A4BEF02A2BB1FBDAE09622128B1423880E5DD93086F
          0080C6C68B7CDF708EBB77FAA9DD7E888E8E1EDAAE77D376BD3B6DEE8C4E409C
          EE003B30E13E6FAE8E8A49C4D90ED49AF9CC9D3395FABDC7F0F943E4D80CEAF7
          1E231C8E02B0EF938DD8ED3929736774020337F288FF0321C018082F29750170
          EAE425DEAB7B968A8A195456CEA1B2720EEB5FDACF4FCDADA4524627A096CF42
          7C731E2C0226E8D02F21A4508B67C67DAA5695130AC7C89F3C816DDB57C7F75F
          D952F5C0DC9901143A88BDFF24964FCF407B2FAA6812E63BCB50054313E28575
          4B3349353E000055EE24FA79CDB88A8C1BC0E30DD0DC66307D6276C6454B475F
          66000A1116023CDE201E6F302BC5874B482D7EC3250588EAF2A0C3B0E445A45C
          A12446568B0BFA6DCAAC1D5CFF0BC3C9BF8DBF527C3C0000000049454E44AE42
          6082}
        TabOrder = 3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = cxButton5Click
      end
      object cxLabel1: TcxLabel
        Left = 18
        Top = 48
        Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3605#3619#3623#3592
        Transparent = True
      end
      object cxLookupComboBox1: TcxLookupComboBox
        Left = 88
        Top = 47
        Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.KeyFieldNames = 'code'
        Properties.ListColumns = <
          item
            FieldName = 'name'
          end>
        Properties.ListSource = DoctorDS
        TabOrder = 5
        Width = 225
      end
      object cxButton2: TcxButton
        Left = 319
        Top = 47
        Width = 75
        Height = 25
        Caption = #3588#3657#3609#3627#3634
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          61000002A74944415478DA95D36D4813711C07F0EFEDE1B69BF361BA665B0D51
          C8300A8312CA455448E68BDE2494D58BC0A15BA6640F66F8CA171114BD4A331F
          9A20994A412F2AC22C32044B82822207B3B4F2214BE7DDDCF3E6BCEBBF3B9584
          22FCC3C171FFBBCFFD7F4F14A4B55B96987A116A4625C8E510281920A3C8636A
          695B00780194C0835AE4817028C2FBE66E908D37E21B74C61697A5BE213B41AB
          8108C808402D7FBC6C10808F038B08F88318ACAF1A897E776E9680DCBD2C5378
          4A8735ACD0B30E2EFA612055049236ED600DBB0EAF0998197ACC793FBF9380FD
          070FB1D6D395AB009E1C773116836C291772856215E0B8DDC8F5F7F54A40C989
          93ECD56BD75700CE338F602802AFA0805C2E0323C4C02864484BD391D448B9A9
          ABBDC4F574DD9380D2522BDB70AB5104FCFE00869C63886853909B6924FFA630
          36C3617E7A1A795946A41BF4225075A6926B6F774840595919DBDCDC2C02C3AE
          513C1A9F87C96C044D2B4420BA10C38CDB836DF0A3D0B25304EC763BD7D6D626
          01E5E5E56C4B4B8B4E20A57AD83780A70B89301A5290C0D08891B2CFFAC3704D
          B96189B1A82D2E804A45C366B371ADADAD7F017AFBD1ED63906D36203D99819C
          C43C1788E0CB8F39E478A75073AC084AA57235100F210EC4EF5FBD7E8BE7D321
          2499362053AF858234D59427806F93BF60A183385274400C210EAC8460B55AD9
          C6A626DD27A70B235F27416A060FADC546D37AA8940A4CFC742330318AE2823D
          D0EB5345A0B2A2827338969278B4E4F86CA9AD42EF2347CDCECAC08B814131DB
          5EAF9F8C000F46AD46DEF6AD484E4A5CE9839A0BE7DDF77BBAD78940BAC9EC3C
          7BB93E675F7E1E3ABB7A105B0842A3D1FCB30B23E1B0D0D97EE7A6CFE7AD1681
          9434C3A0FD5C5DFEF0C7F7FC930777AB49327BFFD3C911728DE38F7935D36AE6
          4A341C7E49C6AE632D33F11B69FE1420AE00EEA60000000049454E44AE426082}
        TabOrder = 6
        OnClick = cxButton2Click
      end
      object cxLabel2: TcxLabel
        Left = 9
        Top = 216
        Caption = 'Diagnosis'
        Transparent = True
        Visible = False
      end
      object cxTextEdit1: TcxTextEdit
        Left = 80
        Top = 215
        TabOrder = 8
        Visible = False
        Width = 306
      end
      object cxLabel3: TcxLabel
        Left = 10
        Top = 246
        Caption = 'Symptom'
        Transparent = True
        Visible = False
      end
      object cxTextEdit2: TcxTextEdit
        Left = 80
        Top = 245
        TabOrder = 10
        Visible = False
        Width = 306
      end
    end
    object cxGroupBox2: TcxGroupBox
      Left = 425
      Top = 1
      Align = alClient
      TabOrder = 1
      Height = 392
      Width = 554
      object dxPDFViewer1: TdxPDFViewer
        Left = 2
        Top = 21
        Width = 550
        Height = 369
        Align = alClient
        DialogsLookAndFeel.NativeStyle = False
        OptionsNavigationPane.Attachments.Glyph.SourceDPI = 96
        OptionsNavigationPane.Attachments.Glyph.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
          6C7573747261746F722032302E312E302C20535647204578706F727420506C75
          672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
          2920202D2D3E0D0A3C21444F435459504520737667205055424C494320222D2F
          2F5733432F2F4454442053564720312E312F2F454E222022687474703A2F2F77
          77772E77332E6F72672F47726170686963732F5356472F312E312F4454442F73
          766731312E647464223E0D0A3C7376672076657273696F6E3D22312E31222069
          643D224C617965725F312220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078220D0A092076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E0D
          0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C6163
          6B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C706174
          682069643D224174746163686D656E742220636C6173733D22426C61636B2220
          643D224D31372C3263332E392C302C372C332E312C372C37763133682D325639
          63302D322E382D322E322D352D352D35732D352C322E322D352C357631366330
          2C312E372C312E332C332C332C3373332D312E332C332D335631310D0A096330
          2D302E362D302E342D312D312D31732D312C302E342D312C31763131682D3256
          313163302D312E372C312E332D332C332D3373332C312E332C332C3376313463
          302C322E382D322E322C352D352C35732D352D322E322D352D3556394331302C
          352E312C31332E312C322C31372C327A222F3E0D0A3C2F7376673E0D0A}
        OptionsNavigationPane.Bookmarks.Glyph.SourceDPI = 96
        OptionsNavigationPane.Bookmarks.Glyph.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
          6C7573747261746F722032302E312E302C20535647204578706F727420506C75
          672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
          2920202D2D3E0D0A3C21444F435459504520737667205055424C494320222D2F
          2F5733432F2F4454442053564720312E312F2F454E222022687474703A2F2F77
          77772E77332E6F72672F47726170686963732F5356472F312E312F4454442F73
          766731312E647464223E0D0A3C7376672076657273696F6E3D22312E31222069
          643D224C617965725F312220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078220D0A092076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E0D
          0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C6163
          6B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C706F6C
          79676F6E2069643D22426F6F6B6D61726B732220636C6173733D22426C61636B
          2220706F696E74733D2232342C33302031362C323220382C333020382C342032
          342C3420222F3E0D0A3C2F7376673E0D0A}
        OptionsNavigationPane.Thumbnails.Glyph.SourceDPI = 96
        OptionsNavigationPane.Thumbnails.Glyph.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
          662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
          6C7573747261746F722032302E312E302C20535647204578706F727420506C75
          672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
          2920202D2D3E0D0A3C21444F435459504520737667205055424C494320222D2F
          2F5733432F2F4454442053564720312E312F2F454E222022687474703A2F2F77
          77772E77332E6F72672F47726170686963732F5356472F312E312F4454442F73
          766731312E647464223E0D0A3C7376672076657273696F6E3D22312E31222069
          643D224C617965725F312220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078220D0A092076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E0D
          0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C6163
          6B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C706174
          682069643D225468756D626E61696C732220636C6173733D22426C61636B2220
          643D224D32382C38682D34563448313276364836763138683136762D36683656
          387A204D32302C32364838563132683476313068385632367A204D32362C3230
          682D34682D32682D36762D38762D3256366838763468345632307A220D0A092F
          3E0D0A3C2F7376673E0D0A}
        OptionsZoom.ZoomMode = pzmPages
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 417
      Top = 1
      Width = 8
      Height = 392
    end
  end
  object cxSplitter2: TcxSplitter
    Left = 0
    Top = 268
    Width = 980
    Height = 8
    AlignSplitter = salTop
  end
  object DoctorCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 88
    Top = 104
  end
  object DoctorDS: TDataSource
    DataSet = DoctorCDS
    Left = 144
    Top = 104
  end
  object LoginHttpClient: TSslHttpRest
    LocalAddr = '0.0.0.0'
    LocalAddr6 = '::'
    ProxyPort = '80'
    Agent = 'Mozilla/4.0'
    Accept = 'image/gif, image/x-xbitmap, image/jpeg, image/pjpeg, */*'
    NoCache = False
    ResponseNoException = False
    ContentTypePost = 'application/x-www-form-urlencoded'
    RequestVer = '1.1'
    FollowRelocation = True
    LocationChangeMaxCount = 5
    ServerAuth = httpAuthNone
    ProxyAuth = httpAuthNone
    BandwidthLimit = 10000
    BandwidthSampling = 1000
    Options = [httpoEnableContentCoding]
    Timeout = 30
    SocksAuthentication = socksNoAuthentication
    SocketFamily = sfAny
    SocketErrs = wsErrTech
    RestParams.PContent = PContUrlencoded
    RestParams = <>
    DebugLevel = DebugSsl
    MaxBodySize = 1000000
    SslCliSecurity = sslCliSecTls12
    SslSessCache = True
    CertVerMethod = CertVerNone
    SslRootFile = 'RootCaCertsBundle.pem'
    SslRevocation = False
    SslReportChain = False
    OnHttpRestProg = LoginHttpClientHttpRestProg
    OnRestRequestDone = LoginHttpClientRestRequestDone
    Left = 304
    Top = 96
  end
  object IcsLogger1: TIcsLogger
    TimeStampFormatString = 'hh:nn:ss:zzz'
    TimeStampSeparator = ' '
    LogFileOption = lfoAppend
    LogFileEncoding = lfeUtf8
    LogFileName = 'log.txt'
    LogOptions = [loDestEvent, loDestFile, loDestOutDebug, loAddStamp, loWsockErr, loWsockInfo, loWsockDump, loSslErr, loSslInfo, loSslDevel, loSslDump, loProtSpecErr, loProtSpecInfo, loProtSpecDump]
    Left = 377
    Top = 97
  end
  object CertificateHttpClient: TSslHttpRest
    LocalAddr = '0.0.0.0'
    LocalAddr6 = '::'
    ProxyPort = '80'
    Agent = 'Mozilla/4.0'
    Accept = 'image/gif, image/x-xbitmap, image/jpeg, image/pjpeg, */*'
    NoCache = False
    ResponseNoException = False
    ContentTypePost = 'application/x-www-form-urlencoded'
    RequestVer = '1.1'
    FollowRelocation = True
    LocationChangeMaxCount = 5
    ServerAuth = httpAuthNone
    ProxyAuth = httpAuthNone
    BandwidthLimit = 10000
    BandwidthSampling = 1000
    Options = [httpoEnableContentCoding]
    Timeout = 30
    SocksAuthentication = socksNoAuthentication
    SocketFamily = sfAny
    SocketErrs = wsErrTech
    RestParams.PContent = PContUrlencoded
    RestParams = <>
    DebugLevel = DebugSsl
    MaxBodySize = 1000000
    SslCliSecurity = sslCliSecTls12
    SslSessCache = True
    CertVerMethod = CertVerNone
    SslRootFile = 'RootCaCertsBundle.pem'
    SslRevocation = False
    SslReportChain = False
    OnHttpRestProg = CertificateHttpClientHttpRestProg
    OnRestRequestDone = CertificateHttpClientRestRequestDone
    Left = 472
    Top = 96
  end
  object DoctorTokenCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 48
    Top = 184
  end
  object DoctorSignCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 144
    Top = 184
  end
  object PatientCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 216
    Top = 184
  end
  object DoctorCertCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = DoctorCertCDSBeforePost
    Left = 616
    Top = 104
  end
  object DoctorCertDS: TDataSource
    DataSet = DoctorCertCDS
    Left = 688
    Top = 104
  end
  object DoctorCertDocCDS: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = DoctorCertDocCDSBeforePost
    Left = 632
    Top = 184
  end
  object DoctorCertDocDS: TDataSource
    DataSet = DoctorCertDocCDS
    Left = 712
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PreviewOptions.PreviewBoundsRect = {0101000074000000FF040000BB020000}
    PrintTitle = 'Digital Certificate'
    Version = 0
    Left = 456
    Top = 176
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxPDFViewerReportLink
      Active = True
      Component = dxPDFViewer1
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 4064
      PrinterPage.Header = 4064
      PrinterPage.Margins.Bottom = 4064
      PrinterPage.Margins.Left = 4064
      PrinterPage.Margins.Right = 4064
      PrinterPage.Margins.Top = 4064
      PrinterPage.Orientation = poAuto
      PrinterPage.PageSize.X = 215900
      PrinterPage.PageSize.Y = 279400
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 45952.614170520840000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
