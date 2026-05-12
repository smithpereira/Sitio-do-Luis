object controleEstoque: TcontroleEstoque
  Left = 206
  Top = 111
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Controle de Estoque'
  ClientHeight = 507
  ClientWidth = 973
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 680
    Top = 52
    Width = 36
    Height = 19
    Caption = 'Caixa'
  end
  object Label2: TLabel
    Left = 680
    Top = 100
    Width = 63
    Height = 19
    Caption = 'Categoria'
  end
  object Label3: TLabel
    Left = 672
    Top = 12
    Width = 99
    Height = 19
    Caption = 'Qtd. Impress'#227'o'
  end
  object txtDescricao: TLabeledEdit
    Left = 24
    Top = 82
    Width = 473
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 138
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do Produto'
    MaxLength = 50
    TabOrder = 0
    OnKeyPress = txtDescricaoKeyPress
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 232
    Width = 929
    Height = 241
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Caption = 'Caixa'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'categoria'
        Title.Caption = 'Categoria'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'QTD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'peso'
        Title.Caption = 'Peso'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoCompra'
        Title.Caption = 'P. Compra'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoVenda'
        Title.Caption = 'P. Venda'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'qtdImpressao'
        Title.Caption = 'QTD. Imp'
        Width = 80
        Visible = True
      end>
  end
  object btnCadastrar: TButton
    Left = 120
    Top = 185
    Width = 81
    Height = 25
    Caption = 'Gravar'
    TabOrder = 2
    OnClick = btnCadastrarClick
  end
  object btnConsultar: TButton
    Left = 206
    Top = 185
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 3
    OnClick = btnConsultarClick
  end
  object btnDesativar: TButton
    Left = 287
    Top = 184
    Width = 90
    Height = 26
    Caption = 'Excluir'
    TabOrder = 4
    OnClick = btnDesativarClick
  end
  object txtQuantidade: TLabeledEdit
    Left = 24
    Top = 135
    Width = 113
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 76
    EditLabel.Height = 19
    EditLabel.Caption = 'Quantidade'
    MaxLength = 50
    TabOrder = 5
    OnKeyPress = txtQuantidadeKeyPress
  end
  object cbCaixa: TComboBox
    Left = 680
    Top = 72
    Width = 145
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 6
    OnKeyPress = cbCaixaKeyPress
    OnSelect = cbCaixaSelect
  end
  object cbCategoria: TComboBox
    Left = 680
    Top = 120
    Width = 209
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 7
    OnKeyPress = cbCategoriaKeyPress
    OnSelect = cbCategoriaSelect
  end
  object txtPeso: TLabeledEdit
    Left = 144
    Top = 135
    Width = 113
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 31
    EditLabel.Height = 19
    EditLabel.Caption = 'Peso'
    MaxLength = 50
    TabOrder = 8
    OnKeyPress = txtPesoKeyPress
  end
  object txtPrecoCompra: TLabeledEdit
    Left = 264
    Top = 135
    Width = 113
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 84
    EditLabel.Height = 19
    EditLabel.Caption = 'P. de Compra'
    MaxLength = 50
    TabOrder = 9
    OnKeyPress = txtPrecoCompraKeyPress
  end
  object txtPrecoVenda: TLabeledEdit
    Left = 384
    Top = 135
    Width = 113
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 74
    EditLabel.Height = 19
    EditLabel.Caption = 'P. de Venda'
    MaxLength = 50
    TabOrder = 10
    OnKeyPress = txtPrecoVendaKeyPress
  end
  object cbQtdImp: TComboBox
    Left = 672
    Top = 32
    Width = 105
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 11
    OnKeyPress = cbQtdImpKeyPress
    Items.Strings = (
      ''
      '1'
      '2'
      '3')
  end
  object MainMenu1: TMainMenu
    Left = 880
    Top = 168
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
    object Categoria1: TMenuItem
      Caption = 'Categoria'
    end
  end
  object DataSource1: TDataSource
    DataSet = qrConsultar
    Left = 784
    Top = 168
  end
  object qrManter: TZQuery
    Connection = dm.banco
    Params = <>
    DataSource = DataSource1
    Left = 816
    Top = 168
  end
  object qrConsultar: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 848
    Top = 168
  end
  object qrCaixa: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 536
    Top = 24
  end
  object qrCategoria: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 576
    Top = 24
  end
end
