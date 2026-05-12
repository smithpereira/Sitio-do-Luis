object eventos: Teventos
  Left = -4
  Top = 117
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Eventos'
  ClientHeight = 656
  ClientWidth = 1353
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object TGroupBox
    Left = 16
    Top = 16
    Width = 641
    Height = 100
    Caption = 'Receitas'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object txtTotalVendasProdutos: TLabeledEdit
      Left = 32
      Top = 48
      Width = 201
      Height = 26
      EditLabel.Width = 180
      EditLabel.Height = 18
      EditLabel.Caption = 'Total das Vendas de Produtos'
      ReadOnly = True
      TabOrder = 0
    end
    object LabeledEdit1: TLabeledEdit
      Left = 248
      Top = 48
      Width = 201
      Height = 26
      EditLabel.Width = 184
      EditLabel.Height = 18
      EditLabel.Caption = 'Total das Vendas em Pulseiras'
      ReadOnly = True
      TabOrder = 1
    end
  end
  object TGroupBox
    Left = 16
    Top = 118
    Width = 641
    Height = 105
    Caption = 'Despesas'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object txtTotalDespesasEvento: TLabeledEdit
      Left = 32
      Top = 48
      Width = 201
      Height = 26
      EditLabel.Width = 175
      EditLabel.Height = 18
      EditLabel.Caption = 'Total de Despesas do Evento'
      ReadOnly = True
      TabOrder = 0
    end
  end
  object DBGrid1: TDBGrid
    Left = 672
    Top = 24
    Width = 489
    Height = 433
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'descr'
        Title.Caption = 'Descri'#231#227'o'
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -15
        Title.Font.Name = 'Calibri'
        Title.Font.Style = [fsBold]
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Valor'
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -15
        Title.Font.Name = 'Calibri'
        Title.Font.Style = [fsBold]
        Width = 100
        Visible = True
      end>
  end
  object TGroupBox
    Left = 16
    Top = 240
    Width = 641
    Height = 273
    Caption = 'Total de Receitas - S'#243'cios'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object GroupBox1: TGroupBox
      Left = 24
      Top = 32
      Width = 585
      Height = 57
      Caption = 
        'Lu'#237's ( 45 % Total de Vendas em Produtos  + 80 % Total de Pulseir' +
        'as )'
      TabOrder = 0
    end
    object GroupBox2: TGroupBox
      Left = 24
      Top = 96
      Width = 585
      Height = 57
      Caption = 
        'Dotty ( 45 % Total de Vendas em Produtos  + 20 % Total de Pulsei' +
        'ras )'
      TabOrder = 1
    end
    object GroupBox3: TGroupBox
      Left = 24
      Top = 162
      Width = 585
      Height = 57
      Caption = 'Eraldo ( 10 % Total de Vendas em Produtos )'
      TabOrder = 2
    end
  end
  object MainMenu1: TMainMenu
    Left = 192
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
end
