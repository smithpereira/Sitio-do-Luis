object configPack: TconfigPack
  Left = 88
  Top = 60
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Configura'#231#227'o PACK'
  ClientHeight = 616
  ClientWidth = 1139
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 24
    Top = 72
    Width = 50
    Height = 19
    Caption = 'Produto'
  end
  object txtDescPack: TLabeledEdit
    Left = 24
    Top = 40
    Width = 561
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 118
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do pack'
    TabOrder = 0
  end
  object cbProduto: TComboBox
    Left = 24
    Top = 96
    Width = 561
    Height = 27
    ItemHeight = 19
    TabOrder = 1
    OnSelect = cbProdutoSelect
  end
  object txtQtd: TLabeledEdit
    Left = 24
    Top = 152
    Width = 121
    Height = 27
    EditLabel.Width = 76
    EditLabel.Height = 19
    EditLabel.Caption = 'Quantidade'
    TabOrder = 2
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 208
    Width = 1089
    Height = 377
    DataSource = DataSource1
    TabOrder = 3
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o do pack'
        Width = 500
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Produto'
        Width = 350
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'Quantidade'
        Width = 100
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 160
    Top = 144
    Width = 137
    Height = 41
    Caption = 'Gravar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 304
    Top = 144
    Width = 137
    Height = 41
    Caption = 'Pesquisar'
    TabOrder = 5
    OnClick = Button2Click
  end
  object MainMenu1: TMainMenu
    Left = 848
    Top = 64
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qrCons
    Left = 680
    Top = 64
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 672
    Top = 104
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 744
    Top = 112
  end
  object qrCombo: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 624
    Top = 24
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 776
    Top = 64
  end
end
