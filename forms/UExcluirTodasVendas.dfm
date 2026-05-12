object excluirVendas: TexcluirVendas
  Left = 552
  Top = 297
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Excluir todas as vendas '
  ClientHeight = 175
  ClientWidth = 316
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 24
    Top = 16
    Width = 112
    Height = 19
    Caption = 'Data da Exclus'#227'o'
  end
  object txtDt1: TDateTimePicker
    Left = 24
    Top = 40
    Width = 257
    Height = 27
    Date = 45691.369829525470000000
    Time = 45691.369829525470000000
    TabOrder = 0
  end
  object Button1: TButton
    Left = 24
    Top = 88
    Width = 257
    Height = 41
    Caption = 'Excluir'
    TabOrder = 1
    OnClick = Button1Click
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 176
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 208
  end
  object MainMenu1: TMainMenu
    Left = 48
    Top = 8
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
end
