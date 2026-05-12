object transmissao: Ttransmissao
  Left = 395
  Top = 239
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Transmiss'#227'o'
  ClientHeight = 182
  ClientWidth = 207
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
  object Label1: TLabel
    Left = 8
    Top = 26
    Width = 31
    Height = 19
    Caption = 'Data'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
  end
  object btnTrans: TButton
    Left = 8
    Top = 88
    Width = 185
    Height = 33
    Caption = 'Transmitir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = btnTransClick
  end
  object txtData: TEdit
    Left = 8
    Top = 48
    Width = 185
    Height = 27
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
  end
  object pb: TProgressBar
    Left = 0
    Top = 0
    Width = 209
    Height = 20
    Step = 30
    TabOrder = 2
  end
  object btnDesfazer: TButton
    Left = 8
    Top = 128
    Width = 185
    Height = 33
    Caption = 'Desfazer'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = btnDesfazerClick
  end
  object Button4: TButton
    Left = 144
    Top = 184
    Width = 121
    Height = 41
    Caption = 'Button4'
    TabOrder = 4
    Visible = False
  end
  object qrConsultar: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 64
    Top = 65528
  end
  object qrCadastrar: TZQuery
    Params = <>
    Left = 24
    Top = 65528
  end
  object MainMenu1: TMainMenu
    Left = 440
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrTrans: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 104
  end
  object qrCadastrar2: TZQuery
    Params = <>
    Left = 248
    Top = 65528
  end
  object qrConsultar2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 272
    Top = 48
  end
end
