object itensVenda: TitensVenda
  Left = 442
  Top = 103
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Itens da Venda'
  ClientHeight = 482
  ClientWidth = 673
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'Calibri'
  Font.Style = [fsBold]
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 23
  object DBGrid1: TDBGrid
    Left = 24
    Top = 88
    Width = 625
    Height = 353
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 0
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
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'QTD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'peso'
        Title.Caption = 'Peso'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoCompra'
        Title.Caption = 'P.Compra'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoVenda'
        Title.Caption = 'P.Venda'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'desconto'
        Title.Caption = 'Desconto'
        Width = 80
        Visible = True
      end>
  end
  object txtCV: TLabeledEdit
    Left = 24
    Top = 37
    Width = 121
    Height = 31
    EditLabel.Width = 21
    EditLabel.Height = 23
    EditLabel.Caption = 'CV'
    Enabled = False
    TabOrder = 1
  end
  object txtNome: TLabeledEdit
    Left = 152
    Top = 37
    Width = 353
    Height = 31
    EditLabel.Width = 133
    EditLabel.Height = 23
    EditLabel.Caption = 'Nome do Cliente'
    Enabled = False
    TabOrder = 2
  end
  object MainMenu1: TMainMenu
    Left = 600
    Top = 40
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrC: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 536
    Top = 16
  end
  object DataSource1: TDataSource
    DataSet = qrC
    Left = 544
    Top = 48
  end
end
