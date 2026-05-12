object ckVendas: TckVendas
  Left = 99
  Top = 177
  Align = alCustom
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Selecionar Produtos'
  ClientHeight = 614
  ClientWidth = 892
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
  object Button1: TButton
    Left = 16
    Top = 16
    Width = 153
    Height = 41
    Caption = 'Selecionar Todos'
    TabOrder = 0
    OnClick = Button1Click
  end
  object BitBtn1: TBitBtn
    Left = 176
    Top = 16
    Width = 153
    Height = 41
    Caption = 'Desmarcar Todos'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object Edit1: TEdit
    Left = 744
    Top = 272
    Width = 121
    Height = 44
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -31
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Text = 'Edit1'
    Visible = False
  end
  object cb: TCheckBox
    Left = 776
    Top = 168
    Width = 97
    Height = 17
    Caption = 'cb'
    TabOrder = 3
    Visible = False
    OnClick = cbClick
  end
  object Edit2: TEdit
    Left = 736
    Top = 216
    Width = 121
    Height = 37
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    Visible = False
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 128
    Width = 441
    Height = 456
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 5
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'sel'
        Title.Caption = 'Selecionar'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o do Produto'
        Width = 300
        Visible = True
      end>
  end
  object txtProduto: TLabeledEdit
    Left = 16
    Top = 88
    Width = 201
    Height = 27
    CharCase = ecUpperCase
    EditLabel.Width = 138
    EditLabel.Height = 19
    EditLabel.Caption = 'Descri'#231#227'o do Produto'
    TabOrder = 6
    OnChange = txtProdutoChange
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 512
    Top = 24
  end
  object DataSource1: TDataSource
    DataSet = qr
    Left = 400
    Top = 64
  end
  object qr2: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 568
    Top = 40
  end
  object Timer1: TTimer
    Left = 792
    Top = 80
  end
  object MainMenu1: TMainMenu
    Left = 720
    Top = 24
    object Fecha1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fecha1Click
    end
  end
end
