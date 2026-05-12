unit URelConsultaVendas;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset,PRINTERS ;

type
  TrelConsultaVendas = class(TQuickRep)
    qr: TZQuery;
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    qrData: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    qrCaixa: TQRLabel;
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public
            Pagina:Integer;
  end;

var
  relConsultaVendas: TrelConsultaVendas;

implementation

uses Udm;

{$R *.DFM}

procedure TrelConsultaVendas.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
if Pagina <= 94 then

  relConsultaVendas.Page.Orientation := poPortrait

else

  relConsultaVendas.Page.Orientation := poLandscape;
end;

end.
