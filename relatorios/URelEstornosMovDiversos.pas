unit URelEstornosMovDiversos;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelEstMovDiversos = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    qrCaixa: TQRLabel;
    DetailBand1: TQRBand;
    data: TQRDBText;
    QRShape2: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    qr: TZQuery;
    QRDBText5: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText6: TQRDBText;
    Valor: TQRLabel;
    QRDBText7: TQRDBText;
  private

  public

  end;

var
  relEstMovDiversos: TrelEstMovDiversos;

implementation

uses Udm;

{$R *.DFM}

end.
