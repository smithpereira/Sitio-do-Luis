object cliente: Tcliente
  Left = 273
  Top = 118
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Cliente'
  ClientHeight = 284
  ClientWidth = 426
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object DBGrid1: TDBGrid
    Left = 24
    Top = 64
    Width = 369
    Height = 185
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'Nome'
        Width = 300
        Visible = True
      end>
  end
  object txtnome: TLabeledEdit
    Left = 25
    Top = 29
    Width = 233
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 114
    EditLabel.Height = 19
    EditLabel.Caption = 'Nome do Cliente'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -16
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    TabOrder = 1
    OnChange = txtnomeChange
    OnKeyPress = txtnomeKeyPress
  end
  object Button1: TButton
    Left = 264
    Top = 24
    Width = 75
    Height = 33
    Caption = 'Gravar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object MainMenu1: TMainMenu
    Left = 400
    Top = 8
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 160
    Top = 120
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 296
    Top = 40
  end
  object qrB2: TZQuery
    Connection = dm.banco2
    Params = <>
    Left = 248
  end
end
