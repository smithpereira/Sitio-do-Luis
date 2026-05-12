unit uRelGeral7;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelGeral7 = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRSysData2: TQRSysData;
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape1: TQRShape;
    ColumnHeaderBand1: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape2: TQRShape;
    QRLabel5: TQRLabel;
    lbSaldoAnt: TQRLabel;
    lbcredito: TQRLabel;
    lbdebito: TQRLabel;
    lbsaldo: TQRLabel;
    qrSald: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText5: TQRDBText;
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  relGeral7: TrelGeral7;

implementation

uses uDm;

{$R *.DFM}

procedure TrelGeral7.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  lbcredito.Caption:='Crédito: '+FormatFloat('0.00',relGeral7.QRExpr2.Value.dblResult);
  lbdebito.Caption:='Débito: '+FormatFloat('0.00',relGeral7.QRExpr3.Value.dblResult);
  lbsaldo.Caption:='Saldo Atual: '+FormatFloat('0.00',StrToFloat(qrSald.Caption)+ relGeral7.QRExpr2.Value.dblResult - relGeral7.QRExpr3.Value.dblResult);
end;

end.
