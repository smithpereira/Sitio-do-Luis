object movimentoDiversos: TmovimentoDiversos
  Left = 191
  Top = 125
  BorderStyle = bsSingle
  Caption = 'Movimento Diversos'
  ClientHeight = 421
  ClientWidth = 912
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
  object GroupBox1: TGroupBox
    Left = 16
    Top = 9
    Width = 564
    Height = 153
    TabOrder = 0
    object Label1: TLabel
      Left = 159
      Top = 22
      Width = 59
      Height = 18
      Caption = 'Categoria'
    end
    object Label2: TLabel
      Left = 332
      Top = 21
      Width = 23
      Height = 18
      Caption = 'C/D'
    end
    object Label3: TLabel
      Left = 24
      Top = 24
      Width = 28
      Height = 18
      Caption = 'Data'
    end
    object ComboBox1: TComboBox
      Left = 159
      Top = 40
      Width = 171
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 0
    end
    object ComboBox2: TComboBox
      Left = 333
      Top = 40
      Width = 66
      Height = 28
      Style = csOwnerDrawFixed
      ItemHeight = 22
      TabOrder = 1
      Items.Strings = (
        'C'
        'D')
    end
    object txtDescricao: TLabeledEdit
      Left = 24
      Top = 91
      Width = 387
      Height = 26
      CharCase = ecUpperCase
      EditLabel.Width = 59
      EditLabel.Height = 18
      EditLabel.Caption = 'Descri'#231#227'o'
      MaxLength = 50
      TabOrder = 2
    end
    object txtValor: TLabeledEdit
      Left = 416
      Top = 91
      Width = 121
      Height = 26
      EditLabel.Width = 32
      EditLabel.Height = 18
      EditLabel.Caption = 'Valor'
      TabOrder = 3
    end
    object txtData: TMaskEdit
      Left = 24
      Top = 41
      Width = 129
      Height = 26
      EditMask = '!99/99/9999;1;_'
      MaxLength = 10
      TabOrder = 4
      Text = '  /  /    '
    end
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 176
    Width = 803
    Height = 272
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -15
    TitleFont.Name = 'Calibri'
    TitleFont.Style = []
  end
  object MainMenu1: TMainMenu
    Left = 768
    Top = 8
    object Fechar1: TMenuItem
      Caption = 'Fechar'
      OnClick = Fechar1Click
    end
    object Categoria1: TMenuItem
      Caption = 'Categoria'
    end
  end
end
