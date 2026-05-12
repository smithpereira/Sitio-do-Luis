object zeDelivery: TzeDelivery
  Left = 587
  Top = 26
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Z'#233' delivery'
  ClientHeight = 105
  ClientWidth = 378
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 18
  object Label2: TLabel
    Left = 8
    Top = 272
    Width = 126
    Height = 18
    Caption = 'Cupons de Desconto'
  end
  object Label3: TLabel
    Left = 8
    Top = 416
    Width = 39
    Height = 18
    Caption = 'Fretes'
  end
  object Label1: TLabel
    Left = 8
    Top = 48
    Width = 3
    Height = 18
  end
  object btnImportar: TButton
    Left = 8
    Top = 9
    Width = 361
    Height = 37
    Caption = 'Selecionar Arquivo'
    TabOrder = 0
    OnClick = btnImportarClick
  end
  object StringGrid1: TStringGrid
    Left = 8
    Top = 104
    Width = 729
    Height = 153
    TabOrder = 1
  end
  object ttPrecoReal: TLabeledEdit
    Left = 864
    Top = 464
    Width = 161
    Height = 26
    EditLabel.Width = 150
    EditLabel.Height = 18
    EditLabel.Caption = 'Pre'#231'o Real x Quantidade'
    ReadOnly = True
    TabOrder = 2
    Visible = False
  end
  object Button1: TButton
    Left = 813
    Top = 15
    Width = 145
    Height = 33
    Caption = 'Salvar Importa'#231#227'o'
    TabOrder = 3
    Visible = False
    OnClick = Button1Click
  end
  object StringGrid2: TStringGrid
    Left = 8
    Top = 304
    Width = 729
    Height = 105
    TabOrder = 4
  end
  object DBGrid1: TDBGrid
    Left = 1248
    Top = 104
    Width = 1328
    Height = 418
    DataSource = DataSource1
    TabOrder = 5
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
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'numero_pedido'
        Title.Caption = 'N'#186' Pedido'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Title.Caption = 'Produto'
        Width = 300
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'quantidade'
        Title.Alignment = taCenter
        Title.Caption = 'Quantidade'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'preco_unit'
        Title.Alignment = taCenter
        Title.Caption = 'P.Compra'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'preco_real'
        Title.Alignment = taCenter
        Title.Caption = 'P.Venda'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'desconto'
        Title.Alignment = taCenter
        Title.Caption = 'Desconto'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'markup'
        Title.Alignment = taCenter
        Title.Caption = 'Markup'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'subTotal'
        Title.Alignment = taCenter
        Title.Caption = 'Sub Total'
        Width = 100
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'preco_rest'
        Title.Alignment = taCenter
        Title.Caption = 'P.Rest'
        Width = 90
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'preco_neg'
        Title.Alignment = taCenter
        Title.Caption = 'P.Neg'
        Width = 90
        Visible = True
      end>
  end
  object txtDesconto: TLabeledEdit
    Left = 1120
    Top = 631
    Width = 161
    Height = 26
    EditLabel.Width = 58
    EditLabel.Height = 18
    EditLabel.Caption = 'Desconto'
    ReadOnly = True
    TabOrder = 6
  end
  object txtTotal: TLabeledEdit
    Left = 1224
    Top = 591
    Width = 161
    Height = 26
    EditLabel.Width = 30
    EditLabel.Height = 18
    EditLabel.Caption = 'Total'
    ReadOnly = True
    TabOrder = 7
  end
  object Button2: TButton
    Left = 8
    Top = 50
    Width = 361
    Height = 39
    Caption = 'Finalizar Importa'#231#227'o'
    Enabled = False
    TabOrder = 8
    OnClick = Button2Click
  end
  object Edit1: TEdit
    Left = 1088
    Top = 584
    Width = 121
    Height = 26
    ReadOnly = True
    TabOrder = 9
    Visible = False
  end
  object StringGrid3: TStringGrid
    Left = 8
    Top = 440
    Width = 729
    Height = 137
    TabOrder = 10
  end
  object pb: TProgressBar
    Left = 1032
    Top = 352
    Width = 369
    Height = 17
    Step = 30
    TabOrder = 11
  end
  object MainMenu1: TMainMenu
    Left = 1056
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 1088
    Top = 24
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1144
    Top = 24
  end
  object DataSource1: TDataSource
    DataSet = qrCo
    Left = 744
    Top = 328
  end
  object qrCo: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 808
    Top = 336
  end
  object qrexists: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 1048
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 368
    Top = 568
  end
  object qrFin: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 456
    Top = 584
  end
  object qrDesconto: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 400
    Top = 40
  end
  object qrConfigPack: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 96
    Top = 72
  end
  object qrPack: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 152
    Top = 88
  end
end
