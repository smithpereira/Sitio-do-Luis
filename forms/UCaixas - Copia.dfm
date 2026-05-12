object caixas: Tcaixas
  Left = 234
  Top = 124
  BorderIcons = [biHelp]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Caixas'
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
    object Label1: TLabel
      Left = 32
      Top = 80
      Width = 60
      Height = 19
      Caption = 'Caixa Pai'
    end
    object Ativo: TLabel
      Left = 448
      Top = 24
      Width = 33
      Height = 19
      Caption = 'Ativo'
    end
    object txtNome: TLabeledEdit
      Left = 32
      Top = 48
      Width = 409
      Height = 27
      CharCase = ecUpperCase
      EditLabel.Width = 98
      EditLabel.Height = 19
      EditLabel.Caption = 'Nome do Caixa'
      TabOrder = 0
    end
    object cbCaixa: TComboBox
      Left = 32
      Top = 103
      Width = 409
      Height = 29
      Style = csOwnerDrawFixed
      CharCase = ecUpperCase
      ItemHeight = 23
      TabOrder = 1
      OnSelect = cbCaixaSelect
      Items.Strings = (
        '')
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
      TabOrder = 2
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
          Title.Caption = 'Caixa'
          Width = 200
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'nome_pai'
          Title.Alignment = taCenter
          Title.Caption = 'Caixa Pai'
          Width = 200
          Visible = True
        end
        item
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
      Width = 121
      Height = 27
      CharCase = ecUpperCase
      ItemHeight = 19
      TabOrder = 3
      Items.Strings = (
        'SIM'
        'N'#195'O')
    end
    object Button1: TButton
      Left = 448
      Top = 96
      Width = 121
      Height = 33
      Caption = 'Gravar'
      TabOrder = 4
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 576
      Top = 96
      Width = 121
      Height = 33
      Caption = 'Editar'
      TabOrder = 5
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 704
      Top = 96
      Width = 113
      Height = 33
      Caption = 'Limpar'
      TabOrder = 6
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 576
      Top = 40
      Width = 121
      Height = 33
      Caption = 'Excluir'
      TabOrder = 7
      OnClick = Button4Click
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
    Left = 864
    Top = 96
  end
  object DataSource1: TDataSource
    DataSet = qrPesq
    Left = 912
    Top = 64
  end
  object qrConsVenda: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 752
    Top = 32
  end
end
