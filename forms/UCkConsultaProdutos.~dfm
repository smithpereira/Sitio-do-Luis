object CKConsProd: TCKConsProd
  Left = 184
  Top = 110
  Align = alCustom
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Selecionar Produtos'
  ClientHeight = 589
  ClientWidth = 1146
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 16
    Top = 64
    Width = 36
    Height = 19
    Caption = 'Caixa'
  end
  object Label2: TLabel
    Left = 472
    Top = 112
    Width = 133
    Height = 19
    Caption = 'Produtos associados'
  end
  object Label3: TLabel
    Left = 472
    Top = 56
    Width = 36
    Height = 19
    Caption = 'Caixa'
  end
  object Button1: TButton
    Left = 16
    Top = 8
    Width = 153
    Height = 41
    Caption = 'Selecionar Todos'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 744
    Top = 272
    Width = 121
    Height = 44
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -31
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = 'Edit1'
    Visible = False
  end
  object Edit2: TEdit
    Left = 736
    Top = 216
    Width = 121
    Height = 37
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 192
    Width = 441
    Height = 313
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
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
  object txtProduto: TLabeledEdit
    Left = 16
    Top = 144
    Width = 345
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 138
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do Produto'
    TabOrder = 4
    OnChange = txtProdutoChange
  end
  object BitBtn1: TBitBtn
    Left = 176
    Top = 8
    Width = 153
    Height = 41
    Caption = 'Desmarcar Todos'
    TabOrder = 5
    OnClick = BitBtn1Click
  end
  object cbCaixa: TComboBox
    Left = 16
    Top = 88
    Width = 177
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 6
  end
  object Button2: TButton
    Left = 16
    Top = 528
    Width = 145
    Height = 41
    Caption = 'Salvar'
    TabOrder = 7
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 304
    Top = 528
    Width = 153
    Height = 41
    Caption = 'Salvar Todos Caixa'
    TabOrder = 8
    OnClick = Button3Click
  end
  object DBGrid2: TDBGrid
    Left = 472
    Top = 136
    Width = 641
    Height = 433
    DataSource = DataSource2
    TabOrder = 9
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid2DblClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'caixa'
        Title.Alignment = taCenter
        Title.Caption = 'Caixa'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Descri'#231#227'o do produto'
        Width = 400
        Visible = True
      end>
  end
  object cbCaixaC: TComboBox
    Left = 472
    Top = 80
    Width = 233
    Height = 28
    Style = csOwnerDrawFixed
    ItemHeight = 22
    TabOrder = 10
    OnSelect = cbCaixaCSelect
    Items.Strings = (
      ''
      'MATRIZ'
      'MATRIZ 2'
      'FILIAL'
      'FILIAL 2'
      'ZE DELIVERY')
  end
  object txtProd1: TLabeledEdit
    Left = 712
    Top = 80
    Width = 401
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 138
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do Produto'
    TabOrder = 11
    OnChange = txtProd1Change
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1112
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 1104
    Top = 40
  end
  object qr2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1056
    Top = 64
  end
  object Timer1: TTimer
    Left = 1112
    Top = 56
  end
  object MainMenu1: TMainMenu
    Left = 1048
    Top = 24
    object Fecha1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fecha1Click
    end
  end
  object qr3: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1072
    Top = 8
  end
  object QR4: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1040
    Top = 65528
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1088
    Top = 96
  end
  object DataSource2: TDataSource
    DataSet = qrC
    Left = 624
  end
  object qrC: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 584
    Top = 8
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 376
    Top = 80
  end
  object qrCaixas: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 376
    Top = 32
  end
end
