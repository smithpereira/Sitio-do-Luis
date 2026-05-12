unit uRelControleEstoque;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TrelControleEstoque = class(TQuickRep)
    TitleBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRSysData2: TQRSysData;
    qrRelGeral: TZQuery;
    DetailBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel15: TQRLabel;
    sald: TQRDBText;
    lbSaldo: TQRLabel;
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRepAfterPrint(Sender: TObject);
    procedure QuickRepStartPage(Sender: TCustomQuickRep);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  relControleEstoque: TrelControleEstoque; saldo:integer;

implementation

uses uDm;

{$R *.DFM}

procedure TrelControleEstoque.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  saldo:=0;
  QRGroup1.enabled := false
end;

procedure TrelControleEstoque.QuickRepAfterPrint(Sender: TObject);
begin
  saldo:=0;
  QRGroup1.enabled := false;
end;

procedure TrelControleEstoque.QuickRepStartPage(Sender: TCustomQuickRep);
begin
  saldo:=0;
end;

procedure TrelControleEstoque.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  lbSaldo.Caption := FormatFloat('00', saldo);
end;

procedure TrelControleEstoque.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  saldo:= saldo + qrrelgeral.fieldbyname('saldo').AsInteger;
end;

end.
