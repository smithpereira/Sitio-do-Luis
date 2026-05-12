unit uRelConsFuncionario2;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TRelConsFuncionario2 = class(TQuickRep)
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    qr: TZQuery;
    QRDBText2: TQRDBText;
    QRShape2: TQRShape;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    qrSalarioMes: TQRLabel;
    qrDB: TQRLabel;
    qrSaldo: TQRLabel;
    QRLabel1: TQRLabel;
    qrMD: TQRLabel;
    TitleBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel11: TQRLabel;
    qrData: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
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
  RelConsFuncionario2: TRelConsFuncionario2;

implementation

uses uDm, Biblioteca;

{$R *.DFM}

procedure TRelConsFuncionario2.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
 // QRGroup1.enabled := false;
end;

procedure TRelConsFuncionario2.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin

 // qrExpSaldo.Expression := 'sum(StrToInt(qrSaldAnt.Caption) + qrExpSaldo.Value.intResult)';
end;

procedure TRelConsFuncionario2.DetailBand1BeforePrint(Sender: TQRCustomBand;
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
