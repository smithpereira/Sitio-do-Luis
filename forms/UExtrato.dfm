object extrato: Textrato
  Left = 200
  Top = 122
  Width = 928
  Height = 480
  Caption = 'Selecionar Produtos'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 64
    Top = 96
    Width = 705
    Height = 257
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'sel'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'fiado'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'vlPago'
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 64
    Top = 56
    Width = 121
    Height = 25
    Caption = 'Selecionar Todos'
    TabOrder = 1
    OnClick = Button1Click
  end
  object BitBtn1: TBitBtn
    Left = 192
    Top = 56
    Width = 105
    Height = 25
    Caption = 'Desmarcar Todos'
    TabOrder = 2
    OnClick = BitBtn1Click
  end
  object Edit1: TEdit
    Left = 64
    Top = 360
    Width = 121
    Height = 44
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -31
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Text = 'Edit1'
  end
  object Edit2: TEdit
    Left = 200
    Top = 360
    Width = 121
    Height = 37
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object Button2: TButton
    Left = 616
    Top = 40
    Width = 105
    Height = 41
    Caption = 'Button2'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 584
    Top = 304
    Width = 123
    Height = 41
    Caption = 'Button3'
    TabOrder = 6
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 336
    Top = 360
    Width = 83
    Height = 33
    Caption = 'ggg'
    TabOrder = 7
    OnClick = Button4Click
  end
  object qr: TZQuery
    Connection = dm.banco
    Params = <>
    Left = 128
    Top = 8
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
end
