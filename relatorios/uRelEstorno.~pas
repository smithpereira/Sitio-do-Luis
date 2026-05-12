unit uRelEstorno;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelConsEstoqueEst = class(TQuickRep)
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    qr: TZQuery;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel4: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel5: TQRLabel;
    QRBand2: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel20: TQRLabel;
    qrCaixa: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel1: TQRLabel;
    QRDBText8: TQRDBText;
    SummaryBand1: TQRBand;
    qtd: TQRLabel;
    QRSysData1: TQRSysData;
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
  relConsEstoqueEst: TrelConsEstoqueEst;

implementation

uses uDm, Biblioteca;

{$R *.DFM}

procedure TrelConsEstoqueEst.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
 // QRGroup1.enabled := false;
end;

procedure TrelConsEstoqueEst.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin

 // qrExpSaldo.Expression := 'sum(StrToInt(qrSaldAnt.Caption) + qrExpSaldo.Value.intResult)';
end;

procedure TrelConsEstoqueEst.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
 var  obs:TStringList;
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
    { }
  {  QRMemo1.Lines.Clear;
    if qrRelGeral.FieldByName('obs').asString <> '' then
    begin
      QRMemo1.Lines.Add(Trim(qrRelGeral.FieldByName('obs').asString));
    end;
 }
// qrMemo1.Lines.Text := qrRelGeral.FieldbyName('obs').Value;


end;

end.
