object selecionarTipoEstorno: TselecionarTipoEstorno
  Left = 365
  Top = 132
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Substituir Produto'
  ClientHeight = 595
  ClientWidth = 783
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'Calibri'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 23
  object Button1: TButton
    Left = 776
    Top = 96
    Width = 185
    Height = 49
    Caption = 'Substituir Produto'
    TabOrder = 0
    Visible = False
  end
  object Button2: TButton
    Left = 920
    Top = -24
    Width = 185
    Height = 49
    Caption = 'Estornar Item'
    TabOrder = 1
    Visible = False
    OnClick = Button2Click
  end
  object txtCV: TLabeledEdit
    Left = 24
    Top = 24
    Width = 121
    Height = 27
    EditLabel.Width = 17
    EditLabel.Height = 19
    EditLabel.Caption = 'CV'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object txtProduto: TLabeledEdit
    Left = 24
    Top = 72
    Width = 369
    Height = 27
    EditLabel.Width = 57
    EditLabel.Height = 19
    EditLabel.Caption = 'Produto'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
  end
  object txtQuantidade: TLabeledEdit
    Left = 400
    Top = 72
    Width = 113
    Height = 27
    EditLabel.Width = 80
    EditLabel.Height = 19
    EditLabel.Caption = 'Quantidade'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object txtTotal: TLabeledEdit
    Left = 639
    Top = 72
    Width = 114
    Height = 27
    EditLabel.Width = 34
    EditLabel.Height = 19
    EditLabel.Caption = 'Total'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 5
  end
  object txtTotalV: TLabeledEdit
    Left = 24
    Top = 408
    Width = 178
    Height = 31
    EditLabel.Width = 114
    EditLabel.Height = 23
    EditLabel.Caption = 'Total da Venda'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 6
  end
  object txtPV: TLabeledEdit
    Left = 520
    Top = 72
    Width = 113
    Height = 27
    EditLabel.Width = 78
    EditLabel.Height = 19
    EditLabel.Caption = 'P. de Venda'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 117
    Width = 729
    Height = 92
    DataSource = DataSource1
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 8
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'forma'
        Title.Caption = 'Forma'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Valor'
        Width = 80
        Visible = True
      end>
  end
  object txtProd: TLabeledEdit
    Left = 24
    Top = 232
    Width = 249
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 64
    EditLabel.Height = 23
    EditLabel.Caption = 'Produto'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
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
    OnChange = txtProdChange
    OnKeyPress = txtProdKeyPress
  end
  object DBGrid5: TDBGrid
    Left = 298
    Top = 220
    Width = 455
    Height = 149
    DataSource = DataSource2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 10
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = [fsBold]
    OnKeyPress = DBGrid5KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Width = 350
        Visible = True
      end>
  end
  object txtPrecoVenda: TLabeledEdit
    Left = 24
    Top = 286
    Width = 121
    Height = 27
    EditLabel.Width = 103
    EditLabel.Height = 23
    EditLabel.Caption = 'Pre'#231'o. Venda'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 11
  end
  object txtQtdAtual: TLabeledEdit
    Left = 152
    Top = 286
    Width = 121
    Height = 27
    EditLabel.Width = 85
    EditLabel.Height = 23
    EditLabel.Caption = 'QTD. Atual'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 12
  end
  object txtQtd: TLabeledEdit
    Left = 24
    Top = 341
    Width = 121
    Height = 27
    EditLabel.Width = 92
    EditLabel.Height = 23
    EditLabel.Caption = 'Quantidade'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 13
    OnChange = txtQtdChange
  end
  object Button3: TButton
    Left = 24
    Top = 520
    Width = 185
    Height = 49
    Caption = 'Substituir Produto'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
    OnClick = Button3Click
  end
  object txtTT: TLabeledEdit
    Left = 152
    Top = 340
    Width = 121
    Height = 27
    EditLabel.Width = 38
    EditLabel.Height = 23
    EditLabel.Caption = 'Total'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
  end
  object txtAT: TLabeledEdit
    Left = 215
    Top = 408
    Width = 178
    Height = 31
    EditLabel.Width = 160
    EditLabel.Height = 23
    EditLabel.Caption = 'Total da Venda Atual'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 16
  end
  object txtRT: TLabeledEdit
    Left = 408
    Top = 408
    Width = 178
    Height = 31
    EditLabel.Width = 151
    EditLabel.Height = 23
    EditLabel.Caption = 'Receber do Cliente'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 17
  end
  object txtDin: TLabeledEdit
    Left = 24
    Top = 467
    Width = 177
    Height = 31
    EditLabel.Width = 69
    EditLabel.Height = 23
    EditLabel.Caption = 'Dinheiro'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    Enabled = False
    ReadOnly = True
    TabOrder = 18
  end
  object txtCC: TLabeledEdit
    Left = 216
    Top = 467
    Width = 177
    Height = 31
    EditLabel.Width = 109
    EditLabel.Height = 23
    EditLabel.Caption = 'C.Cr'#233'dito (F7)'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    TabOrder = 19
    OnChange = txtCCChange
    OnKeyPress = txtCCKeyPress
  end
  object txtCD: TLabeledEdit
    Left = 408
    Top = 467
    Width = 177
    Height = 31
    EditLabel.Width = 104
    EditLabel.Height = 23
    EditLabel.Caption = 'C.D'#233'bito (F8)'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    TabOrder = 20
    OnChange = txtCDChange
    OnKeyPress = txtCDKeyPress
  end
  object txtPS: TEdit
    Left = 688
    Top = 424
    Width = 121
    Height = 31
    TabOrder = 21
    Visible = False
  end
  object MainMenu1: TMainMenu
    Left = 912
    Top = 144
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 912
    Top = 200
  end
  object qrF: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 432
    Top = 8
  end
  object DataSource1: TDataSource
    DataSet = qrF
    Left = 472
    Top = 8
  end
  object qrComboProduto: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 336
    Top = 16
  end
  object qrProd: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 704
    Top = 544
  end
  object DataSource2: TDataSource
    DataSet = qrProd
    Left = 504
    Top = 536
  end
  object qrBalde: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 544
    Top = 544
  end
  object qrQtdAtual: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 584
    Top = 536
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 672
    Top = 544
  end
  object qrEstoque: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 624
    Top = 536
  end
  object qrCaixa: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 264
    Top = 16
  end
end
