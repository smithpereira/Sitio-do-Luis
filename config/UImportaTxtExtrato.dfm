object importaTxtExtrato: TimportaTxtExtrato
  Left = 116
  Top = 263
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Importa'#231#227'o Extrato Banc'#225'rio'
  ClientHeight = 499
  ClientWidth = 1253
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
    Left = 688
    Top = 11
    Width = 63
    Height = 19
    Caption = 'Categoria'
  end
  object Button3: TButton
    Left = 347
    Top = 38
    Width = 54
    Height = 28
    Caption = '...'
    TabOrder = 0
    OnClick = Button3Click
  end
  object Edit1: TEdit
    Left = 16
    Top = 40
    Width = 321
    Height = 27
    ReadOnly = True
    TabOrder = 1
  end
  object ProgressBar1: TProgressBar
    Left = 16
    Top = 16
    Width = 233
    Height = 17
    TabOrder = 2
  end
  object Button4: TButton
    Left = 16
    Top = 75
    Width = 105
    Height = 33
    Caption = 'Importar'
    TabOrder = 3
    OnClick = Button4Click
  end
  object rbItau: TRadioButton
    Left = 352
    Top = 16
    Width = 57
    Height = 17
    Caption = 'Ita'#250
    TabOrder = 4
  end
  object rbBradesco: TRadioButton
    Left = 264
    Top = 16
    Width = 89
    Height = 17
    Caption = 'Bradesco'
    TabOrder = 5
  end
  object cbCat: TComboBox
    Left = 688
    Top = 32
    Width = 225
    Height = 27
    Style = csDropDownList
    ItemHeight = 19
    TabOrder = 6
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 115
    Width = 713
    Height = 456
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 7
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ativo'
        Title.Caption = 'Selecionar'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o do Produto'
        Width = 300
        Visible = True
      end>
  end
  object OpenDialog1: TOpenDialog
    Left = 1072
    Top = 72
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1072
    Top = 40
  end
  object MainMenu1: TMainMenu
    Left = 1112
    Top = 48
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1120
    Top = 24
  end
  object DataSource1: TDataSource
    DataSet = qrCons
    Left = 1072
    Top = 8
  end
end
