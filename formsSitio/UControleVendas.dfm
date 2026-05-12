object controleVendas: TcontroleVendas
  Left = 331
  Top = 75
  Align = alClient
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Controle de Vendas'
  ClientHeight = 628
  ClientWidth = 1353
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
    Top = 16
    Width = 1321
    Height = 633
    ActivePage = TabSheet2
    TabOrder = 0
    object TabSheet2: TTabSheet
      Caption = 'Consultar Vendas'
      ImageIndex = 1
      object GroupBox3: TGroupBox
        Left = 16
        Top = 6
        Width = 1129
        Height = 103
        TabOrder = 0
        object Label7: TLabel
          Left = 16
          Top = 45
          Width = 36
          Height = 19
          Caption = 'Caixa'
        end
        object Label10: TLabel
          Left = 297
          Top = 45
          Width = 74
          Height = 19
          Caption = 'Data Inicial'
        end
        object Label11: TLabel
          Left = 416
          Top = 44
          Width = 66
          Height = 19
          Caption = 'Data Final'
        end
        object cbCaixa: TComboBox
          Left = 16
          Top = 63
          Width = 145
          Height = 28
          Style = csOwnerDrawFixed
          ItemHeight = 22
          TabOrder = 0
          Items.Strings = (
            ''
            'MATRIZ'
            'MATRIZ 2'
            'FILIAL '
            'FILIAL 2')
        end
        object dt1: TDateTimePicker
          Left = 297
          Top = 63
          Width = 112
          Height = 27
          Date = 43027.995855428240000000
          Time = 43027.995855428240000000
          TabOrder = 1
        end
        object dt2: TDateTimePicker
          Left = 417
          Top = 62
          Width = 112
          Height = 27
          Date = 43027.995855428240000000
          Time = 43027.995855428240000000
          TabOrder = 2
        end
        object BitBtn1: TBitBtn
          Left = 545
          Top = 52
          Width = 48
          Height = 37
          TabOrder = 3
          OnClick = BitBtn1Click
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C006000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCCD2E2B9BDCFD8D1D7FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8D0E1285A
            9F2B5899626F8DABA2AEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            C8D1E3285EA55BD3F977DBF426589F707B9BFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFC8D2E52963AC5BD5FA7EE3FA45AFF11879DE255099FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFC9D4E72967B45CD5FA7FE3FA45AFF1177FE41F5AADC9
            D4E5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9D5E9296CBA5CD5FC7FE3FA44AFF1177F
            E41F5EB6C9D5E9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9D6EA2971C15CD5FC7EE3FA
            44AFF1177FE41F63BDC9D6EAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFF7F6F7E7E5E6E6E5E6F4F3F3FFFFFFFFFFFFFFFFFFFFFFFF447DC551
            C3F47EE3FA44AFEF177FE41F67C3C9D8ECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFDFCFCB6B2B66A636C483F48564950534952453B455C545CA8A3A8F7F7
            F7EFEDF1B4C2D52E79C83DA2E91780E41F6CC8C9D9EDFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFEFEEEF6C646E66574AAD9D6FFBDCACFFE6C4FFEECDFFF5CC
            C0C8A6606263483C4871647F9CA1B691A9BC2372CB1F70D2C9DBF1FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFEFEEEF5D56618E7753F2C18FFFCFA9FFD6B3FF
            E6C9FFEDD0FFF2D3FFF8D8FFFCDF97ACA6453B45726374C8C1CBE0EEFAD4E3F5
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7A737E8D734FEAB486F5BC
            91F6BD91FFD8B6FFE8CDFFEED2FFF3D7FFF9E0FFFDE9FFFEF095AEAD463C49CD
            C9CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9C6CB6F5C51
            DAA574EDB489E2A97EF8BF93FFDAB9FFE7CDFFEED5FFF4DAFFF9E3FFFDEFFFFE
            F7FFFEEE6B7175A5A1A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF8F8792A07F52E1A87DDBA277DDA479F6BD92FFD7B5FFE7CEFFEDD4FFF2DA
            FFF7E1FFFAE7FFFDEDFFFCE7CCD6C05D555FFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF706471C4905DDDA479D39A6FF8BF94FFD0ACFFDABCFF
            EBD8FFEBD4FFEED7FFF4DDFFF7E1FFF8E1FFF9DEFFFAD75D525FF0F0F1FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7C6A78C0895BDAA176EFB68BDAA1
            76E5AC81FDC498FFDCBDFFEFE0FFECD5FFEED6FFF2DAFFF4DAFFF3D8FFF2CF7D
            7179D6D5D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7E7181BE8759
            D89F74E4AB80FFCCA5FFE1CBFFDBBFFFCCA4FFDFC3FFECDBFFE9D1FFECD3FFED
            D3FFEDD1FFEFCE7F767BDAD8DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF827788BF8857D0976CF3BA8FFFE1CBFFEEE2FFF9F5FFDABDFFCBA3FFE6D1
            FFE4CBFFE5CBFFE7CDFFE7CCFFECC26A5E6BF1F1F2FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFA8A0ACA68053CB9267EBB287FFD9BBFFEADAFFF1E7FF
            DEC5F1B88DFFDBBFFFCCA3FED3AEFFD8B6FFDDC0D3C594796F7CFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDCE08B776FBF8656D9A075FCC3
            98FFDCC2FFE5D2FFCCA5FBC297FCC398ECB388F3BA8EFFC99EFCD1A08C8171BC
            B8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABA4AF
            9D7E5CC0885CDBA277EEB58AFBC297F6BD92EEB58AD1986DDDA479F1B88DF4BE
            91B09F77847A89FCFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFAFAFA9C929FA0825FBF8857CD9469D69D72DDA479DBA277E3AA7F
            EAB186DFAC7BAB976F857988E9E8EBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFAFAB2ABB598867DAD875AC38C5BBC
            8558C28B5DCF9967BA9668958475968F9BEDECEFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4E0
            E4B7AFBA9D91A09F919DA1939D968B9BA69FABD7D3D8FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object txtCV: TLabeledEdit
          Left = 168
          Top = 63
          Width = 121
          Height = 27
          EditLabel.Width = 18
          EditLabel.Height = 19
          EditLabel.Caption = 'CV'
          TabOrder = 4
          OnChange = txtCVChange
        end
        object rbAtivo: TRadioButton
          Left = 16
          Top = 23
          Width = 65
          Height = 17
          Caption = 'Ativo'
          TabOrder = 5
          OnClick = rbAtivoClick
        end
        object rbInativo: TRadioButton
          Left = 88
          Top = 23
          Width = 113
          Height = 17
          Caption = 'Inativo'
          TabOrder = 6
          OnClick = rbInativoClick
        end
      end
      object DBGrid1: TDBGrid
        Left = 16
        Top = 124
        Width = 1273
        Height = 441
        DataSource = DataSource1
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'motivo'
            Title.Caption = 'Motivo'
            Width = 250
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nome'
            Title.Caption = 'Nome do Cliente'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'id'
            Title.Caption = 'CV'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'dataCadastro'
            Title.Caption = 'Data'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'hora'
            Title.Caption = 'Hora'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'caixa'
            Title.Caption = 'Caixa'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'id_usuario'
            Title.Caption = 'Usu.'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'total'
            Title.Caption = 'Total'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'dinheiro'
            Title.Caption = 'Dinheiro'
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ccredito'
            Title.Caption = 'C.Cr'#233'dito'
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'cdebito'
            Title.Caption = 'C.D'#233'bito'
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'fiado'
            Title.Caption = 'Fiado'
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'desconto'
            Title.Caption = 'Desconto'
            Width = 65
            Visible = True
          end>
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Consulta de Itens das Vendas'
      ImageIndex = 1
      object GroupBox1: TGroupBox
        Left = 16
        Top = 6
        Width = 1129
        Height = 123
        TabOrder = 0
        object Label2: TLabel
          Left = 144
          Top = 42
          Width = 50
          Height = 19
          Caption = 'Produto'
        end
        object Label3: TLabel
          Left = 417
          Top = 42
          Width = 74
          Height = 19
          Caption = 'Data Inicial'
        end
        object Label4: TLabel
          Left = 536
          Top = 40
          Width = 66
          Height = 19
          Caption = 'Data Final'
        end
        object Label1: TLabel
          Left = 16
          Top = 42
          Width = 18
          Height = 19
          Caption = 'CV'
        end
        object cbProduto: TComboBox
          Left = 144
          Top = 63
          Width = 265
          Height = 28
          Style = csOwnerDrawFixed
          ItemHeight = 22
          TabOrder = 0
          OnSelect = cbProdutoSelect
        end
        object dt3: TDateTimePicker
          Left = 417
          Top = 63
          Width = 112
          Height = 27
          Date = 43027.995855428240000000
          Time = 43027.995855428240000000
          TabOrder = 1
        end
        object dt4: TDateTimePicker
          Left = 537
          Top = 62
          Width = 112
          Height = 27
          Date = 43027.995855428240000000
          Time = 43027.995855428240000000
          TabOrder = 2
        end
        object BitBtn3: TBitBtn
          Left = 665
          Top = 52
          Width = 48
          Height = 37
          TabOrder = 3
          OnClick = BitBtn3Click
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C006000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCCD2E2B9BDCFD8D1D7FF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8D0E1285A
            9F2B5899626F8DABA2AEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            C8D1E3285EA55BD3F977DBF426589F707B9BFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFC8D2E52963AC5BD5FA7EE3FA45AFF11879DE255099FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFC9D4E72967B45CD5FA7FE3FA45AFF1177FE41F5AADC9
            D4E5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9D5E9296CBA5CD5FC7FE3FA44AFF1177F
            E41F5EB6C9D5E9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9D6EA2971C15CD5FC7EE3FA
            44AFF1177FE41F63BDC9D6EAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFF7F6F7E7E5E6E6E5E6F4F3F3FFFFFFFFFFFFFFFFFFFFFFFF447DC551
            C3F47EE3FA44AFEF177FE41F67C3C9D8ECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFDFCFCB6B2B66A636C483F48564950534952453B455C545CA8A3A8F7F7
            F7EFEDF1B4C2D52E79C83DA2E91780E41F6CC8C9D9EDFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFEFEEEF6C646E66574AAD9D6FFBDCACFFE6C4FFEECDFFF5CC
            C0C8A6606263483C4871647F9CA1B691A9BC2372CB1F70D2C9DBF1FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFEFEEEF5D56618E7753F2C18FFFCFA9FFD6B3FF
            E6C9FFEDD0FFF2D3FFF8D8FFFCDF97ACA6453B45726374C8C1CBE0EEFAD4E3F5
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7A737E8D734FEAB486F5BC
            91F6BD91FFD8B6FFE8CDFFEED2FFF3D7FFF9E0FFFDE9FFFEF095AEAD463C49CD
            C9CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9C6CB6F5C51
            DAA574EDB489E2A97EF8BF93FFDAB9FFE7CDFFEED5FFF4DAFFF9E3FFFDEFFFFE
            F7FFFEEE6B7175A5A1A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF8F8792A07F52E1A87DDBA277DDA479F6BD92FFD7B5FFE7CEFFEDD4FFF2DA
            FFF7E1FFFAE7FFFDEDFFFCE7CCD6C05D555FFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF706471C4905DDDA479D39A6FF8BF94FFD0ACFFDABCFF
            EBD8FFEBD4FFEED7FFF4DDFFF7E1FFF8E1FFF9DEFFFAD75D525FF0F0F1FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7C6A78C0895BDAA176EFB68BDAA1
            76E5AC81FDC498FFDCBDFFEFE0FFECD5FFEED6FFF2DAFFF4DAFFF3D8FFF2CF7D
            7179D6D5D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7E7181BE8759
            D89F74E4AB80FFCCA5FFE1CBFFDBBFFFCCA4FFDFC3FFECDBFFE9D1FFECD3FFED
            D3FFEDD1FFEFCE7F767BDAD8DBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF827788BF8857D0976CF3BA8FFFE1CBFFEEE2FFF9F5FFDABDFFCBA3FFE6D1
            FFE4CBFFE5CBFFE7CDFFE7CCFFECC26A5E6BF1F1F2FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFA8A0ACA68053CB9267EBB287FFD9BBFFEADAFFF1E7FF
            DEC5F1B88DFFDBBFFFCCA3FED3AEFFD8B6FFDDC0D3C594796F7CFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDCE08B776FBF8656D9A075FCC3
            98FFDCC2FFE5D2FFCCA5FBC297FCC398ECB388F3BA8EFFC99EFCD1A08C8171BC
            B8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABA4AF
            9D7E5CC0885CDBA277EEB58AFBC297F6BD92EEB58AD1986DDDA479F1B88DF4BE
            91B09F77847A89FCFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFAFAFA9C929FA0825FBF8857CD9469D69D72DDA479DBA277E3AA7F
            EAB186DFAC7BAB976F857988E9E8EBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFAFAB2ABB598867DAD875AC38C5BBC
            8558C28B5DCF9967BA9668958475968F9BEDECEFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4E0
            E4B7AFBA9D91A09F919DA1939D968B9BA69FABD7D3D8FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object txtCV2: TEdit
          Left = 16
          Top = 64
          Width = 121
          Height = 27
          TabOrder = 4
          OnChange = txtCV2Change
        end
        object rbAtivo2: TRadioButton
          Left = 16
          Top = 21
          Width = 73
          Height = 17
          Caption = 'Ativo'
          TabOrder = 5
        end
        object rbInativo2: TRadioButton
          Left = 88
          Top = 21
          Width = 73
          Height = 17
          Caption = 'Inativo'
          TabOrder = 6
        end
      end
      object DBGrid2: TDBGrid
        Left = 16
        Top = 144
        Width = 1129
        Height = 433
        DataSource = dsItensVenda
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Calibri'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'dataCadastro'
            Title.Caption = 'Data'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'caixa'
            Title.Caption = 'Caixa'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'id_vendas'
            Title.Caption = 'CV'
            Width = 100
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
            Expanded = False
            FieldName = 'quantidade'
            Title.Caption = 'QTD'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'peso'
            Title.Caption = 'Peso'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'precoCompra'
            Title.Caption = 'P.Compra'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'precoVenda'
            Title.Caption = 'P.Venda'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'desconto'
            Title.Caption = 'Desconto'
            Width = 70
            Visible = True
          end>
      end
    end
  end
  object qrConsVendas: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 884
    Top = 54
  end
  object DataSource1: TDataSource
    DataSet = qrConsVendas
    Left = 876
    Top = 84
  end
  object MainMenu1: TMainMenu
    Left = 512
    Top = 24
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
  end
  object qrItensVenda: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 908
    Top = 108
  end
  object dsItensVenda: TDataSource
    DataSet = qrItensVenda
    Left = 948
    Top = 118
  end
  object qrComboProduto: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 616
    Top = 8
  end
end
