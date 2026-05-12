unit UHugo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, ComObj,
  Dialogs, Menus, StdCtrls, Grids, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  Thugo = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    btnImportar: TButton;
    OpenDialog1: TOpenDialog;
    StringGrid1: TStringGrid;
    txtTotal: TLabeledEdit;
    Button1: TButton;
    qr: TZQuery;
    cbZe: TComboBox;
    procedure Fechar1Click(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure calcularTotal();
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    function XlsToStringGrid(XStringGrid: TStringGrid; xFileXLS: string): Boolean;
  public
    { Public declarations }
  end;

var
  hugo: Thugo;

implementation

uses urelGeral5, Biblioteca, Udm;

{$R *.dfm}

procedure Thugo.Fechar1Click(Sender: TObject);
begin
  close;
end;

function Thugo.XlsToStringGrid(XStringGrid: TStringGrid;
  xFileXLS: string): Boolean;
const
   xlCellTypeLastCell = $0000000B;
var
   XLSAplicacao, AbaXLS: OLEVariant;
   RangeMatrix: Variant;
   x, y, k, r: Integer;
begin
   Result := False;
   // Cria Excel- OLE Object
   XLSAplicacao := CreateOleObject('Excel.Application');
   try
   // Esconde Excel
      XLSAplicacao.Visible := False;
      // Abre o Workbook
      XLSAplicacao.Workbooks.Open(xFileXLS);

      {Selecione aqui a aba que você deseja abrir primeiro - 1,2,3,4....}
      XLSAplicacao.WorkSheets[1].Activate;
      {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
      AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(xFileXLS)].WorkSheets[1];

      AbaXLS.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;
      // Pegar o número da última linha
      x := XLSAplicacao.ActiveCell.Row;
      // Pegar o número da última coluna
      y := XLSAplicacao.ActiveCell.Column;
      // Seta xStringGrid linha e coluna
      XStringGrid.RowCount := x;
      XStringGrid.ColCount := y;
      // Associaca a variant WorkSheet com a variant do Delphi
      RangeMatrix := XLSAplicacao.Range['A1', XLSAplicacao.Cells.Item[x, y]].Value;
      // Cria o loop para listar os registros no TStringGrid
      k := 1;
      repeat
         for r := 1 to y do
            XStringGrid.Cells[(r - 1), (k - 1)] := RangeMatrix[k, r];
   
         Inc(k, 1);
      until k > x;
      RangeMatrix := Unassigned;
      finally
            // Fecha o Microsoft Excel
            if not VarIsEmpty(XLSAplicacao) then
            begin
                  XLSAplicacao.Quit;
                  XLSAplicacao := Unassigned;
                  AbaXLS := Unassigned;
                  Result := True;
            end;
      end;
         with StringGrid1 do
  begin
   Cells[0,0] := 'Parceiro';
   Cells[1,0] := 'Data';
   Cells[2,0] := 'Hora';
   Cells[3,0] := 'Nº Pedido';
   Cells[4,0] := 'Produto';
   Cells[5,0] := 'Quantidade';
   Cells[6,0] := 'P. Real';
   Cells[7,0] := 'P. Unitário';
   Cells[8,0] := 'P. Neg';
   Cells[9,0] := 'Markup';
   Cells[10,0] := 'Restituição';
   Cells[11,0] := 'Restituição';
   Cells[12,0] := 'Origem';


   ColWidths[0] := 150;
   ColWidths[1] := 80;
   ColWidths[2] := 80;
   ColWidths[3] := 80;
   ColWidths[4] := 350;
   ColWidths[5] := 80;
   ColWidths[6] := 80;
   ColWidths[7] := 80;
   ColWidths[8] := 150;
   ColWidths[10] := 80;
   ColWidths[11] := 80;
   ColWidths[12] := 200;
  // FixedRows:=1;
  end;
  calcularTotal;
end;

procedure Thugo.btnImportarClick(Sender: TObject);
begin
                 if OpenDialog1.Execute then
            XlsToStringGrid(StringGrid1,OpenDialog1.FileName)

end;

procedure Thugo.calcularTotal;
var   total:real;
i:integer;
valor:string;
begin
  total:=0;
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
     valor:= StringGrid1.cells[13, i];
    total:= total + StrToFloat(valor);
  end;
  txtTotal.Text:=FormatFloat('R$ 0.00',total);
end;


procedure Thugo.Button1Click(Sender: TObject);
var   total:real;
i:integer;
precoReal,qtd,data,hora,produto,pedido,precoUni:string;
begin
  total:=0;
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
    data:=convdataZe(StringGrid1.cells[1, i]);
    hora:= StringGrid1.cells[2, i];
    pedido:= StringGrid1.cells[3, i];
    produto:= StringGrid1.cells[4, i];
    qtd:= StringGrid1.cells[5, i];
    precoReal:= StringGrid1.cells[6, i];
    precoUni:= StringGrid1.cells[7, i];
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into import_ze_delivery ');
      SQL.Add('values(null,'''+data+''','''+hora+''',');
      SQL.Add(''''+pedido+''','''+cbZe.text+''','''+produto+''',');
      SQL.Add(''''+qtd+''','''+Tiravirgula(precoReal)+''','''+Tiravirgula(precoUni)+''')');
      ExecSQL;
    end;
  end;
  ShowMessage('Importação salva com sucesso');
end;

end.
