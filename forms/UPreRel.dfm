object preRel: TpreRel
  Left = 378
  Top = 129
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Relat'#243'rios'
  ClientHeight = 531
  ClientWidth = 457
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = [fsBold]
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object GroupBox2: TGroupBox
    Left = 24
    Top = 8
    Width = 417
    Height = 145
    Caption = 'Tipos de Relat'#243'rios'
    TabOrder = 0
    object rbEstoque: TRadioButton
      Left = 296
      Top = 8
      Width = 177
      Height = 17
      Caption = 'Controle de Estoque'
      TabOrder = 0
      Visible = False
      OnClick = rbEstoqueClick
    end
    object rbPgFiado: TRadioButton
      Left = 16
      Top = 87
      Width = 105
      Height = 17
      Caption = 'Pgto Fiado'
      TabOrder = 1
      OnClick = rbPgFiadoClick
    end
    object rbMD: TRadioButton
      Left = 15
      Top = 26
      Width = 165
      Height = 16
      Caption = 'Movimento Diversos'
      TabOrder = 2
      OnClick = rbMDClick
    end
    object rbFM: TRadioButton
      Left = 16
      Top = 47
      Width = 177
      Height = 17
      Caption = 'Fechamento Mensal'
      TabOrder = 3
      OnClick = rbFMClick
    end
    object rbLucro: TRadioButton
      Left = 183
      Top = 23
      Width = 129
      Height = 17
      Caption = 'Vendas / Lucro'
      TabOrder = 4
      OnClick = rbLucroClick
    end
    object rbGeral: TRadioButton
      Left = 16
      Top = 67
      Width = 73
      Height = 17
      Caption = 'Geral'
      TabOrder = 5
      OnClick = rbGeralClick
    end
    object rbFiadoAberto: TRadioButton
      Left = 120
      Top = 88
      Width = 153
      Height = 17
      Caption = 'Fiados em Aberto'
      TabOrder = 6
      OnClick = rbFiadoAbertoClick
    end
    object rbProdutos: TRadioButton
      Left = 16
      Top = 107
      Width = 129
      Height = 17
      Caption = 'Geral Produtos'
      TabOrder = 7
      OnClick = rbProdutosClick
    end
    object rbVDesc: TRadioButton
      Left = 87
      Top = 68
      Width = 202
      Height = 17
      Caption = 'Itens Vendas / Desconto'
      TabOrder = 8
      OnClick = rbVDescClick
    end
    object rbVendasDesconto: TRadioButton
      Left = 150
      Top = 109
      Width = 155
      Height = 17
      Caption = 'Vendas / Desconto'
      TabOrder = 9
      OnClick = rbVendasDescontoClick
    end
    object rbTransfRecurso: TRadioButton
      Left = 276
      Top = 66
      Width = 129
      Height = 20
      Caption = 'Transf. Recurso'
      TabOrder = 10
      OnClick = rbTransfRecursoClick
    end
    object rbFMMD: TRadioButton
      Left = 184
      Top = 45
      Width = 89
      Height = 17
      Caption = 'FM / MD'
      TabOrder = 11
      OnClick = rbFMMDClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 168
    Width = 425
    Height = 335
    Caption = 'Filtro'
    TabOrder = 1
    object Label1: TLabel
      Left = 58
      Top = 37
      Width = 76
      Height = 19
      Caption = 'Data Inicial'
    end
    object Label2: TLabel
      Left = 237
      Top = 34
      Width = 68
      Height = 19
      Caption = 'Data Final'
    end
    object Label3: TLabel
      Left = 58
      Top = 87
      Width = 35
      Height = 19
      Caption = 'Caixa'
    end
    object Label4: TLabel
      Left = 237
      Top = 88
      Width = 65
      Height = 19
      Caption = 'Categoria'
    end
    object Label5: TLabel
      Left = 58
      Top = 135
      Width = 52
      Height = 19
      Caption = 'Origens'
    end
    object Label6: TLabel
      Left = 236
      Top = 137
      Width = 63
      Height = 19
      Caption = 'Produtos'
    end
    object Label7: TLabel
      Left = 58
      Top = 191
      Width = 30
      Height = 19
      Caption = 'Tipo'
    end
    object Label8: TLabel
      Left = 233
      Top = 191
      Width = 47
      Height = 19
      Caption = 'Cliente'
    end
    object txtDt1: TDateTimePicker
      Left = 58
      Top = 55
      Width = 137
      Height = 27
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Calibri'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object txtdt2: TDateTimePicker
      Left = 237
      Top = 52
      Width = 137
      Height = 27
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Calibri'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object cbCaixa: TComboBox
      Left = 58
      Top = 107
      Width = 137
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 2
    end
    object cbOrig: TComboBox
      Left = 58
      Top = 155
      Width = 135
      Height = 28
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 22
      TabOrder = 3
      Items.Strings = (
        ''
        'BRADESCO'
        'BAR DO CAMPO'
        'CARTEIRA'
        'PESQUE E PAGUE'
        'SANTANDER'
        'SITIO')
    end
    object Button1: TButton
      Left = 56
      Top = 258
      Width = 137
      Height = 33
      Caption = 'Limpar Filtro'
      TabOrder = 4
      OnClick = Button1Click
    end
    object cbCateg: TComboBox
      Left = 237
      Top = 107
      Width = 136
      Height = 28
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 22
      TabOrder = 5
    end
    object cbProdutos: TComboBox
      Left = 235
      Top = 156
      Width = 137
      Height = 28
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 22
      TabOrder = 6
    end
    object Button2: TButton
      Left = 235
      Top = 258
      Width = 136
      Height = 33
      Caption = 'Vis. Impress'#227'o'
      TabOrder = 7
      OnClick = Button2Click
    end
    object cbTipo: TComboBox
      Left = 58
      Top = 210
      Width = 135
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
    object cbCliente: TComboBox
      Left = 234
      Top = 210
      Width = 140
      Height = 28
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 22
      TabOrder = 9
      Items.Strings = (
        ''
        'C'
        'D')
    end
  end
  object MainMenu1: TMainMenu
    Left = 448
    Top = 16
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCombo2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 280
    Top = 65528
  end
  object qrCombo: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 320
    Top = 65528
  end
  object qrM: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 352
    Top = 65528
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 376
    Top = 128
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 320
    Top = 160
  end
end
