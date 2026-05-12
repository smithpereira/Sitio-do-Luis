unit URelEventos;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, QuickRpt, QRCtrls;

type
  TrelEventos = class(TQuickRep)
    SummaryBand1: TQRBand;
    DetailBand1: TQRBand;
    ColumnHeaderBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
  private

  public

  end;

var
  relEventos: TrelEventos;

implementation

{$R *.DFM}

end.
