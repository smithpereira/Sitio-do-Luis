unit UrelEstornos;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelEstornos = class(TQuickRep)
    QRBand2: TQRBand;
    QRLabel12: TQRLabel;
    titulo: TQRLabel;
    qrCaixa: TQRLabel;
    QRSysData3: TQRSysData;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel6: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRShape2: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    qr: TZQuery;
    QRLabel2: TQRLabel;
    QRDBText7: TQRDBText;
  private

  public

  end;

var
  relEstornos: TrelEstornos;

implementation

uses Udm;

{$R *.DFM}

end.
