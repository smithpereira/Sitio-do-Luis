object validaCombo: TvalidaCombo
  Left = 322
  Top = 154
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Produtos '
  ClientHeight = 436
  ClientWidth = 554
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object combo: TLabeledEdit
    Left = 24
    Top = 40
    Width = 505
    Height = 26
    EditLabel.Width = 48
    EditLabel.Height = 19
    EditLabel.Caption = 'Combo'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 80
    Width = 505
    Height = 313
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Produto'
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'qtd'
        Title.Caption = 'QTD'
        Visible = True
      end>
  end
  object MainMenu1: TMainMenu
    Left = 560
    Top = 56
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 472
    Top = 112
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 304
    Top = 8
  end
end
