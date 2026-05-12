unit UExibirZeDelivery;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, ComObj,
  Dialogs, Menus, StdCtrls, Grids, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, DBGrids, ComCtrls, Mask;

type
  TzeDelivery = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    btnImportar: TButton;
    OpenDialog1: TOpenDialog;
    StringGrid1: TStringGrid;
    ttPrecoReal: TLabeledEdit;
    Button1: TButton;
    qr: TZQuery;
    StringGrid2: TStringGrid;
    DataSource1: TDataSource;
    qrCo: TZQuery;
    DBGrid1: TDBGrid;
    txtDesconto: TLabeledEdit;
    txtTotal: TLabeledEdit;
    qrexists: TZQuery;
    Button2: TButton;
    qrAcao: TZQuery;
    qrFin: TZQuery;
    Edit1: TEdit;
    StringGrid3: TStringGrid;
    pb: TProgressBar;
    Label2: TLabel;
    Label3: TLabel;
    qrDesconto: TZQuery;
    Label1: TLabel;
    qrConfigPack: TZQuery;
    qrPack: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure calcularTotal();
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure LimpaGrid(Grid: TStringGrid);
  private
    { Private declarations }
    function XlsToStringGrid(XStringGrid: TStringGrid; xFileXLS: string): Boolean;
    function XlsToStringGridCupon(XStringGrid: TStringGrid; xFileXLS: string): Boolean;
        function XlsToStringGridFrete(XStringGrid: TStringGrid; xFileXLS: string): Boolean;
  public
   ze,dataCaixa,usuario:string;
  end;

var
  zeDelivery: TzeDelivery;

implementation

uses urelGeral5, Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure TzeDelivery.Fechar1Click(Sender: TObject);
begin
 Button2.Enabled:=false;
  close;
end;

