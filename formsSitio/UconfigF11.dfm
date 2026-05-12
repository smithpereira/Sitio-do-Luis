object configF11: TconfigF11
  Left = 192
  Top = 125
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Configura'#231#227'o F11'
  ClientHeight = 421
  ClientWidth = 522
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
    Top = 16
    Width = 36
    Height = 19
    Caption = 'Caixa'
  end
  object Label2: TLabel
    Left = 176
    Top = 15
    Width = 33
    Height = 19
    Caption = 'Ativo'
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 80
    Width = 385
    Height = 305
    DataSource = DataSource2
    TabOrder = 0
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ativo'
        Title.Caption = 'Ativo'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Caption = 'Caixa'
        Width = 100
        Visible = True
      end>
  end
  object cbCaixa: TComboBox
    Left = 24
    Top = 35
    Width = 145
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 1
  end
  object cbAtivo: TComboBox
    Left = 176
    Top = 35
    Width = 145
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 2
    Items.Strings = (
      'SIM'
      'N'#195'O')
  end
  object Button1: TButton
    Left = 336
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Gravar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 424
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Alterar'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 424
    Top = 64
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 5
    OnClick = Button3Click
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 520
    Top = 112
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 544
    Top = 64
  end
  object DataSource2: TDataSource
    DataSet = qrCons
    Left = 512
    Top = 152
  end
  object MainMenu1: TMainMenu
    Left = 448
    Top = 176
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrB2: TZQuery
    Connection = dm.banco2
    Params = <>
    Left = 248
    Top = 8
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 448
    Top = 128
  end
end
