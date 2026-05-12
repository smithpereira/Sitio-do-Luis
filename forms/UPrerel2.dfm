object prerel2: Tprerel2
  Left = 426
  Top = 40
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Relat'#243'rios'
  ClientHeight = 707
  ClientWidth = 838
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 18
  object Label1: TLabel
    Left = 274
    Top = 197
    Width = 68
    Height = 18
    Caption = 'Data Inicial'
  end
  object Label2: TLabel
    Left = 545
    Top = 196
    Width = 61
    Height = 18
    Caption = 'Data Final'
  end
  object Label3: TLabel
    Left = 274
    Top = 39
    Width = 33
    Height = 18
    Caption = 'Caixa'
  end
  object Label4: TLabel
    Left = 541
    Top = 40
    Width = 59
    Height = 18
    Caption = 'Categoria'
  end
  object Label5: TLabel
    Left = 274
    Top = 87
    Width = 48
    Height = 18
    Caption = 'Origens'
  end
  object Label6: TLabel
    Left = 545
    Top = 89
    Width = 56
    Height = 18
    Caption = 'Produtos'
  end
  object Label7: TLabel
    Left = 274
    Top = 143
    Width = 27
    Height = 18
    Caption = 'Tipo'
  end
  object Label8: TLabel
    Left = 545
    Top = 143
    Width = 45
    Height = 18
    Caption = 'Cliente'
  end
  object Label9: TLabel
    Left = 272
    Top = 254
    Width = 69
    Height = 18
    Caption = 'Hora Inicial'
  end
  object Label10: TLabel
    Left = 544
    Top = 254
    Width = 62
    Height = 18
    Caption = 'Hora Final'
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 0
    Width = 241
    Height = 697
    TabOrder = 0
    object rbMD: TRadioButton
      Left = 16
      Top = 26
      Width = 161
      Height = 17
      Caption = 'Movimento Diversos'
      TabOrder = 0
      OnClick = rbMDClick
    end
    object rbFM: TRadioButton
      Left = 16
      Top = 50
      Width = 153
      Height = 17
      Caption = 'Fechamento Mensal'
      TabOrder = 1
      OnClick = rbFMClick
    end
    object rbLucro: TRadioButton
      Left = 16
      Top = 99
      Width = 153
      Height = 17
      Caption = 'Vendas Por Margem'
      TabOrder = 2
      OnClick = rbLucroClick
    end
    object rbBaixa: TRadioButton
      Left = 16
      Top = 189
      Width = 153
      Height = 17
      Caption = 'Baixa no Estoque'
      TabOrder = 3
      OnClick = rbBaixaClick
    end
    object rbVendasDesconto: TRadioButton
      Left = 16
      Top = 141
      Width = 155
      Height = 17
      Caption = 'Vendas / Desconto'
      TabOrder = 4
      OnClick = rbVendasDescontoClick
    end
    object rbTransfRecurso: TRadioButton
      Left = 16
      Top = 216
      Width = 135
      Height = 17
      Caption = 'Transf. Recursos'
      TabOrder = 5
      OnClick = rbTransfRecursoClick
    end
    object rbMovEst: TRadioButton
      Left = 16
      Top = 264
      Width = 153
      Height = 17
      Caption = 'Mov. Estoque'
      TabOrder = 6
      OnClick = rbMovEstClick
    end
    object rbInc: TRadioButton
      Left = 16
      Top = 290
      Width = 151
      Height = 17
      Caption = 'Inclus'#227'o Estoque'
      TabOrder = 7
      OnClick = rbIncClick
    end
    object rbGP: TRadioButton
      Left = 16
      Top = 316
      Width = 158
      Height = 17
      Caption = 'Geral de Produtos'
      TabOrder = 8
      OnClick = rbGPClick
    end
    object rbPgFiado: TRadioButton
      Left = 16
      Top = 360
      Width = 113
      Height = 15
      Caption = 'Pgto Fiado'
      TabOrder = 9
      OnClick = rbPgFiadoClick
    end
    object rbFiadoAberto: TRadioButton
      Left = 16
      Top = 384
      Width = 172
      Height = 17
      Caption = 'Fiado em Aberto'
      TabOrder = 10
      OnClick = rbFiadoAbertoClick
    end
    object rbPorcoes: TRadioButton
      Left = 16
      Top = 429
      Width = 113
      Height = 17
      Caption = 'Por'#231#245'es'
      TabOrder = 11
      OnClick = rbPorcoesClick
    end
    object rbTransfProdutos: TRadioButton
      Left = 16
      Top = 242
      Width = 153
      Height = 17
      Caption = 'Transf. Produtos'
      TabOrder = 12
      OnClick = rbTransfProdutosClick
    end
    object rbGeral: TRadioButton
      Left = 16
      Top = 450
      Width = 113
      Height = 17
      Caption = 'Geral'
      TabOrder = 13
      OnClick = rbGeralClick
    end
    object rbVDesc: TRadioButton
      Left = 16
      Top = 164
      Width = 169
      Height = 17
      Caption = 'Itens Vendas / Desconto'
      TabOrder = 14
      OnClick = rbVDescClick
    end
    object Button1: TButton
      Left = 16
      Top = 643
      Width = 185
      Height = 32
      Caption = 'Controle de Mesa'
      TabOrder = 15
      OnClick = Button1Click
    end
    object rbVendasFiado: TRadioButton
      Left = 16
      Top = 407
      Width = 172
      Height = 17
      Caption = 'Vendas em Fiado'
      TabOrder = 16
      OnClick = rbVendasFiadoClick
    end
    object rbVC: TRadioButton
      Left = 16
      Top = 472
      Width = 177
      Height = 17
      Caption = 'Vendas com Cart'#245'es'
      TabOrder = 17
      OnClick = rbVCClick
    end
    object rbMDFM: TRadioButton
      Left = 16
      Top = 74
      Width = 153
      Height = 17
      Caption = 'MD / FM'
      TabOrder = 18
      OnClick = rbMDFMClick
    end
    object rbEvento: TRadioButton
      Left = 16
      Top = 496
      Width = 113
      Height = 17
      Caption = 'Eventos'
      TabOrder = 19
      OnClick = rbEventoClick
    end
    object rbLucroHora: TRadioButton
      Left = 16
      Top = 120
      Width = 209
      Height = 17
      Caption = 'Vendas Por Margem / Hora'
      TabOrder = 20
      OnClick = rbLucroHoraClick
    end
    object Button2: TButton
      Left = 16
      Top = 560
      Width = 185
      Height = 33
      Caption = 'Estornos'
      TabOrder = 21
      OnClick = Button2Click
    end
    object rbControleEstoque: TRadioButton
      Left = 16
      Top = 336
      Width = 169
      Height = 17
      Caption = 'Controle de Estoque'
      TabOrder = 22
      OnClick = rbControleEstoqueClick
    end
    object rbEMD: TRadioButton
      Left = 16
      Top = 520
      Width = 217
      Height = 17
      Caption = 'Estornos movimento diversos'
      TabOrder = 23
      OnClick = rbEMDClick
    end
    object Button3: TButton
      Left = 16
      Top = 602
      Width = 185
      Height = 33
      Caption = 'Substitui'#231#245'es de Produtos'
      TabOrder = 24
      OnClick = Button3Click
    end
  end
  object txtDt1: TDateTimePicker
    Left = 274
    Top = 215
    Width = 255
    Height = 27
    Date = 42083.904459236110000000
    Time = 42083.904459236110000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object txtdt2: TDateTimePicker
    Left = 544
    Top = 214
    Width = 265
    Height = 27
    Date = 42083.904459236110000000
    Time = 42083.904459236110000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object cbCaixa: TComboBox
    Left = 274
    Top = 59
    Width = 255
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 3
    Items.Strings = (
      ''
      'MATRIZ'
      'MATRIZ 2'
      'FILIAL'
      'FILIAL 2'
      'ZE DELIVERY'
      '')
  end
  object cbCateg: TComboBox
    Left = 544
    Top = 59
    Width = 265
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 4
  end
  object cbOrig: TComboBox
    Left = 274
    Top = 107
    Width = 255
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 5
    Items.Strings = (
      ''
      'BRADESCO'
      'BAR DO CAMPO'
      'CARTEIRA'
      'PESQUE E PAGUE'
      'SANTANDER'
      'SITIO')
  end
  object cbProdutos: TComboBox
    Left = 544
    Top = 108
    Width = 265
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 6
  end
  object cbTipo: TComboBox
    Left = 274
    Top = 162
    Width = 255
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 7
    Items.Strings = (
      ''
      'C'
      'D')
  end
  object cbCliente: TComboBox
    Left = 544
    Top = 162
    Width = 265
    Height = 28
    Style = csOwnerDrawFixed
    Enabled = False
    ItemHeight = 22
    TabOrder = 8
    Items.Strings = (
      ''
      'C'
      'D')
  end
  object btnLimpar: TBitBtn
    Left = 272
    Top = 312
    Width = 257
    Height = 49
    Caption = 'Limpar Filtro'
    TabOrder = 9
    OnClick = btnLimparClick
    Glyph.Data = {
      F6060000424DF606000000000000360000002800000018000000180000000100
      180000000000C006000000000000000000000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFE0E0E0ABABABB8B8B8C6C6C6CECECECECECECACA
      CAC3C3C3BABABAB0B0B0AAAAAAE0E0E0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF919191EBEBEBFCFCFCF4F4F4
      ECECECE2E2E2DADADAD1D1D1CACACAC5C5C5C6C6C68B8B8BAEAEAEFEFEFEFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCC0C0C0B3B3B3A8
      CEB23DB6633DBB6944C07497CAAC61C78B47C37842BE6F4DB770A2AEA6ACACAC
      959595B3B3B3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6E6
      E6AEAEAEE0E0E04FB4683AB45C39B6613FBC6A91C3A35CC18241BE6E3DBA6740
      B3635CAE72D9D9D9A2A2A29F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBCBCBCCACACAC7D5CA44B15C69C280B0D9BCA6CFB3BACABFA6C3
      B06FBD8883BE954BB1672CA94ABCCBBFCACACA838383F9F9F9FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFF9F9F9A0A0A0D4D4D49CC6A330A74736AC50C7E3CD
      E3E9E4E2E2E2DADADAC9CFCBADC4B22DA94A27A5428ABE93D4D4D4858585BDBD
      BDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFA8A8A8D5D5D596C59D2F
      A4412FA64543AF59E2E8E4E2E2E2DADADAD0D1D051AF6524A23D23A0398ABA91
      D5D5D59B9B9BA9A9A9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9C9C9B9B9
      B9D5D5D5C1D6C431A13F279F39A1D2A9EBEBEBE2E2E2D9D9D9D0D0D09ABDA038
      A2482F9F3EBBC3BCD5D5D5B3B3B3939393FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFABABABC8C8C8D8D8D8D1DDD2D0E3D2D5EBD8A5D2AA59B164DDE0DEB5CE
      B943A6513BA1488EB292A3BAA6C6C6C6D8D8D8C7C7C77E7E7EFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFF8F8F8A0A0A0D3D3D3DADADAE6E6E6F0F0F064B569108F1A
      11911D89BF8E8ABD8F12911E11901C309737BEC0BEC8C8C8D9D9D9D3D3D38888
      88F8F8F8FFFFFFFFFFFFFFFFFFFFFFFFECECECA5A5A5D6D6D6DCDCDCE6E6E6F2
      F2F2ACD6AE08880D0B8A111A902028962E0B8B120A8A1063A365ACBDACCCCCCC
      DADADAD6D6D69D9D9DECECECFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFB3B3B3D7D7
      D7DDDDDDE6E6E6F3F3F3FBFCFB4FA64F038304038305188C191A8C1B439A44BC
      BEBCC4C4C4CECECEDADADAD7D7D7B3B3B3DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF
      D3D3D3BCBCBCDADADADDDDDDE5E5E5F4F4F4FCFCFCF0F2F0C9DCC9C6D6C6C3D1
      C3CACECAC8C8C8BFBFBFC5C5C5D1D1D1DBDBDBDADADABCBCBCD3D3D3FFFFFFFF
      FFFFFFFFFFFFFFFFC8C8C8C2C2C2DEDEDEDBDBDBE8E8E8E2EDE3ABD5B181C18D
      7BBC8959AC6D5AAB6F79B7897EB88C9BC2A4C8D3CAD8D8D8DBDBDBDEDEDEC2C2
      C2C8C8C8FFFFFFFFFFFFFFFFFFFFFFFFC1C1C1C9C9C9E9ECE98BBC9050A85A35
      9D455CAE695EAE6D5DAC6E50A4654EA36459A46C5AA36B57A068459856569D63
      94BD99E6EAE7C9C9C9C1C1C1FFFFFFFFFFFFFFFFFFFFFFFFC8C8C8C6D9C62F98
      364CA9545AAD6447A7556FB47A86B89089B3929EB2A395AA9B79A0836F9B7A56
      9665368F49549B5F5097582F8236BDCFBEC8C8C8FFFFFFFFFFFFFFFFFFFFFFFF
      D0D9D01C8F2151AA5769B66F9FC7A4D5DBD6DDDDDDD5D5D5CBCBCBC1C1C1B6B6
      B6ACACACA1A1A19898988F93906B8D7057975E4B935117731DC8D2C8FFFFFFFF
      FFFFFFFFFFFFFFFF76B3792B98318FC392E7E9E7DFDFDFE2E2E2E4E4E4DCDCDC
      D4D4D4CACACABFBFBFB5B5B5AAAAAAA1A1A199999995959593939382A7852F82
      34649A66FFFFFFFFFFFFFFFFFFFFFFFF439C4638953C5A935EEAEAEAE2E2E2E5
      E5E5E8E8E8E3E3E3DBDBDBD2D2D2C8C8C8BEBEBEB3B3B3A9A9A9A1A1A19B9B9B
      9797975A835E3E8242307C32FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF428D450A64
      0F2A7931C2D1C4E6E6E6E9E9E9E6E6E6E0E0E0D8D8D8CFCFCFC5C5C5BABABAB0
      B0B0A7A7A78E9A90307139125C19356F37FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFF4F8F42B772F0B68130E6E19227D30559B6184B68E99C0A2CFD7D1CCD0
      CC8CB49576A7824C915D267C38166E2614651F286A2EEFF3EFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF66A16B10701B10741F127A2515802B
      1785301988341A8A371B8A371A8635197F3118772C176F275F9667FFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F9F584
      B88C3F944F278A3B218A391988341A8A37248F3F2A8F4343975784B78FEFF5F0
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
  end
  object BitBtn2: TBitBtn
    Left = 544
    Top = 312
    Width = 265
    Height = 49
    Caption = 'Visualizar'
    TabOrder = 10
    OnClick = BitBtn2Click
    Glyph.Data = {
      F6060000424DF606000000000000360000002800000018000000180000000100
      180000000000C006000000000000000000000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5BEC3035C8100
      5B84FFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFAFAFAF8F8F8F8F8F8F8F8F8F8F8F8
      F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8FAFAFAFDFDFDB5BE
      C30C6E8C005B84005B84FFFFFFFFFFFFFFFFFFFDFDFDEDEDEDCECECEB58158B4
      8056B48055B47F55B47F55B48055B48055B47F55B38056B48056B48056B58158
      CECECEB4BABA0A5F7A0069910F6287CACACAFFFFFFAAABAB7171716E6F6F5B5B
      5B333333B18057F3DEC5F4DEC5F3DDC5F3DEC5F4DDC5F4DEC5F3DEC5F4DEC5F3
      DDC5F3DEC7B27F572A2A2A0A34480053770788B176797BFFFFFFFFFFFF686868
      6162625E5F5F4849491B1B1BB38158F9EADAF8EADAF8EADAF8E9DAF8EADAF8EA
      DAF2E4D4E4D6C7EDE0D1F8E9DAB381580053770053770685AE414B4F646565FF
      FFFFFFFFFF8E8F8F878888838484636464232323B4845BFBF1E7FBF2E7FBF1E7
      FBF1E7E6DDD5A088749A6C448E5F36A773459991766A6348003E4E042A3D5A62
      658788888B8C8CFFFFFFFFFFFF9494958D8D8E89898A69696A272727B6875FFB
      F2E7FBF1E7FBF1E7DED6CCCFA06CF0DCC0F4E6D1F7ECDCF5E7D8F3E2CBE4CDAE
      23493E68686989898A8D8D8E919192FFFFFFFFFFFF9B9B9C9595969292937878
      7943434429292A2626272626272626276D492BFCF9F5FCF8F4FFFFFFFFFFFFFF
      FFFFFEFBF8FCF8F4A48C6676767792929395959699999AFFFFFFFFFFFFA9A9AA
      A4A4A5A3A3A49898998484857A7A7B7979797979796C6B6BDBBB94F7EDDFFFFE
      FCFFFEFCFFFFFFFFFFFFFFFFFFF9F4EAF7EDDF7C7975A3A3A4A4A4A5A7A7A8FF
      FFFFFFFFFFBCBCBCB8B8B8B8B8B8B7B7B7B4B4B4B3B3B3B3B3B3B3B3B3979390
      E0BB8CF5E7D6FFFFFFFEFBF8FEFBF8FEFBF8FCF8F4FCF7F1F1DFC4948579B8B8
      B8B8B8B8BBBBBBFFFFFFFFFFFFCFCFCFCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC
      CCCCCCCCCCA9A5A1D3A46CEEDABCF7ECDCF7ECDCF8EEE1F7EDDFF9F3E7F8F0E3
      E2C093A19287EAEAEAEAEAEACECECEFFFFFFFFFFFFDDDDDDDADADADADADADADA
      DA3F3F3F3F3F3F3F3F3F3F3F3F3A3A3AAF7E49D4A66EE5C399E9CFA8EEDABCF5
      E9D8F7EADAE7CBA3CF9E65B1AEACC4C4C4C4C4C5DCDCDCFFFFFFFFFFFFE0E0E0
      DEDEDEDEDEDEDEDEDE494949626262747474909090B0B0B09C8A7EB57E43C791
      56D4A66EE6C79DF0DBBFDEB785BD864A74553BDEDEDE8B8C8B8B8B8BE0E0E0FF
      FFFFFFFFFFD0D0D0CDCDCDCDCDCDCDCDCD535454626262757574909090B0B0B0
      CECECFAD9785AB723BB37A40BD874BBD864AAE743B8263494F4F50CDCDCDCDCD
      CDCDCDCDCFCFCFFFFFFFFFFFFF9797977070707070706F6F6F5E5E5E5E5D5E5D
      5D5D5E5E5E5E5E5E5E5E5E5E5E5E605B587E6A568A6A4A856F58665F5A5E5E5E
      5E5E5E6F6F6F7070707070708E8E8EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9090
      90777777CDA882F6EDE6F5EEE6F6EDE7F5EEE7F6EEE7F6EDE7F6EEE7F5EEE6F6
      EDE7F5EEE6CDA782777777909090FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF8C8C8C7A7A7ACFAB86F4EDE5F4EDE6F4EDE5F4EDE5F5EDE5F4ED
      E6F4EDE6F5EDE5F4EDE6F5EDE6CFAA867A7A7A8C8C8CFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF8A8A8A7C7B7CD1AD89F4ECE5F4ECE4F4ECE5
      F4ECE5F4ECE5F4ECE4F4ECE5F4ECE4F4ECE4F4ECE4D1AD897C7B7C8A8A8AFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8888887C7C7CD3B08CF3
      EBE3F3EBE3F3EBE3F3EBE4F4EBE4F3ECE4F4ECE3F3EBE4F3EBE3F4EBE3D3B18C
      7C7C7C888888FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9393
      937C7C7CD4B38FF1E9E0F2E9DFF2E9E0F2E9DFF2E8DFF2E9DFF2E9DFF1E9E0F2
      E9E0F2E9DFD5B38F7C7C7C939393FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFF9F9F9868686D5B591EFE3D5F0E3D5F0E3D5EFE3D5EFE3D5EFE3
      D5F0E3D6EFE3D5F0E3D6F0E3D5D6B691868686F9F9F9FFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6F6F6D9BA96EEDFCDEEDFCDEEDFCD
      EEDFCDEEDFCDEEDECEEEDFCDEEDFCDEEDFCEEEDFCED9BB96F6F6F6FFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBBC99DA
      BA96DABA96DABA96DABA96DABA96DABA96DABA96DABA96DABA96DABA96DBBC99
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
  end
  object h1: TDateTimePicker
    Left = 273
    Top = 272
    Width = 256
    Height = 27
    Date = 43821.453797245370000000
    Time = 43821.453797245370000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    Kind = dtkTime
    ParentFont = False
    TabOrder = 11
  end
  object h2: TDateTimePicker
    Left = 545
    Top = 272
    Width = 264
    Height = 27
    Date = 43821.453797245370000000
    Time = 43821.453797245370000000
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    Kind = dtkTime
    ParentFont = False
    TabOrder = 12
  end
  object MainMenu1: TMainMenu
    Left = 808
    Top = 40
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCombo: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 752
    Top = 8
  end
  object qrM: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 424
    Top = 40
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 616
    Top = 8
  end
  object qrBaixa: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 304
    Top = 456
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 504
    Top = 464
  end
end
