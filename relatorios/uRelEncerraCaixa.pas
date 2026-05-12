unit uRelEncerraCaixa;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls;

type
  TrelEncerraCaixa = class(TQuickRep)
    SummaryBand1: TQRBand;
    QRLabel1: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    qrData: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    qrUsuario: TQRLabel;
    QRLabel6: TQRLabel;
    qrCaixa: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    saldoAnt: TQRLabel;
    RecVendas: TQRLabel;
    RecMD: TQRLabel;
    RFiado: TQRLabel;
    Dinheiro: TQRLabel;
    CC: TQRLabel;
    CD: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    VFiado: TQRLabel;
    QRShape10: TQRShape;
    QRLabel26: TQRLabel;
    Saldo: TQRLabel;
    QRLabel4: TQRLabel;
    Final: TQRLabel;
    QRLabel11: TQRLabel;
    Dif: TQRLabel;
    Desp: TQRLabel;
    QRLabel15: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    RFiadoC: TQRLabel;
    QRShape4: TQRShape;
    QRLabel19: TQRLabel;
    trC: TQRLabel;
    QRShape11: TQRShape;
    QRLabel21: TQRLabel;
    trD: TQRLabel;
    QRShape12: TQRShape;
    QRLabel20: TQRLabel;
    QRShape13: TQRShape;
    desconto: TQRLabel;
    QRLabel22: TQRLabel;
    RFiadoDesconto: TQRLabel;
    QRShape14: TQRShape;
  private

  public

  end;

var
  relEncerraCaixa: TrelEncerraCaixa;

implementation

{$R *.DFM}

end.
