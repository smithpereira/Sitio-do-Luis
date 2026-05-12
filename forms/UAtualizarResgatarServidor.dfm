object atualizaServ: TatualizaServ
  Left = 409
  Top = 233
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Resgatar / Atualizar Servidor'
  ClientHeight = 616
  ClientWidth = 1061
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 23
  object lbCx: TLabel
    Left = 16
    Top = 9
    Width = 45
    Height = 23
    Caption = 'Caixa:'
  end
  object lbDt: TLabel
    Left = 184
    Top = 9
    Width = 41
    Height = 23
    Caption = 'Data:'
  end
  object lbUsu: TLabel
    Left = 360
    Top = 9
    Width = 65
    Height = 23
    Caption = 'Usu'#225'rio:'
  end
  object pb: TProgressBar
    Left = 0
    Top = 40
    Width = 1065
    Height = 17
    TabOrder = 0
  end
  object PageControl1: TPageControl
    Left = 24
    Top = 80
    Width = 977
    Height = 473
    ActivePage = TabSheet1
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = 'Resgatar'
      object Button1: TButton
        Left = 24
        Top = 24
        Width = 169
        Height = 57
        Caption = 'Estoque'
        TabOrder = 0
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 205
        Top = 24
        Width = 169
        Height = 57
        Caption = 'Produtos'
        TabOrder = 1
        OnClick = Button2Click
      end
      object Button3: TButton
        Left = 384
        Top = 24
        Width = 169
        Height = 57
        Caption = 'Clientes'
        TabOrder = 2
        OnClick = Button3Click
      end
      object Button4: TButton
        Left = 560
        Top = 24
        Width = 169
        Height = 57
        Caption = 'Categorias'
        TabOrder = 3
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 24
        Top = 88
        Width = 169
        Height = 57
        Caption = 'Config. Balde'
        TabOrder = 4
        OnClick = Button5Click
      end
      object Button6: TButton
        Left = 24
        Top = 344
        Width = 169
        Height = 57
        Caption = 'Zerar Vendas'
        TabOrder = 5
        OnClick = Button6Click
      end
      object txtRecFiD: TEdit
        Left = 808
        Top = 280
        Width = 121
        Height = 31
        TabOrder = 6
        Visible = False
      end
      object txtRecFiC: TEdit
        Left = 824
        Top = 328
        Width = 121
        Height = 31
        TabOrder = 7
        Visible = False
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Transmitir'
      ImageIndex = 1
      object btnMD: TButton
        Left = 24
        Top = 24
        Width = 209
        Height = 65
        Caption = 'Movimento Diversos'
        TabOrder = 0
        OnClick = btnMDClick
      end
      object btnV: TButton
        Left = 240
        Top = 24
        Width = 209
        Height = 65
        Caption = 'Vendas'
        TabOrder = 1
        OnClick = btnVClick
      end
      object btnRF: TButton
        Left = 24
        Top = 104
        Width = 209
        Height = 65
        Caption = 'Recebimentos Fiado'
        TabOrder = 2
        OnClick = btnRFClick
      end
      object btnEC: TButton
        Left = 24
        Top = 328
        Width = 345
        Height = 65
        Caption = 'Encerra Caixa'
        TabOrder = 3
        OnClick = btnECClick
      end
      object Button10: TButton
        Left = 616
        Top = 344
        Width = 425
        Height = 65
        Caption = 'Todos'
        TabOrder = 4
        Visible = False
        OnClick = Button10Click
      end
      object btnEst: TButton
        Left = 240
        Top = 104
        Width = 209
        Height = 65
        Caption = 'Estoque'
        TabOrder = 5
        OnClick = btnEstClick
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Transmiss'#245'es'
      ImageIndex = 2
      OnShow = TabSheet3Show
      object DBGrid1: TDBGrid
        Left = 16
        Top = 24
        Width = 937
        Height = 393
        DataSource = DataSource1
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Calibri'
        Font.Style = []
        ParentFont = False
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
            Title.Caption = 'Hora'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'hora'
            Title.Caption = 'Data'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'modulo'
            Title.Caption = 'M'#243'dulo'
            Width = 300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'usuario'
            Title.Caption = 'Usu'#225'rio'
            Width = 120
            Visible = True
          end>
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 816
    Top = 64
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrConsServ: TZQuery
    Connection = dm.bancoServidor
    Params = <>
    Left = 744
    Top = 64
  end
  object qrAcao: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 680
    Top = 80
  end
  object qrCons: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 884
    Top = 146
  end
  object qrAcaoServ: TZQuery
    Connection = dm.bancoServidor
    Params = <>
    Left = 852
    Top = 194
  end
  object DataSource1: TDataSource
    DataSet = qrTrans
    Left = 876
    Top = 234
  end
  object qrTrans: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 852
    Top = 242
  end
  object qrConsIV: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 516
    Top = 130
  end
  object qrEncerra: TZQuery
    Connection = dm.bancoServidor
    Params = <>
    Left = 484
    Top = 290
  end
  object qrT: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 508
    Top = 354
  end
end
