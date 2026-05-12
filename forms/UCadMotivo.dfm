object cadMotivo: TcadMotivo
  Left = 533
  Top = 218
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Cadastro de Motivos'
  ClientHeight = 509
  ClientWidth = 636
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
  object txtDesc: TLabeledEdit
    Left = 24
    Top = 32
    Width = 585
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 64
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object Button1: TButton
    Left = 24
    Top = 64
    Width = 113
    Height = 33
    Caption = 'Gravar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 144
    Top = 64
    Width = 113
    Height = 33
    Caption = 'Excluir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 264
    Top = 64
    Width = 113
    Height = 33
    Caption = 'Consultar'
    TabOrder = 3
    OnClick = Button3Click
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 120
    Width = 585
    Height = 329
    DataSource = DataSource1
    TabOrder = 4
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
        Title.Caption = 'Descri'#231#227'o'
        Width = 500
        Visible = True
      end>
  end
  object MainMenu1: TMainMenu
    Left = 776
    Top = 152
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 472
    Top = 88
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 440
    Top = 96
  end
  object DataSource1: TDataSource
    DataSet = qrCons
    Left = 312
    Top = 176
  end
end
