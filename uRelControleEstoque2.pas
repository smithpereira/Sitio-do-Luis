unit uRelControleEstoque2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelControleEstoque2 = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    sald: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
  private

  public

  end;

var
  relControleEstoque2: TrelControleEstoque2; saldo:integer;

implementation

uses uDm;

{$R *.DFM}

end.
