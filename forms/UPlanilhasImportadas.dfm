object planilhas: Tplanilhas
  Left = 613
  Top = 191
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Planilhas Importadas'
  ClientHeight = 399
  ClientWidth = 592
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
  object DBGrid1: TDBGrid
    Left = 24
    Top = 24
    Width = 545
    Height = 345
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'dtCad'
        Title.Caption = 'Data'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nomeArquivo'
        Title.Caption = 'Nome da Planilha'
        Width = 400
        Visible = True
      end>
  end
  object MainMenu1: TMainMenu
    Left = 152
    Top = 8
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 296
    Top = 128
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 192
    Top = 72
  end
end
