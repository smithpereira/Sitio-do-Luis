object configTick: TconfigTick
  Left = 283
  Top = 123
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Configura'#231#227'o de Tickets'
  ClientHeight = 421
  ClientWidth = 1356
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 19
  object txtProd: TLabeledEdit
    Left = 24
    Top = 88
    Width = 209
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 138
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do Produto'
    TabOrder = 0
    OnChange = txtProdChange
    OnKeyPress = txtProdKeyPress
  end
  object DBGrid1: TDBGrid
    Left = 248
    Top = 56
    Width = 377
    Height = 153
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Width = 300
        Visible = True
      end>
  end
  object txtSigla: TLabeledEdit
    Left = 24
    Top = 136
    Width = 209
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 31
    EditLabel.Height = 19
    EditLabel.Caption = 'Sigla'
    MaxLength = 4
    TabOrder = 2
    OnKeyPress = txtSiglaKeyPress
  end
  object txtNini: TLabeledEdit
    Left = 24
    Top = 184
    Width = 209
    Height = 27
    EditLabel.Width = 94
    EditLabel.Height = 19
    EditLabel.Caption = 'N'#250'mero Inicial'
    TabOrder = 3
  end
  object DBGrid2: TDBGrid
    Left = 16
    Top = 280
    Width = 881
    Height = 385
    DataSource = DataSource2
    TabOrder = 4
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid2DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Produto'
        Width = 300
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'sigla'
        Title.Alignment = taCenter
        Title.Caption = 'Sigla'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'nIni'
        Title.Alignment = taCenter
        Title.Caption = 'N'#186' Inicial'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Caption = 'Caixa'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'cont'
        Title.Caption = 'N'#250'mero Atual'
        Width = 100
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 24
    Top = 228
    Width = 105
    Height = 34
    Caption = 'Gravar'
    TabOrder = 5
    OnClick = Button1Click
  end
  object txtIdproduto: TEdit
    Left = 696
    Top = 144
    Width = 121
    Height = 27
    TabOrder = 6
    Visible = False
  end
  object Button2: TButton
    Left = 136
    Top = 228
    Width = 105
    Height = 34
    Caption = 'Consultar'
    TabOrder = 7
    OnClick = Button2Click
  end
  object txtId: TEdit
    Left = 800
    Top = 136
    Width = 121
    Height = 27
    TabOrder = 8
    Visible = False
  end
  object Button3: TButton
    Left = 248
    Top = 228
    Width = 105
    Height = 34
    Caption = 'Alterar'
    TabOrder = 9
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 360
    Top = 228
    Width = 105
    Height = 34
    Caption = 'Excluir'
    TabOrder = 10
    OnClick = Button4Click
  end
  object txtObs: TLabeledEdit
    Left = 24
    Top = 34
    Width = 209
    Height = 27
    EditLabel.Width = 77
    EditLabel.Height = 19
    EditLabel.Caption = 'Observa'#231#227'o'
    Enabled = False
    MaxLength = 40
    TabOrder = 11
    OnExit = txtObsExit
    OnKeyPress = txtObsKeyPress
  end
  object cbObs: TCheckBox
    Left = 136
    Top = 16
    Width = 97
    Height = 17
    Caption = 'Alterar Obs'
    TabOrder = 12
    OnClick = cbObsClick
  end
  object MainMenu1: TMainMenu
    Left = 792
    Top = 80
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 648
    Top = 40
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 648
    Top = 96
  end
  object qrA: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 520
    Top = 176
  end
  object DataSource2: TDataSource
    DataSet = qr2
    Left = 328
    Top = 288
  end
  object qr2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 544
    Top = 200
  end
  object qrCf: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 264
    Top = 24
  end
  object qrw: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 336
    Top = 24
  end
  object qrAB2: TZQuery
    Connection = dm.banco2
    Params = <>
    Left = 416
    Top = 24
  end
end
