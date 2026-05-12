unit uRelGeral;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelEvento = class(TQuickRep)
    TitleBand1: TQRBand;
    empresa: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    QRDBText4: TQRDBText;
    SummaryBand1: TQRBand;
    periodo: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    ttRec: TQRLabel;
    QRShape4: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape5: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    ttLiq: TQRLabel;
    QRLabel19: TQRLabel;
    lqMessias: TQRLabel;
    lbRMess: TQRLabel;
    lbDespMes: TQRLabel;
    lbSalMes: TQRLabel;
    lbLqHugo: TQRLabel;
    lbRhU: TQRLabel;
    lbHDesp: TQRLabel;
    lbSalH: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
  private

  public

  end;

var
  relEvento: TrelEvento;

implementation

uses uDm;

{$R *.DFM}

end.
