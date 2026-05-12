object alterarFP: TalterarFP
  Left = 279
  Top = 145
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Alterar Forma de Pagamento'
  ClientHeight = 491
  ClientWidth = 419
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 23
  object Label1: TLabel
    Left = 24
    Top = 16
    Width = 38
    Height = 23
    Caption = 'Total'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 48
    Width = 369
    Height = 153
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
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
        FieldName = 'forma'
        Title.Caption = 'Forma'
        Width = 174
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Valor'
        Width = 150
        Visible = True
      end>
  end
  object txtDinheiro: TLabeledEdit
    Left = 20
    Top = 244
    Width = 121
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
    ReadOnly = True
    TabOrder = 1
  end
  object txtCC: TLabeledEdit
    Left = 19
    Top = 300
    Width = 121
    Height = 31
    EditLabel.Width = 74
    EditLabel.Height = 23
    EditLabel.Caption = 'C.Cr'#233'dito'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    TabOrder = 2
    OnChange = txtCCChange
    OnKeyPress = txtCCKeyPress
  end
  object txtCd: TLabeledEdit
    Left = 19
    Top = 356
    Width = 121
    Height = 31
    EditLabel.Width = 69
    EditLabel.Height = 23
    EditLabel.Caption = 'C.D'#233'bito'
    EditLabel.Font.Charset = ANSI_CHARSET
    EditLabel.Font.Color = clWindowText
    EditLabel.Font.Height = -19
    EditLabel.Font.Name = 'Calibri'
    EditLabel.Font.Style = [fsBold]
    EditLabel.ParentFont = False
    TabOrder = 3
    OnChange = txtCdChange
    OnKeyPress = txtCdKeyPress
  end
  object Button1: TButton
    Left = 168
    Top = 408
    Width = 169
    Height = 49
    Caption = 'Alterar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Calibri'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnClick = Button1Click
  end
  object MainMenu1: TMainMenu
    Left = 160
    Top = 56
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 304
    Top = 24
  end
  object DataSource1: TDataSource
    DataSet = qrCons
    Left = 312
    Top = 192
  end
  object qrSum: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 168
    Top = 24
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 368
    Top = 240
  end
end
