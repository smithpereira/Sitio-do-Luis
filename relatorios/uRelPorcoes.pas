unit uRelPorcoes;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelPorcoes = class(TQuickRep)
    DetailBand1: TQRBand;
    ColumnHeaderBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    qrRelLucro: TZQuery;
    SummaryBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText8: TQRDBText;
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRLabel13: TQRLabel;
    qrCaixa: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel16: TQRLabel;
    qrMedia: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel19: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText6: TQRDBText;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRDBText7: TQRDBText;
  private

  public

  end;

var
  relPorcoes: TrelPorcoes;

implementation

uses uDm;

{$R *.DFM}

end.
