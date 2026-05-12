unit uRelEstoqueTodos;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelControle5 = class(TQuickRep)
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    QRBand2: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel20: TQRLabel;
    qrCaixa: TQRLabel;
    qr: TZQuery;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    qrAnt: TQRLabel;
    qrAt: TQRLabel;
    qrF: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText6: TQRDBText;
    qrPeriodo: TQRLabel;
    QRSysData3: TQRSysData;
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public
      data:string;
  end;

var
  relControle5: TrelControle5;

implementation

uses uDm, Biblioteca;

{$R *.DFM}

procedure TrelControle5.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
 // QRGroup1.enabled := false;
end;

procedure TrelControle5.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin

 // qrExpSaldo.Expression := 'sum(StrToInt(qrSaldAnt.Caption) + qrExpSaldo.Value.intResult)';
end;

procedure TrelControle5.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//QRLabel7.Caption :=FormatFloat('00', QRExpr1.Value.dblResult + QRExpr2.Value.dblResult);
 // msql(qr,'select creditoQtd - debitoqtd as cd from controleEstoque where dataCadastro < '''+data+''' and produto='''+qrRelGeral.fieldbyname('produto').AsString+''' ',0,1);
 { if qr.fieldbyname('cd').AsInteger > 0  then
  begin
    qrSaldAnt.Caption:=qr.fieldbyname('cd').AsString;
   // QRExpr1.Value.intResult:=qr.fieldbyname('cd').AsInteger;
  end
  else
  begin
    qrSaldAnt.Caption:='0';
  end; }
end;

end.
