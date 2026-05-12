object controleMesa: TcontroleMesa
  Left = 123
  Top = 113
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Controle de Mesas'
  ClientHeight = 664
  ClientWidth = 1366
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = [fsBold]
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 18
  object Label1: TLabel
    Left = 21
    Top = 108
    Width = 34
    Height = 18
    Caption = 'Mesa'
  end
  object GroupBox1: TGroupBox
    Left = 23
    Top = 14
    Width = 570
    Height = 91
    Caption = 'Filtro'
    TabOrder = 0
    object Label3: TLabel
      Left = 165
      Top = 23
      Width = 61
      Height = 18
      Caption = 'Data Final'
    end
    object Label4: TLabel
      Left = 22
      Top = 22
      Width = 68
      Height = 18
      Caption = 'Data Inicial'
    end
    object txtDt1: TDateTimePicker
      Left = 22
      Top = 40
      Width = 137
      Height = 27
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Calibri'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object txtdt2: TDateTimePicker
      Left = 165
      Top = 40
      Width = 137
      Height = 27
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Calibri'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Button1: TButton
      Left = 312
      Top = 40
      Width = 89
      Height = 25
      Caption = 'Pesquisar'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 408
      Top = 40
      Width = 89
      Height = 25
      Caption = 'Impress'#227'o'
      TabOrder = 3
      OnClick = Button2Click
    end
  end
  object DBGrid1: TDBGrid
    Left = 28
    Top = 320
    Width = 1069
    Height = 334
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'dataCadastro'
        Title.Caption = 'Data'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'mesa'
        Title.Caption = 'Mesa'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nome_mesa'
        Title.Caption = 'Cliente'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Produto'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'QTD'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'peso'
        Title.Caption = 'Peso'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoVenda'
        Title.Caption = 'P.Venda'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'desconto'
        Title.Caption = 'Desconto'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'total'
        Title.Caption = 'Total'
        Visible = True
      end>
  end
  object txtMesa: TEdit
    Left = 21
    Top = 125
    Width = 76
    Height = 26
    TabOrder = 2
    OnChange = txtMesaChange
  end
  object DBGrid2: TDBGrid
    Left = 21
    Top = 156
    Width = 420
    Height = 143
    DataSource = DataSource2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    OnCellClick = DBGrid2CellClick
    OnDblClick = DBGrid2DblClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'mesa'
        Title.Caption = 'Mesa'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'total'
        Title.Caption = 'Total'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'Quantidade'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'media'
        Title.Caption = 'M'#233'dia'
        Width = 100
        Visible = True
      end>
  end
  object txtTotal: TLabeledEdit
    Left = 448
    Top = 173
    Width = 121
    Height = 26
    EditLabel.Width = 67
    EditLabel.Height = 18
    EditLabel.Caption = 'Total Geral'
    ReadOnly = True
    TabOrder = 4
  end
  object txtQtd: TLabeledEdit
    Left = 448
    Top = 221
    Width = 121
    Height = 26
    EditLabel.Width = 110
    EditLabel.Height = 18
    EditLabel.Caption = 'Quantidade Geral'
    ReadOnly = True
    TabOrder = 5
  end
  object txtMedia: TLabeledEdit
    Left = 448
    Top = 269
    Width = 121
    Height = 26
    EditLabel.Width = 77
    EditLabel.Height = 18
    EditLabel.Caption = 'M'#233'dia Geral'
    ReadOnly = True
    TabOrder = 6
  end
  object MainMenu1: TMainMenu
    Left = 808
    Top = 16
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 856
    Top = 208
  end
  object qrCombo2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 840
    Top = 32
  end
  object DataSource1: TDataSource
    DataSet = qrM1
    Left = 856
    Top = 96
  end
  object DataSource2: TDataSource
    DataSet = qrM
    Left = 648
    Top = 16
  end
  object qrM: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 800
    Top = 216
  end
  object qrM1: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 656
    Top = 128
  end
end
