object config: Tconfig
  Left = 244
  Top = 243
  Width = 909
  Height = 590
  Caption = 'config'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 32
    Top = 16
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 32
    Top = 120
    Width = 785
    Height = 297
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
  end
  object Button2: TButton
    Left = 368
    Top = 32
    Width = 273
    Height = 41
    Caption = 'Button2'
    TabOrder = 2
    OnClick = Button2Click
  end
  object qr: TZQuery
    Connection = dm.bancoVitoria
    Params = <>
    Left = 200
    Top = 40
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 248
    Top = 48
  end
  object qrManter: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 304
    Top = 40
  end
end
