object ativarDesativarClientes: TativarDesativarClientes
  Left = 504
  Top = 156
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Ativar / Desativar Clientes'
  ClientHeight = 569
  ClientWidth = 527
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
  object txtNome: TLabeledEdit
    Left = 16
    Top = 32
    Width = 225
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 38
    EditLabel.Height = 19
    EditLabel.Caption = 'Nome'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = []
    EditLabel.ParentFont = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnChange = txtNomeChange
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 72
    Width = 489
    Height = 465
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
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
        FieldName = 'ativo'
        Title.Caption = 'Sel.'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'Nome'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'status'
        Title.Caption = 'Ativo'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'func'
        Title.Caption = 'Func.'
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 256
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Todos'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 385
    Top = 3
    Width = 118
    Height = 25
    Caption = 'Ativar Todos'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 384
    Top = 35
    Width = 119
    Height = 25
    Caption = 'Desativar Todos'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Calibri'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = Button3Click
  end
  object MainMenu1: TMainMenu
    Left = 472
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 272
    Top = 65528
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 360
    Top = 65520
  end
  object qrB2: TZQuery
    Connection = dm.banco2
    Params = <>
    Left = 192
    Top = 8
  end
end
