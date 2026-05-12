object usuario: Tusuario
  Left = 198
  Top = 116
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Manter Usu'#225'rio'
  ClientHeight = 521
  ClientWidth = 1364
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 19
  object txtNome: TLabeledEdit
    Left = 24
    Top = 32
    Width = 297
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 38
    EditLabel.Height = 19
    EditLabel.Caption = 'Nome'
    MaxLength = 30
    TabOrder = 0
    OnKeyPress = txtNomeKeyPress
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 169
    Width = 633
    Height = 304
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'Nome'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        Visible = True
      end>
  end
  object btnCadastrar: TButton
    Left = 24
    Top = 480
    Width = 81
    Height = 25
    Caption = 'Gravar'
    TabOrder = 2
    OnClick = btnCadastrarClick
  end
  object btnConsultar: TButton
    Left = 110
    Top = 480
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 3
    OnClick = btnConsultarClick
  end
  object btnDesativar: TButton
    Left = 191
    Top = 479
    Width = 90
    Height = 26
    Caption = 'Excluir'
    TabOrder = 4
    OnClick = btnDesativarClick
  end
  object txtLogin: TLabeledEdit
    Left = 24
    Top = 80
    Width = 297
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 35
    EditLabel.Height = 19
    EditLabel.Caption = 'Login'
    MaxLength = 20
    TabOrder = 5
    OnKeyPress = txtNomeKeyPress
  end
  object txtSenha: TLabeledEdit
    Left = 24
    Top = 128
    Width = 297
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 39
    EditLabel.Height = 19
    EditLabel.Caption = 'Senha'
    MaxLength = 20
    PasswordChar = '#'
    TabOrder = 6
    OnKeyPress = txtNomeKeyPress
  end
  object MainMenu1: TMainMenu
    Left = 880
    Top = 168
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = qrConsultar
    Left = 784
    Top = 168
  end
  object qrManter: TZQuery
    Connection = dm.banco
    Params = <>
    DataSource = DataSource1
    Left = 816
    Top = 168
  end
  object qrConsultar: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 848
    Top = 168
  end
end
