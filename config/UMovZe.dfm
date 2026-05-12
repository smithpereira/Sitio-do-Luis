object movze: Tmovze
  Left = 175
  Top = 330
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Movimento Z'#233' Delivery'
  ClientHeight = 633
  ClientWidth = 1361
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
  object PageControl1: TPageControl
    Left = 16
    Top = 8
    Width = 1313
    Height = 601
    ActivePage = TabSheet1
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Movimento Di'#225'rio'
      object GroupBox1: TGroupBox
        Left = 15
        Top = 33
        Width = 218
        Height = 47
        TabOrder = 0
        object rbDin: TRadioButton
          Left = 15
          Top = 19
          Width = 74
          Height = 17
          Caption = 'Dinheiro'
          TabOrder = 0
          OnClick = rbDinClick
        end
        object rbCart: TRadioButton
          Left = 111
          Top = 19
          Width = 74
          Height = 17
          Caption = 'Cart'#227'o'
          TabOrder = 1
          OnClick = rbCartClick
        end
      end
      object txtValor: TLabeledEdit
        Left = 264
        Top = 40
        Width = 153
        Height = 27
        EditLabel.Width = 112
        EditLabel.Height = 19
        EditLabel.Caption = 'Dinheiro / Cart'#227'o'
        TabOrder = 1
        OnKeyPress = txtValorKeyPress
      end
      object Button1: TButton
        Left = 264
        Top = 80
        Width = 153
        Height = 41
        Caption = 'Pesquisar'
        TabOrder = 2
        OnClick = Button1Click
      end
      object GroupBox7: TGroupBox
        Left = 13
        Top = 148
        Width = 1100
        Height = 93
        TabOrder = 3
        object Label13: TLabel
          Left = 15
          Top = 17
          Width = 63
          Height = 19
          Caption = 'Categoria'
        end
        object Label9: TLabel
          Left = 410
          Top = 16
          Width = 40
          Height = 19
          Caption = 'Forma'
        end
        object cbCategoriaZe: TComboBox
          Left = 14
          Top = 41
          Width = 385
          Height = 28
          Style = csOwnerDrawFixed
          ItemHeight = 22
          TabOrder = 0
          OnKeyPress = cbCategoriaZeKeyPress
        end
        object txtValorZe: TLabeledEdit
          Left = 694
          Top = 41
          Width = 121
          Height = 27
          EditLabel.Width = 33
          EditLabel.Height = 19
          EditLabel.Caption = 'Valor'
          TabOrder = 1
          OnKeyPress = txtValorZeKeyPress
        end
        object Button5: TButton
          Left = 896
          Top = 26
          Width = 177
          Height = 41
          Caption = 'Pesquisar'
          TabOrder = 2
          OnClick = Button5Click
        end
        object cbForma: TComboBox
          Left = 411
          Top = 41
          Width = 273
          Height = 28
          Style = csOwnerDrawFixed
          ItemHeight = 22
          TabOrder = 3
          OnKeyPress = cbFormaKeyPress
          Items.Strings = (
            'ACRESCENTAR DINHEIRO'
            'ACRESCENTAR CARTAO'
            'CARTAO PARA DINHEIRO'
            'DINHEIRO PARA CARTAO'
            'RETIRAR CARTAO'
            'RETIRAR DINHEIRO'
            ''
            '')
        end
      end
      object DBGrid9: TDBGrid
        Left = 16
        Top = 264
        Width = 1097
        Height = 217
        DataSource = DataSource2
        TabOrder = 4
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        OnDblClick = DBGrid9DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'categoria'
            Title.Caption = 'Categoria'
            Width = 500
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'forma'
            Title.Caption = 'Forma'
            Width = 220
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'dinheiro'
            Title.Caption = 'Dinheiro'
            Width = 110
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'cartao'
            Title.Caption = 'Cart'#227'o'
            Width = 110
            Visible = True
          end>
      end
      object txtDinheiro: TLabeledEdit
        Left = 16
        Top = 504
        Width = 121
        Height = 27
        EditLabel.Width = 111
        EditLabel.Height = 19
        EditLabel.Caption = 'Total de Dinheiro'
        TabOrder = 5
      end
      object txtCartao: TLabeledEdit
        Left = 152
        Top = 504
        Width = 121
        Height = 27
        EditLabel.Width = 99
        EditLabel.Height = 19
        EditLabel.Caption = 'Total de Cart'#227'o'
        ReadOnly = True
        TabOrder = 6
      end
      object Button2: TButton
        Left = 288
        Top = 496
        Width = 153
        Height = 41
        Caption = 'Enviar para Vendas'
        TabOrder = 7
        OnClick = Button2Click
      end
      object DBGrid1: TDBGrid
        Left = 440
        Top = 16
        Width = 673
        Height = 120
        DataSource = DataSource3
        TabOrder = 8
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        OnDblClick = DBGrid1DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ze'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'forma'
            Width = 300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'valor'
            Width = 100
            Visible = True
          end>
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 704
    Top = 65528
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 548
    Top = 182
  end
  object qrMov: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 620
    Top = 190
  end
  object DataSource1: TDataSource
    DataSet = qrMov
    Left = 660
    Top = 182
  end
  object qrCategoria: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 732
    Top = 334
  end
  object qrCat: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 884
    Top = 358
  end
  object DataSource2: TDataSource
    DataSet = qrCat
    Left = 804
    Top = 374
  end
  object qrConsulTemp: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 416
    Top = 16
  end
  object DataSource3: TDataSource
    DataSet = qrMov
    Left = 472
    Top = 32
  end
end
