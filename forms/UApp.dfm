object Form1: TForm1
  Left = 334
  Top = 175
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Atualizar Ambiente Remoto'
  ClientHeight = 86
  ClientWidth = 208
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
  object Button1: TButton
    Left = 16
    Top = 24
    Width = 169
    Height = 41
    Caption = 'Atualizar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = Button1Click
  end
  object MainMenu1: TMainMenu
    Left = 120
    Top = 40
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 104
    Top = 16
  end
  object qrRemote: TZQuery
    Connection = dm.bancoRemoto
    Params = <>
    Left = 248
    Top = 16
  end
end
