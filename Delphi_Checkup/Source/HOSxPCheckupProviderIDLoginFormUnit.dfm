object HOSxPCheckupProviderIDLoginForm: THOSxPCheckupProviderIDLoginForm
  Left = 0
  Top = 0
  Caption = 'HOSxPCheckupProviderIDLoginForm'
  ClientHeight = 711
  ClientWidth = 970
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
  object WebView: TWebView
    Left = 0
    Top = 41
    Width = 970
    Height = 629
    Align = alClient
    Color = clAppWorkSpace
    ParentColor = False
    Uri = 'https://unicorn.manageai.co.th/home/conference'
    Zoom = 1.000000000000000000
    OnNavigationStarting = WebViewNavigationStarting
    OnWebResourceReceived = WebViewWebResourceReceived
    OnWebResourceRequested = WebViewWebResourceRequested
    ExplicitTop = 43
  end
  object JvNavPanelHeader1: TJvNavPanelHeader
    Left = 0
    Top = 0
    Width = 970
    Height = 41
    Align = alTop
    Caption = 'Login MOPH DID'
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
    Width = 970
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    DesignSize = (
      970
      41)
    object cxButton1: TcxButton
      Left = 888
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3611#3636#3604
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000021D4944415478DA85935D48544114C7FFEBD786D96A91422F95884541
        CF0506E29BE89342101151112B3E894F11044110047DC842B0AC10F4D05BA00F
        E5B248648641F445111954B21144E095DA5D3F6A57D7DB6F2E337257A206FECC
        39E7DEF9CD9C997322AA1CDB51B5FE3DCAE8A77322763ED02EDD3B2C1D6C2056
        4FC0C947CB68C5CEC87F2ECD7E968EE17E0800BBA59949A9638FC5AF59197BD5
        DAE1D94367A4A75FA5A301E0B4944B498DEBD84EE590C2FE125A40D7A4FC7DA9
        2900C4716E4AB11A97582C26150A9599DB9849E919BA81F7804D03C039001063
        55D87503038A8E8CE8777FBF563399606D6D77B7B68C8DA9383CAC522AA517C4
        D8B0907680B300AE02304EA4B5558DD3D3AA6E6ED6625F5F00D8363EAEB2E729
        DFD9293F9BD54B6209001907E00EF257006C3C4D5B9B764E4DA90688196B2C5E
        E8EA923F3717F8AFD02D00930E700AC065007E28E5FA785C2D1CD78C79D25A19
        1DDDF8F61A25013C748093002E0128DB1F1AC87917C72E795EE0D77192EFA4B3
        64EFE40D025778E40027005C0460DE792B47DD9B4EABC8E24FD866B4934E14C8
        979E1E2D63BF25761BC06307380EE002801276D3E0A05A8686F4B1B757B2398B
        3BD93731A1F94442B96452EF08DD01F0C401A8C9DC799CA22D1A536DD14D0D60
        BED55AFB3DBACBA633AE90F653CA1CA9C395F1DF6667FF428BE83AA5FCCD95B2
        69A64334D3119AC9BCE2E6F25DAF84F8A4309B0D375368EC4055FF6967C3FBE1
        9C3FB6C7CA11BA46A7300000000049454E44AE426082}
      TabOrder = 0
      OnClick = cxButton1Click
    end
  end
end
