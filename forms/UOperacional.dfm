object operacional: Toperacional
  Left = -223
  Top = 228
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Operacional'
  ClientHeight = 549
  ClientWidth = 1370
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Calibri'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 18
  object PageControl1: TPageControl
    Left = 19
    Top = 12
    Width = 982
    Height = 645
    ActivePage = TabSheet1
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Atendimento'
      object Label7: TLabel
        Left = 512
        Top = 94
        Width = 51
        Height = 18
        Caption = 'Servi'#231'os'
      end
      object Label10: TLabel
        Left = 512
        Top = 244
        Width = 83
        Height = 18
        Caption = 'Atendimento'
      end
      object GroupBox1: TGroupBox
        Left = 16
        Top = 0
        Width = 217
        Height = 84
        TabOrder = 0
        object rbContrato: TRadioButton
          Left = 15
          Top = 16
          Width = 105
          Height = 17
          Caption = 'Contrato'
          TabOrder = 0
          OnClick = rbContratoClick
        end
        object rbCPF: TRadioButton
          Left = 93
          Top = 16
          Width = 76
          Height = 17
          Caption = 'CPF'
          TabOrder = 1
          OnClick = rbCPFClick
        end
        object txtPesquisa: TEdit
          Left = 16
          Top = 40
          Width = 185
          Height = 26
          TabOrder = 2
          OnChange = txtPesquisaChange
        end
        object txtCpf: TMaskEdit
          Left = 16
          Top = 40
          Width = 184
          Height = 26
          EditMask = '999\.999\.999-99;1;_'
          MaxLength = 14
          TabOrder = 3
          Text = '   .   .   -  '
          Visible = False
          OnChange = txtCpfChange
        end
      end
      object DBGrid2: TDBGrid
        Left = 16
        Top = 96
        Width = 489
        Height = 345
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -15
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            Title.Caption = 'Vencimento'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Valor'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Data Pgto'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Valor Pago'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Situa'#231#227'o'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Usu'#225'rio'
            Width = 100
            Visible = True
          end>
      end
      object GroupBox2: TGroupBox
        Left = 240
        Top = 0
        Width = 721
        Height = 84
        TabOrder = 2
        object Label1: TLabel
          Left = 8
          Top = 14
          Width = 42
          Height = 18
          Caption = 'Nome:'
        end
        object Label2: TLabel
          Left = 8
          Top = 35
          Width = 62
          Height = 18
          Caption = 'Endere'#231'o:'
        end
        object Label3: TLabel
          Left = 8
          Top = 58
          Width = 41
          Height = 18
          Caption = 'Bairro:'
        end
        object Label4: TLabel
          Left = 343
          Top = 57
          Width = 36
          Height = 18
          Caption = 'Lacre:'
        end
        object Label5: TLabel
          Left = 599
          Top = 12
          Width = 57
          Height = 18
          Caption = 'Ponto(s):'
        end
        object Label6: TLabel
          Left = 515
          Top = 58
          Width = 56
          Height = 18
          Caption = 'Situa'#231#227'o:'
        end
        object Label8: TLabel
          Left = 337
          Top = 56
          Width = 3
          Height = 18
        end
        object Label9: TLabel
          Left = 343
          Top = 13
          Width = 75
          Height = 18
          Caption = 'Telefone(s):'
        end
      end
      object DBGrid1: TDBGrid
        Left = 512
        Top = 113
        Width = 449
        Height = 128
        TabOrder = 3
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -15
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
      end
      object DBGrid3: TDBGrid
        Left = 512
        Top = 265
        Width = 449
        Height = 176
        TabOrder = 4
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -15
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            Title.Caption = 'Data'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Hora'
            Visible = True
          end
          item
            Expanded = False
            Visible = True
          end>
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Movimento Di'#225'rio'
      ImageIndex = 2
      object PageControl2: TPageControl
        Left = 14
        Top = 8
        Width = 945
        Height = 580
        ActivePage = TabSheet5
        TabOrder = 0
        object TabSheet5: TTabSheet
          Caption = 'Servi'#231'os'
          object GroupBox4: TGroupBox
            Left = 16
            Top = 8
            Width = 553
            Height = 81
            TabOrder = 0
            object Label12: TLabel
              Left = 15
              Top = 17
              Width = 51
              Height = 18
              Caption = 'Servi'#231'os'
            end
            object cbServico: TComboBox
              Left = 16
              Top = 37
              Width = 265
              Height = 28
              Style = csOwnerDrawFixed
              ItemHeight = 22
              TabOrder = 0
            end
          end
        end
        object TabSheet6: TTabSheet
          Caption = 'Despesas'
          ImageIndex = 1
          object txtDespesa: TLabeledEdit
            Left = 16
            Top = 24
            Width = 361
            Height = 26
            CharCase = ecUpperCase
            EditLabel.Width = 59
            EditLabel.Height = 18
            EditLabel.Caption = 'Descri'#231#227'o'
            MaxLength = 50
            TabOrder = 0
          end
          object LabeledEdit1: TLabeledEdit
            Left = 381
            Top = 23
            Width = 113
            Height = 26
            CharCase = ecUpperCase
            EditLabel.Width = 32
            EditLabel.Height = 18
            EditLabel.Caption = 'Valor'
            MaxLength = 50
            TabOrder = 1
          end
          object DBGrid5: TDBGrid
            Left = 560
            Top = 8
            Width = 369
            Height = 249
            TabOrder = 2
            TitleFont.Charset = ANSI_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -15
            TitleFont.Name = 'Calibri'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                Title.Caption = 'Descri'#231#227'o'
                Width = 300
                Visible = True
              end>
          end
          object DBGrid6: TDBGrid
            Left = 16
            Top = 64
            Width = 529
            Height = 457
            TabOrder = 3
            TitleFont.Charset = ANSI_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -15
            TitleFont.Name = 'Calibri'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                Title.Caption = 'Descri'#231#227'o'
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                Title.Caption = 'Valor'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                Title.Caption = 'Usu'#225'rio'
                Width = 100
                Visible = True
              end>
          end
          object Button4: TButton
            Left = 560
            Top = 264
            Width = 97
            Height = 41
            Caption = 'Cadastrar'
            TabOrder = 4
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Encerrar Caixa'
      ImageIndex = 2
      object LabeledEdit2: TLabeledEdit
        Left = 24
        Top = 132
        Width = 185
        Height = 26
        EditLabel.Width = 141
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Recebimentos'
        ReadOnly = True
        TabOrder = 0
      end
      object LabeledEdit3: TLabeledEdit
        Left = 24
        Top = 184
        Width = 185
        Height = 26
        EditLabel.Width = 103
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Servi'#231'os'
        ReadOnly = True
        TabOrder = 1
      end
      object LabeledEdit4: TLabeledEdit
        Left = 24
        Top = 232
        Width = 185
        Height = 26
        EditLabel.Width = 110
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Despesas'
        ReadOnly = True
        TabOrder = 2
      end
      object LabeledEdit5: TLabeledEdit
        Left = 24
        Top = 280
        Width = 185
        Height = 26
        EditLabel.Width = 106
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Dinheiro'
        ReadOnly = True
        TabOrder = 3
      end
      object LabeledEdit6: TLabeledEdit
        Left = 24
        Top = 328
        Width = 185
        Height = 26
        EditLabel.Width = 160
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Cart'#227'o de Cr'#233'dito'
        ReadOnly = True
        TabOrder = 4
      end
      object LabeledEdit7: TLabeledEdit
        Left = 24
        Top = 376
        Width = 185
        Height = 26
        EditLabel.Width = 156
        EditLabel.Height = 18
        EditLabel.Caption = 'Total de Cart'#227'o de D'#233'bito'
        ReadOnly = True
        TabOrder = 5
      end
      object LabeledEdit8: TLabeledEdit
        Left = 24
        Top = 34
        Width = 185
        Height = 26
        EditLabel.Width = 28
        EditLabel.Height = 18
        EditLabel.Caption = 'Data'
        ReadOnly = True
        TabOrder = 6
      end
      object LabeledEdit9: TLabeledEdit
        Left = 24
        Top = 81
        Width = 185
        Height = 26
        EditLabel.Width = 29
        EditLabel.Height = 18
        EditLabel.Caption = #193'rea'
        ReadOnly = True
        TabOrder = 7
      end
      object DBGrid7: TDBGrid
        Left = 223
        Top = 83
        Width = 433
        Height = 319
        ReadOnly = True
        TabOrder = 8
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -15
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            Title.Caption = 'Servi'#231'os'
            Width = 200
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Quantidade'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Valor'
            Width = 80
            Visible = True
          end>
      end
      object Button2: TButton
        Left = 224
        Top = 32
        Width = 137
        Height = 41
        Caption = 'Encerrar Caixa'
        TabOrder = 9
      end
      object Button3: TButton
        Left = 368
        Top = 32
        Width = 137
        Height = 41
        Caption = 'Vis.Impress'#227'o'
        TabOrder = 10
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Consulta Recebimentos Pagos'
      ImageIndex = 3
      object GroupBox3: TGroupBox
        Left = 13
        Top = 7
        Width = 932
        Height = 82
        Caption = 'Filtro'
        TabOrder = 0
        object Label11: TLabel
          Left = 384
          Top = 16
          Width = 75
          Height = 18
          Caption = 'Vencimento'
        end
        object txtContratoNome: TLabeledEdit
          Left = 131
          Top = 37
          Width = 246
          Height = 26
          EditLabel.Width = 104
          EditLabel.Height = 18
          EditLabel.Caption = 'Contrato / Nome'
          TabOrder = 0
        end
        object Button1: TButton
          Left = 13
          Top = 30
          Width = 108
          Height = 33
          Caption = 'Todos'
          TabOrder = 1
        end
        object txtVencimento: TMaskEdit
          Left = 384
          Top = 37
          Width = 144
          Height = 26
          EditMask = '!99/99/9999;1;_'
          MaxLength = 10
          TabOrder = 2
          Text = '  /  /    '
        end
      end
      object DBGrid4: TDBGrid
        Left = 13
        Top = 97
        Width = 932
        Height = 480
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -15
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            Title.Caption = 'Hora'
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Contrato'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Nome'
            Width = 250
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Vencimento'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Valor'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'Usu'#225'rio'
            Width = 100
            Visible = True
          end>
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 856
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
    object Cliente1: TMenuItem
      Caption = 'Cliente'
      object Cadastrar1: TMenuItem
        Caption = 'Cadastrar'
      end
      object N1: TMenuItem
        Caption = '-'
      end
    end
    object Parcelas1: TMenuItem
      Caption = 'Parcelas'
      object Gerar1: TMenuItem
        Caption = 'Gerar'
        OnClick = Gerar1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
    end
    object OrdemdeServio1: TMenuItem
      Caption = 'Ordem de Servi'#231'o'
    end
  end
  object qrConsCliente: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 592
    Top = 24
  end
end
