unit uRelFiado;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelFiado = class(TQuickRep)
    DetailBand1: TQRBand;
    ColumnHeaderBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel2: TQRLabel;
    QRDBText6: TQRDBText;
    qrRelFiado: TZQuery;
    QRLabel5: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrCliente: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel16: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel11: TQRLabel;
    QRDBText7: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    qrD: TQRLabel;
    qrCC: TQRLabel;
    qrCD: TQRLabel;
    QRShape1: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel15: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    qrDin: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    qrTvD: TQRLabel;
    qrTvcc: TQRLabel;
    qrTvcd: TQRLabel;
    qrVF: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel17: TQRLabel;
    QRShape11: TQRShape;
    qrDesc: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRLabel19: TQRLabel;
    QRShape14: TQRShape;
    QRdEB: TQRLabel;
    QRLabel18: TQRLabel;
    qrDesconto: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel24: TQRLabel;
    qrLiq: TQRLabel;
    QRLabel8: TQRLabel;
    qriDesc: TQRLabel;
  private

  public

  end;

var
  relFiado: TrelFiado;

implementation

uses uDm;

{$R *.DFM}

end.
