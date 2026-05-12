object subsProduto: TsubsProduto
  Left = 39
  Top = 129
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Substitui'#231#245'es de Produto'
  ClientHeight = 654
  ClientWidth = 976
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 18
  object GroupBox1: TGroupBox
    Left = 9
    Top = 9
    Width = 1320
    Height = 128
    Caption = 'Filtros'
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 20
      Width = 33
      Height = 18
      Caption = 'Caixa'
    end
    object Label3: TLabel
      Left = 176
      Top = 16
      Width = 47
      Height = 18
      Caption = 'Usu'#225'rio'
    end
    object Label4: TLabel
      Left = 352
      Top = 18
      Width = 105
      Height = 18
      Caption = 'Produto Anterior'
    end
    object Label5: TLabel
      Left = 26
      Top = 94
      Width = 68
      Height = 18
      Caption = 'Data Inicial'
    end
    object Label6: TLabel
      Left = 297
      Top = 94
      Width = 61
      Height = 18
      Caption = 'Data Final'
    end
    object Label7: TLabel
      Left = 24
      Top = 67
      Width = 68
      Height = 18
      Caption = 'Data Inicial'
    end
    object Label8: TLabel
      Left = 296
      Top = 67
      Width = 61
      Height = 18
      Caption = 'Data Final'
    end
    object TLabel
      Left = 608
      Top = 16
      Width = 86
      Height = 18
      Caption = 'Produto Atual'
    end
    object cbCaixa: TComboBox
      Left = 24
      Top = 37
      Width = 145
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 0
      Items.Strings = (
        ''
        'MATRIZ'
        'MATRIZ 2'
        'FILIAL'
        'FILIAL 2'
        'ZE DELIVERY')
    end
    object cbUsuario: TComboBox
      Left = 176
      Top = 37
      Width = 169
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 1
    end
    object cbProdutoAnt: TComboBox
      Left = 352
      Top = 37
      Width = 249
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 2
    end
    object Button1: TButton
      Left = 568
      Top = 72
      Width = 289
      Height = 41
      Caption = 'Filtrar'
      TabOrder = 3
      OnClick = Button1Click
    end
    object txtDt1: TDateTimePicker
      Left = 24
      Top = 85
      Width = 255
      Height = 26
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Calibri'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object txtdt2: TDateTimePicker
      Left = 296
      Top = 85
      Width = 265
      Height = 26
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Calibri'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 151
    Width = 1009
    Height = 474
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'dataCadastro'
        Title.Alignment = taCenter
        Title.Caption = 'Data'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'hora'
        Title.Alignment = taCenter
        Title.Caption = 'Hora'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Alignment = taCenter
        Title.Caption = 'Caixa'
        Width = 70
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'cv'
        Title.Alignment = taCenter
        Title.Caption = 'CV'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'total_venda'
        Title.Alignment = taCenter
        Title.Caption = 'T. Vd'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto_ant'
        Title.Alignment = taCenter
        Title.Caption = 'Produto Anterior'
        Width = 140
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'qtd_ant'
        Title.Alignment = taCenter
        Title.Caption = 'QTD'
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'preco_venda_ant'
        Title.Alignment = taCenter
        Title.Caption = 'P.V'
        Width = 60
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'tpan'
        Title.Alignment = taCenter
        Title.Caption = 'Total'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto_atual'
        Title.Alignment = taCenter
        Title.Caption = 'Produto Atual'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'qtd_atual'
        Title.Alignment = taCenter
        Title.Caption = 'QTD'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'preco_atual'
        Title.Alignment = taCenter
        Title.Caption = 'P.V'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'tpa'
        Title.Alignment = taCenter
        Title.Caption = 'Total'
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'usuario'
        Title.Alignment = taCenter
        Title.Caption = 'Usu'#225'rio'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'a_receber'
        Title.Caption = 'Receber'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'troco'
        Title.Alignment = taCenter
        Title.Caption = 'Troco'
        Width = 80
        Visible = True
      end>
  end
  object cbProdutoAt: TComboBox
    Left = 616
    Top = 45
    Width = 249
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 2
  end
  object MainMenu1: TMainMenu
    Left = 152
    Top = 16
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1016
    Top = 8
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1081
    Top = 129
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 680
    Top = 456
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 872
    Top = 8
  end
end
