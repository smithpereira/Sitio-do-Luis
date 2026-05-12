object hugo: Thugo
  Left = 179
  Top = 144
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Baixa cobran'#231'as - asaas'
  ClientHeight = 808
  ClientWidth = 1592
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 18
  object btnImportar: TButton
    Left = 16
    Top = 16
    Width = 129
    Height = 33
    Caption = 'Importar'
    TabOrder = 0
    OnClick = btnImportarClick
  end
  object StringGrid1: TStringGrid
    Left = 16
    Top = 64
    Width = 1545
    Height = 497
    TabOrder = 1
  end
  object txtTotal: TLabeledEdit
    Left = 16
    Top = 592
    Width = 241
    Height = 26
    EditLabel.Width = 65
    EditLabel.Height = 18
    EditLabel.Caption = 'Valor Total'
    ReadOnly = True
    TabOrder = 2
  end
  object Button1: TButton
    Left = 472
    Top = 16
    Width = 145
    Height = 33
    Caption = 'Salvar Importa'#231#227'o'
    TabOrder = 3
    OnClick = Button1Click
  end
  object cbZe: TComboBox
    Left = 312
    Top = 16
    Width = 145
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 4
    Items.Strings = (
      'ZE DELIVERY 1'
      'ZE DELIVERY 2')
  end
  object MainMenu1: TMainMenu
    Left = 1056
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 1088
    Top = 24
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 496
    Top = 32
  end
end
