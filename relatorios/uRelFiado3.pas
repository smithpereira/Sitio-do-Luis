unit uRelFiado3;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelFiado3 = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrCliente: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    ColumnHeaderBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel17: TQRLabel;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    qrRelFiado: TZQuery;
    SummaryBand1: TQRBand;
    QRLabel9: TQRLabel;
    ttgeral: TQRLabel;
    QRLabel10: TQRLabel;
    desconto: TQRLabel;
    QRLabel14: TQRLabel;
    dinheiro: TQRLabel;
    QRLabel15: TQRLabel;
    cc: TQRLabel;
    QRLabel19: TQRLabel;
    cd: TQRLabel;
    QRLabel18: TQRLabel;
    da: TQRLabel;
  private

  public

  end;

var
  relFiado3: TrelFiado3;

implementation

{$R *.DFM}

end.
