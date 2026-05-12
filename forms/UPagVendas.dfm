object pagVendas: TpagVendas
  Left = 192
  Top = 125
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Vendas '
  ClientHeight = 415
  ClientWidth = 748
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 24
    Top = 24
    Width = 705
    Height = 361
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Caption = 'Caixa'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'dataCadastro'
        Title.Caption = 'Data Venda'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'hora'
        Title.Caption = 'Hora'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id_venda'
        Title.Caption = 'CV'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Produto'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'qtd'
        Title.Caption = 'QTD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoVenda'
        Title.Caption = 'P. Venda'
        Width = 80
        Visible = True
      end>
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 320
    Top = 16
  end
  object MainMenu1: TMainMenu
    Left = 552
    Top = 48
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 512
    Top = 56
  end
end
