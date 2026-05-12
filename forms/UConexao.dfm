object conexao: Tconexao
  Left = 331
  Top = 239
  BorderIcons = [biHelp]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Conex'#245'es'
  ClientHeight = 504
  ClientWidth = 1072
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 1072
    Height = 504
    Align = alClient
    TabOrder = 0
    object Ativo: TLabel
      Left = 448
      Top = 24
      Width = 33
      Height = 19
      Caption = 'Ativo'
    end
    object Label1: TLabel
      Left = 32
      Top = 80
      Width = 27
      Height = 19
      Caption = 'IPv4'
    end
    object txtNome: TLabeledEdit
      Left = 32
      Top = 48
      Width = 409
      Height = 27
      CharCase = ecUpperCase
      EditLabel.Width = 118
      EditLabel.Height = 19
      EditLabel.Caption = 'Nome do Conex'#227'o'
      TabOrder = 0
    end
    object gridMovDiversos: TDBGrid
      Left = 29
      Top = 144
      Width = 980
      Height = 313
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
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
      OnDblClick = gridMovDiversosDblClick
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'nome'
          Title.Alignment = taCenter
          Title.Caption = 'Nome da Conex'#227'o'
          Width = 350
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ip'
          Title.Alignment = taCenter
          Title.Caption = 'IP'
          Width = 200
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ativo'
          Title.Alignment = taCenter
          Title.Caption = 'Ativo'
          Width = 100
          Visible = True
        end>
    end
    object cbAtivo: TComboBox
      Left = 448
      Top = 47
      Width = 137
      Height = 27
      CharCase = ecUpperCase
      ItemHeight = 19
      TabOrder = 2
      Items.Strings = (
        'SIM'
        'N'#195'O')
    end
    object Button1: TButton
      Left = 328
      Top = 96
      Width = 121
      Height = 33
      Caption = 'Gravar'
      TabOrder = 3
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 464
      Top = 96
      Width = 121
      Height = 33
      Caption = 'Editar'
      TabOrder = 4
      OnClick = Button2Click
    end
    object btnLimpar: TButton
      Left = 592
      Top = 96
      Width = 121
      Height = 33
      Caption = 'Limpar'
      TabOrder = 5
      OnClick = btnLimparClick
    end
    object Button4: TButton
      Left = 592
      Top = 48
      Width = 121
      Height = 33
      Caption = 'Excluir'
      TabOrder = 6
      OnClick = Button4Click
    end
    object txtIP: TMaskEdit
      Left = 32
      Top = 104
      Width = 201
      Height = 27
      EditMask = '999.999.999.999;1;_'
      MaxLength = 15
      TabOrder = 7
      Text = '   .   .   .   '
    end
    object CheckBox1: TCheckBox
      Left = 152
      Top = 80
      Width = 97
      Height = 17
      Caption = 'IP LOCAL'
      TabOrder = 8
      OnClick = CheckBox1Click
    end
  end
  object MainMenu1: TMainMenu
    Left = 944
    Top = 32
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 864
    Top = 192
  end
  object qrSelect: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 984
    Top = 72
  end
  object qrSel: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 976
    Top = 96
  end
  object qrPesq: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 992
    Top = 56
  end
  object DataSource1: TDataSource
    DataSet = qrPesq
    Left = 912
    Top = 64
  end
  object qrConsVenda: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 896
    Top = 32
  end
end
