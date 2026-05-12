object configCombo: TconfigCombo
  Left = 2
  Top = 118
  Align = alClient
  BorderIcons = [biSystemMenu]
  BorderStyle = bsNone
  Caption = 'Config Combo'
  ClientHeight = 607
  ClientWidth = 1360
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object txtDescr: TLabeledEdit
    Left = 24
    Top = 32
    Width = 305
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 65
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object txtPCompra: TLabeledEdit
    Left = 24
    Top = 80
    Width = 145
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 117
    EditLabel.Height = 19
    EditLabel.Caption = 'Pre'#231'o de Compra'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 123
    Width = 441
    Height = 350
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'sel'
        Title.Caption = 'Selecionar'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o do Produto'
        Width = 300
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 24
    Top = 488
    Width = 105
    Height = 41
    Caption = 'Salvar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object DBGrid2: TDBGrid
    Left = 488
    Top = 72
    Width = 697
    Height = 297
    DataSource = DataSource2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 4
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    OnDblClick = pdv
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'precoVenda'
        Title.Caption = 'Valor'
        Visible = True
      end>
  end
  object txtPesq: TLabeledEdit
    Left = 488
    Top = 32
    Width = 305
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 65
    EditLabel.Height = 19
    EditLabel.Caption = 'Pesquisar'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnChange = txtPesqChange
  end
  object DBGrid3: TDBGrid
    Left = 488
    Top = 384
    Width = 697
    Height = 241
    DataSource = DataSource3
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 6
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o do Produto'
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -15
        Title.Font.Name = 'Calibri'
        Title.Font.Style = [fsBold]
        Width = 300
        Visible = True
      end>
  end
  object txtId: TLabeledEdit
    Left = 1016
    Top = 34
    Width = 81
    Height = 26
    EditLabel.Width = 43
    EditLabel.Height = 18
    EditLabel.Caption = 'C'#243'digo'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -15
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
    TabOrder = 7
  end
  object Button2: TButton
    Left = 1109
    Top = 32
    Width = 75
    Height = 28
    Caption = 'Excluir'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = Button2Click
  end
  object txtPrecoVenda: TLabeledEdit
    Left = 184
    Top = 80
    Width = 145
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 106
    EditLabel.Height = 19
    EditLabel.Caption = 'Pre'#231'o de Venda'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 9
  end
  object MainMenu1: TMainMenu
    Left = 728
    Top = 8
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qrConsProd
    Left = 768
  end
  object qrConsProd: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 696
    Top = 8
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1240
    Top = 80
  end
  object qrConsAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 648
  end
  object qrPesq: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1240
    Top = 24
  end
  object DataSource2: TDataSource
    DataSet = qrPesq
    Left = 1208
    Top = 24
  end
  object qrProd: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1200
    Top = 80
  end
  object DataSource3: TDataSource
    DataSet = qrProd
    Left = 1240
    Top = 112
  end
end