function TzeDelivery.XlsToStringGrid(XStringGrid: TStringGrid;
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
      XLSAplicacao.WorkSheets[2].Activate;
      {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
      AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(xFileXLS)].WorkSheets[2];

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
  // Cells[0,0] := 'Parceiro';
  Cells[1,0] := 'Data';
   Cells[2,0] := 'Hora';
   Cells[3,0] := 'Nº Pedido';
   Cells[4,0] := 'Produto';
   Cells[5,0] := 'Quantidade';
   Cells[6,0] := 'P. Real';
   {Cells[7,0] := 'P. Unitário';
   Cells[8,0] := 'P. Neg';
   Cells[9,0] := 'Markup';
   Cells[10,0] := 'Restituição';
   Cells[11,0] := 'Restituição';
   Cells[12,0] := 'Origem'; }


   ColWidths[0] := 150;
   ColWidths[1] := 80;
   ColWidths[2] := 80;
   ColWidths[3] := 80;
   ColWidths[4] := 350;
   ColWidths[5] := 80;
   ColWidths[6] := 80;
   {ColWidths[7] := 80;
   ColWidths[8] := 150;
   ColWidths[10] := 80;
   ColWidths[11] := 80;
   ColWidths[12] := 200;   }
  // FixedRows:=1;
  end;
end;

procedure TzeDelivery.btnImportarClick(Sender: TObject);
//label x;
begin
 {msql(qrAcao,'select * from import_ze_delivery where dtcad='''+CONVDT(data)+'''',0,1);
  if qrAcao.RecordCount <> 0 then
  begin
    ShowMessage('Data '+txtData.Text+' Ja importado');
    goto x;
  end;}
  if OpenDialog1.Execute then
  begin
    {if txtData.Text = '  /  /    ' then
    begin
      ShowMessage('Data e obrigatorio');
      goto x;
    end;  }
   { msql(qrAcao,'select id from finalizaZe where nomeArquivo='''+ExtractFileName(OpenDialog1.FileName)+'''',0,1);
   if qrAcao.RecordCount > 0 then
   begin
     ShowMessage('Arquivo '+ExtractFileName(OpenDialog1.FileName)+' Já foi importado!');
   end
   else
   begin   }
     XlsToStringGrid(StringGrid1,OpenDialog1.FileName) ;
            XlsToStringGridCupon(StringGrid2,OpenDialog1.FileName)  ;
            XlsToStringGridFrete(StringGrid3,OpenDialog1.FileName)  ;
     Button1.Click;

    end;
    // x:

  end;
procedure TzeDelivery.calcularTotal;
var   total,desconto:real;
i:integer;
preco,qtd:string;
begin
  total:=0;
  desconto:=0;
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
     preco:= StringGrid1.cells[6, i];
     qtd:= StringGrid1.cells[5, i];
     if qtd='' then qtd:='0';
    total:= total + (StrToFloat(qtd) * StrToFloat(preco));
  end;
  for i :=1 to StringGrid2.RowCount - 1 do
  begin
    desconto:=desconto + StrToFloat(StringGrid2.cells[4, i]);
  end;
  ttPrecoReal.Text:=FormatFloat('R$ 0.00',total);
  txtDesconto.Text:=FormatFloat('R$ 0.00',desconto);
  txtTotal.Text:=FormatFloat('R$ 0.00',total - desconto);
end;


procedure TzeDelivery.Button1Click(Sender: TObject);
var   total:real;
i,j,cont:integer;
precoReal,qtd,data,data2,hora,produto,pedido,precoUni,precoNeg,precoRest,markup,desconto:string;
begin
  total:=0;
  for i :=1 to StringGrid1.RowCount - 1 do
  begin

        pedido:= StringGrid1.cells[3, i];
        data:= ConverteData(StringGrid1.cells[1, i]);
        hora:= StringGrid1.cells[2, i];
        produto:= StringGrid1.cells[4, i];
        precoReal:=StringGrid1.cells[6, i];
        precoUni:= StringGrid1.cells[7, i];
        qtd:= StringGrid1.cells[5, i];
        precoNeg:= StringGrid1.cells[8, i];
        markup:= StringGrid1.cells[9, i];
        precoRest:= StringGrid1.cells[10, i];

      msql(qrConfigPack,'select id_produto,quantidade from configPack where descricao='''+produto+'''',0,1);
      if(qrConfigPack.RecordCount > 0)then
      begin
        msql(qrPack,'select * from produto where id = '''+qrConfigPack.fieldbyname('id_produto').asString+'''',0,1);
        produto:=  qrPack.fieldbyname('descricao').asString;
        qtd:= FormatFloat('00',StrToFloat(qrConfigPack.fieldbyname('quantidade').asString) * StrToFloat(qtd));
        precoUni:= FormatFloat('0.00',StrToFloat(qrPack.fieldbyname('precoCompra').AsString));
        precoReal:=  FormatFloat('0.00',StrToFloat(qrPack.fieldbyname('precoVenda').asString));
      end;

        with qrexists do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select id from hist_import_ze_delivery ');
          SQL.Add('where dtCad = '''+data+''' and ');
          SQL.Add('numero_pedido='''+pedido+''' and produto='''+produto+'''');
          Open;
        end;

       if qrexists.RecordCount = 0 then
        begin
          with qr do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into import_ze_delivery ');
            SQL.Add('values(null,'''+data+''','''+hora+''',');
            SQL.Add(''''+pedido+''','''+ze+''','''+produto+''',');
            SQL.Add(''''+qtd+''','''+Tiravirgula(precoReal)+''','''+Tiravirgula(precoUni)+''',null,null,');
            SQL.Add(''''+Tiravirgula(markup)+''','''+Tiravirgula(precoRest)+''','''+Tiravirgula(precoNeg)+''','''+ExtractFileName(OpenDialog1.FileName)+''')');
            ExecSQL;
          end;

         with qr do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into hist_import_ze_delivery ');
            SQL.Add('values(null,'''+data+''','''+hora+''',');
            SQL.Add(''''+pedido+''','''+ze+''','''+produto+''',');
            SQL.Add(''''+qtd+''','''+Tiravirgula(precoReal)+''','''+Tiravirgula(precoUni)+''',null,null,');
            SQL.Add(''''+Tiravirgula(markup)+''','''+Tiravirgula(precoRest)+''','''+Tiravirgula(precoNeg)+''','''+ExtractFileName(OpenDialog1.FileName)+''')');
            ExecSQL;
          end;

      end;
          //  pb.Position:= pb.Position+1;
  end;
  with qrCo do
  begin
    Close;
    SQL.Clear;
    SQL.add('select i.dtCad,hora,markup,preco_unit,preco_rest,preco_neg,numero_pedido,produto,quantidade,');
    SQL.add('preco_real,coalesce(d.desconto,0) as desconto,((preco_real * quantidade) - coalesce(d.desconto,0)) as subTotal ');
    SQL.add('from import_ze_delivery i left join descontoZe d on i.numero_pedido=d.pedido  order by i.dtCad desc');
    OPen;
  end;
  TNumericField(qrCo.FieldByName('desconto')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('preco_real')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('preco_neg')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('preco_rest')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('markup')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('preco_real')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('subTotal')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('desconto')).DisplayFormat := '0.00';
  TNumericField(qrCo.FieldByName('quantidade')).DisplayFormat := '00';
  calcularTotal;
  Button2.Enabled:=true;
end;

function TzeDelivery.XlsToStringGridCupon(XStringGrid: TStringGrid;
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
      XLSAplicacao.WorkSheets[3].Activate;
      {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
      AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(xFileXLS)].WorkSheets[3];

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
         with StringGrid2 do
  begin
  // Cells[0,0] := 'Parceiro';
   Cells[1,0] := 'Data';
   Cells[2,0] := 'Hora';
   Cells[3,0] := 'Nº Pedido';
   Cells[4,0] := 'Desconto';
 //  Cells[6,0] := 'P. Real';
   {Cells[7,0] := 'P. Unitário';
   Cells[8,0] := 'P. Neg';
   Cells[9,0] := 'Markup';
   Cells[10,0] := 'Restituição';
   Cells[11,0] := 'Restituição';
   Cells[12,0] := 'Origem'; }


 //  ColWidths[0] := 150;
   ColWidths[1] := 80;
   ColWidths[2] := 80;
   ColWidths[3] := 80;
   ColWidths[4] := 350;
  // ColWidths[6] := 80;
   {ColWidths[7] := 80;
   ColWidths[8] := 150;
   ColWidths[10] := 80;
   ColWidths[11] := 80;
   ColWidths[12] := 200;   }
  // FixedRows:=1;

  end;

 end;
procedure TzeDelivery.Button2Click(Sender: TObject);
var desconto,ze,hora,dataInicialZe,frete,numero,produto,quantidade,precoUnit,precoReal,data,total,teveDesc,pedido:string;
tamanho,i:integer;
label x;
begin
      msql(qrAcao,'insert into finalizaZe values(null,'''+convdt(DateToStr(now))+''','''+ExtractFileName(OpenDialog1.FileName)+''')',0,0);
      for i :=1 to StringGrid3.RowCount - 1 do
      begin
      data:= ConverteData(StringGrid3.cells[1, i]);
      frete:= StringGrid3.cells[4, i];
      pedido:= StringGrid3.cells[3, i];
       with qr do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into freteZe ');
          SQL.Add('values(null,'''+data+''','''+pedido+''',');
          SQL.Add(''''+Tiravirgula(frete)+''','''+ExtractFileName(OpenDialog1.FileName)+''')');
          ExecSQL;
        end;
    end;
    for i :=1 to StringGrid2.RowCount - 1 do
      begin
      data:= ConverteData(StringGrid2.cells[1, i]);
      desconto:= StringGrid2.cells[4, i];
      pedido:= StringGrid2.cells[3, i];
       with qr do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into descontoZe ');
          SQL.Add('values(null,'''+data+''','''+pedido+''',');
          SQL.Add(''''+Tiravirgula(desconto)+''','''+ExtractFileName(OpenDialog1.FileName)+''')');
          ExecSQL;
        end;
    end;

 msql(qrexists,'select min(dtCad) as dtCad from import_ze_delivery',0,1);
 dataInicialZe:= qrexists.fieldbyname('dtCad').asString;
  pdv.Button3.Click;
  pdv.txtDataZe.Text := dataInicialZe;
  pdv.nomeArq.Text:=ExtractFileName(OpenDialog1.FileName);
  button2.enabled:=false;
 // LimpaGrid(StringGrid1);
 // LimpaGrid(StringGrid2);
 // LimpaGrid(StringGrid3);
  close;
  x:
end;

function TzeDelivery.XlsToStringGridFrete(XStringGrid: TStringGrid;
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

end;

procedure TzeDelivery.LimpaGrid(Grid: TStringGrid);
var lin, col: integer;
begin
     for lin := 1 to Grid.RowCount - 1 do
       for col := 0 to Grid.ColCount - 1 do
         Grid.Cells[col, lin] := '';

end;

end.
