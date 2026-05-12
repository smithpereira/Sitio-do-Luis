unit uRelLucro;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelLucro = class(TQuickRep)
    DetailBand1: TQRBand;
    ColumnHeaderBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel8: TQRLabel;
    qrRelLucro: TZQuery;
    SummaryBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    ttcp: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel11: TQRLabel;
    QRSysData1: TQRSysData;
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRLabel13: TQRLabel;
    luc1: TQRExpr;
    tc1: TQRExpr;
    QRLabel14: TQRLabel;
    QRDBText9: TQRDBText;
    qrCaixa: TQRLabel;
    QRLabel1: TQRLabel;
    td1: TQRExpr;
    luc: TQRLabel;
    tv: TQRLabel;
    tv1: TQRExpr;
    tc: TQRLabel;
    td: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel19: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText6: TQRDBText;
    media: TQRLabel;
    QRSysData2: TQRSysData;
  private

  public

  end;

var
  relLucro: TrelLucro;

implementation

uses uDm;

{$R *.DFM}

end.
