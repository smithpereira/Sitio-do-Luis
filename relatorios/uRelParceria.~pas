unit uRelParceria;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelParceria = class(TQuickRep)
    qrRelGeral: TZQuery;
    QRGroup1: TQRGroup;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel15: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel3: TQRLabel;
    SummaryBand1: TQRBand;
    ZQuery1: TZQuery;
    ZQuery2: TZQuery;
    QRShape4: TQRShape;
    QRLabel6: TQRLabel;
    ttGeralVendasProdutos: TQRLabel;
    ttGeralVendasPulseiras: TQRLabel;
    ttGeralDespesasEvento: TQRLabel;
    liquido: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    empresa: TQRLabel;
    periodo: TQRLabel;
    QRShape1: TQRShape;
    QRLabel16: TQRLabel;
    QRShape2: TQRShape;
    ttGeralComprasProdutos: TQRLabel;
    ttGeralComprasPulseiras: TQRLabel;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRLabel4: TQRLabel;
    QRShape6: TQRShape;
    QRLabel8: TQRLabel;
    QRShape7: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel23: TQRLabel;
    procedure QuickRepAfterPrint(Sender: TObject);
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private

  public

  end;

var
  relParceria: TrelParceria;

implementation

uses uDm;

{$R *.DFM}

procedure TrelParceria.QuickRepAfterPrint(Sender: TObject);
begin
  QRGroup1.enabled := false
end;

procedure TrelParceria.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRGroup1.enabled := false
end;

end.  
