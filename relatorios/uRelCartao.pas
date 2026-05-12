unit uRelCartao;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelCartao = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    qrCaixa: TQRLabel;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel12: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel16: TQRLabel;
    QRDBText8: TQRDBText;
    qrRelGeral: TZQuery;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr4: TQRExpr;
  private

  public

  end;

var
  relCartao: TrelCartao;

implementation

uses Udm;

{$R *.DFM}

end.
