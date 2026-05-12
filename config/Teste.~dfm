object Form3: TForm3
  Left = 363
  Top = 153
  Width = 977
  Height = 677
  Caption = 'Form3'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -20
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 25
  object Label1: TLabel
    Left = 24
    Top = 16
    Width = 52
    Height = 25
    Caption = 'Nome'
  end
  object Label2: TLabel
    Left = 32
    Top = 96
    Width = 46
    Height = 25
    Caption = 'Valor'
  end
  object txtNome: TEdit
    Left = 32
    Top = 48
    Width = 281
    Height = 33
    TabOrder = 0
    OnKeyPress = txtNomeKeyPress
  end
  object txtValor: TEdit
    Left = 32
    Top = 128
    Width = 273
    Height = 33
    TabOrder = 1
    OnKeyPress = txtValorKeyPress
  end
  object Button1: TButton
    Left = 24
    Top = 176
    Width = 289
    Height = 49
    Caption = 'Salvar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 248
    Width = 769
    Height = 345
    DataSource = DataSource1
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -20
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'Nome'
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Valor'
        Width = 120
        Visible = True
      end>
  end
  object query: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 808
    Top = 24
  end
  object DataSource1: TDataSource
    DataSet = queryConsulta
    Left = 632
    Top = 176
  end
  object queryConsulta: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 624
    Top = 128
  end
end
