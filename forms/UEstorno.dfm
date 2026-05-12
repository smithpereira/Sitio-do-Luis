object estorno: Testorno
  Left = 201
  Top = 144
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Consulta de Estornos'
  ClientHeight = 524
  ClientWidth = 1370
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 18
  object GroupBox1: TGroupBox
    Left = 25
    Top = 17
    Width = 1320
    Height = 128
    Caption = 'Filtros'
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 20
      Width = 33
      Height = 18
      Caption = 'Caixa'
    end
    object Label2: TLabel
      Left = 176
      Top = 16
      Width = 27
      Height = 18
      Caption = 'Tipo'
    end
    object Label3: TLabel
      Left = 392
      Top = 16
      Width = 47
      Height = 18
      Caption = 'Usu'#225'rio'
    end
    object Label4: TLabel
      Left = 568
      Top = 18
      Width = 50
      Height = 18
      Caption = 'Produto'
    end
    object Label5: TLabel
      Left = 26
      Top = 94
      Width = 68
      Height = 18
      Caption = 'Data Inicial'
    end
    object Label6: TLabel
      Left = 297
      Top = 94
      Width = 61
      Height = 18
      Caption = 'Data Final'
    end
    object Label7: TLabel
      Left = 24
      Top = 67
      Width = 68
      Height = 18
      Caption = 'Data Inicial'
    end
    object Label8: TLabel
      Left = 296
      Top = 67
      Width = 61
      Height = 18
      Caption = 'Data Final'
    end
    object cbCaixa: TComboBox
      Left = 24
      Top = 37
      Width = 145
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 0
      Items.Strings = (
        ''
        'MATRIZ'
        'MATRIZ 2'
        'FILIAL'
        'FILIAL 2'
        'ZE DELIVERY')
    end
    object cbTipo: TComboBox
      Left = 176
      Top = 37
      Width = 209
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 1
    end
    object cbUsuario: TComboBox
      Left = 392
      Top = 37
      Width = 169
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 2
    end
    object cbProduto: TComboBox
      Left = 568
      Top = 37
      Width = 289
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 3
    end
    object Button1: TButton
      Left = 568
      Top = 72
      Width = 289
      Height = 41
      Caption = 'Filtrar'
      TabOrder = 4
      OnClick = Button1Click
    end
    object txtDt1: TDateTimePicker
      Left = 24
      Top = 85
      Width = 255
      Height = 26
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Calibri'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object txtdt2: TDateTimePicker
      Left = 296
      Top = 85
      Width = 265
      Height = 26
      Date = 42083.904459236110000000
      Time = 42083.904459236110000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Calibri'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 160
    Width = 1321
    Height = 441
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'dtCad'
        Title.Caption = 'Data'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'hora'
        Title.Caption = 'Hora'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caixa'
        Title.Caption = 'Caixa'
        Width = 120
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'cv'
        Title.Alignment = taCenter
        Title.Caption = 'CV'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Produto'
        Width = 320
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'qtd'
        Title.Alignment = taCenter
        Title.Caption = 'Quantidade'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'tipo'
        Title.Alignment = taCenter
        Title.Caption = 'Tipo'
        Width = 130
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'login'
        Title.Alignment = taCenter
        Title.Caption = 'Usu'#225'rio'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'motivo'
        Title.Caption = 'Motivo'
        Width = 500
        Visible = True
      end>
  end
  object MainMenu1: TMainMenu
    Left = 856
    Top = 65528
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 768
    Top = 65528
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 816
    Top = 65528
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 920
    Top = 16
  end
  object ZQuery2: TZQuery
    Params = <>
    Left = 968
    Top = 16
  end
  object qrCaix: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1001
    Top = 113
  end
end
