unit UConfig;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ZConnection, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  StdCtrls, Grids, DBGrids, Menus, ExtCtrls, Buttons;

type
  Tbaixa = class(TForm)
    BancoNovo: TZConnection;
    BancoVelho: TZConnection;
    Button1: TButton;
    qrConsVelho: TZQuery;
    qrConsNovo: TZQuery;
    StringGrid1: TStringGrid;
    txtProduto: TLabeledEdit;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    cbCaixa: TComboBox;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    btnTt: TBitBtn;
    Panel1: TPanel;
    btn: TBitBtn;
    qrRegistrar: TZQuery;
    BitBtn3: TBitBtn;
    btnS: TBitBtn;
    ransferncia1: TMenuItem;
    qrCaixa: TZQuery;
    qrCaix: TZQuery;
    procedure Button1Click(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Fechar1Click(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure config;
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTtClick(Sender: TObject);
    procedure btnClick(Sender: TObject);
    procedure limpar;
    procedure BitBtn3Click(Sender: TObject);
    procedure btnSClick(Sender: TObject);
    procedure ransferncia1Click(Sender: TObject);
    procedure cbCaixaSelect(Sender: TObject);
  private
    { Private declarations }
  public
    data,idUsuario:string;
  end;

var
  baixa: Tbaixa;

implementation

uses Biblioteca, Udm, UCkConsultaProdutos, UTransferencia;

{$R *.dfm}

procedure Tbaixa.Button1Click(Sender: TObject);
begin
  msql(qrConsNovo,'delete from categoria',0,0);
  msql(qrConsNovo,'delete from produto',0,0);
  msql(qrConsNovo,'delete from cliente',0,0);
//categoria
  msql(qrConsVelho,'select * from categoria  where tipo=''PR''',0,1);
  while(not qrConsVelho.Eof)do
  begin
    with qrConsNovo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into categoria values('''+IntToStr(qrConsVelho.fieldbyname('id').AsInteger)+''',''PR'',');
      SQL.Add(''''+qrConsVelho.fieldbyname('descricao').AsString+''',');
      SQL.Add('''0'',''1'')');
      ExecSQL;
    end;
    qrConsVelho.Next;
  end;
  //cliente
 { msql(qrConsVelho,'select * from pagamentos',0,1);
  while(not qrConsVelho.Eof)do
  begin
    with qrConsNovo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into cliente(nome,ativo,func) values('''+qrConsVelho.fieldbyname('nome').AsString+''',''1'','''+qrConsVelho.fieldbyname('func').AsString+''')');
      ExecSQL;
    end;
    qrConsVelho.Next;
  end; }
  //cliente
  msql(qrConsVelho,'select * from cliente',0,1);
  while(not qrConsVelho.Eof)do
  begin
    with qrConsNovo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into cliente(nome,ativo,func) values('''+qrConsVelho.fieldbyname('nome').AsString+''',''1'','''+qrConsVelho.fieldbyname('func').AsString+''')');
      ExecSQL;
    end;
    qrConsVelho.Next;
  end;
  ShowMessage('Ate produto');
  //produto
  msql(qrConsVelho,'select c.id, p.descricao,p.precoCompra,p.precoVenda from produto p inner join categoria c on c.id=p.id_categoria where c.tipo=''PR''',0,1);
  while(not qrConsVelho.Eof)do
  begin
    with qrConsNovo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into produto values(null,'''+IntToStr(qrConsVelho.fieldbyname('id').AsInteger)+''',');
      SQL.Add(''''+qrConsVelho.fieldbyname('descricao').AsString+''',''1'',');
      SQL.Add(''''+Tiravirgula(qrConsVelho.fieldbyname('precoCompra').AsString)+''','''+Tiravirgula(qrConsVelho.fieldbyname('precoVenda').AsString)+''')');
      ExecSQL;
    end;
    qrConsVelho.Next;
  end;
  ShowMessage('Ok');
end;

procedure Tbaixa.StringGrid1KeyPress(Sender: TObject; var Key: Char);
var enc,inc,sob,fal,qtdAt,qtdAtTT:string;
begin
  if key=#13 then
  begin
    if(StringGrid1.Row=StringGrid1.RowCount-1)then
    begin

     enc:= StringGrid1.cells[2, StringGrid1.Row];
     if enc='' then enc:='0';
     sob:= StringGrid1.cells[3, StringGrid1.Row];
     if sob='' then sob:='0';
     fal:= StringGrid1.cells[4, StringGrid1.Row];
     if fal='' then fal:='0';
     inc:= StringGrid1.cells[5, StringGrid1.Row];
     if inc='' then inc:='0';
     qtdAt:= StringGrid1.cells[1, StringGrid1.Row];
     if qtdAt='' then qtdAt:='0';

       if(StrToInt(enc)> StrToInt(qtdAt))then
       begin
         sob:=FormatFloat('00',strtoint(enc)-strtoint(qtdAt));
         fal:='0';
       end
       else
       if(StrToInt(enc)< StrToInt(qtdAt))then
       begin
         fal:=FormatFloat('00',strtoint(qtdAt)-strtoint(enc));
         sob:='0';
       end
       else
       if(StrToInt(enc)= StrToInt(qtdAt))then
       begin
         sob:='0';
         fal:='0';
       end;
       if(enc='0')then
       begin
         sob:='0';
         fal:='0';
       end;
       StringGrid1.cells[3, StringGrid1.Row] := FormatFloat('00',strtoint(sob));
       StringGrid1.cells[4, StringGrid1.Row] := FormatFloat('00',strtoint(fal));
       if(sob<>'0')then
       begin
         StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',(strtoint(sob)+strtoint(qtdAt)+StrToInt(inc)));
       end
       else
       if(fal<>'0')then
       begin
           StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',(strtoint(qtdAt)-strtoint(fal))-StrToInt(inc));
       end
       else
       if(sob='0')and(fal='0')then
       begin
         StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',strtoint(qtdAt)+StrToInt(inc));
       end;
     end
     else
     begin
       enc:= StringGrid1.cells[2, StringGrid1.Row];
       if enc='' then enc:='0';
       sob:= StringGrid1.cells[3, StringGrid1.Row];
       if sob='' then sob:='0';
       fal:= StringGrid1.cells[4, StringGrid1.Row];
       if fal='' then fal:='0';
       inc:= StringGrid1.cells[5, StringGrid1.Row];
       if inc='' then inc:='0';
       qtdAt:= StringGrid1.cells[1, StringGrid1.Row];
       if qtdAt='' then qtdAt:='0';

         if(StrToInt(enc)> StrToInt(qtdAt))then
         begin
           sob:=FormatFloat('00',strtoint(enc)-strtoint(qtdAt));
           fal:='0';
         end
         else
         if(StrToInt(enc)< StrToInt(qtdAt))then
         begin
           fal:=FormatFloat('00',strtoint(qtdAt)-strtoint(enc));
           sob:='0';
         end
         else
         if(StrToInt(enc)= StrToInt(qtdAt))then
         begin
           sob:='0';
           fal:='0';
         end;
         if(enc='0')then
         begin
           sob:='0';
           fal:='0';
         end;
         StringGrid1.cells[3, StringGrid1.Row] := FormatFloat('00',strtoint(sob));
         StringGrid1.cells[4, StringGrid1.Row] := FormatFloat('00',strtoint(fal));
       if(sob<>'0')then
       begin
         StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',(strtoint(sob)+strtoint(qtdAt)+StrToInt(inc)));
       end
       else
       if(fal<>'0')then
       begin
           StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',(strtoint(qtdAt)-strtoint(fal))-StrToInt(inc));
       end
       else
       if(sob='0')and(fal='0')then
       begin
         StringGrid1.cells[8, StringGrid1.Row] := FormatFloat('00',strtoint(qtdAt)+StrToInt(inc));
       end;
         StringGrid1.Row:= StringGrid1.Row+1;
     end;
  end;
end;

procedure Tbaixa.StringGrid1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  if (ARow IN [0,0])then
  begin
    stringgrid1.Options := stringgrid1.Options-[goEditing];
  end
  else
  if (ACol IN [2,1])then
  begin
    stringgrid1.Options := stringgrid1.Options+[goEditing];
  end
  else
  if (ACol IN [5,1])then
  begin
    stringgrid1.Options := stringgrid1.Options+[goEditing];
  end
  else
  if (ACol IN [6,1])then
  begin
    stringgrid1.Options := stringgrid1.Options+[goEditing];
  end
  else
  if (ACol IN [7,1])then
  begin
    stringgrid1.Options := stringgrid1.Options+[goEditing];
  end
  else
  if (ACol IN [9,1])then
  begin
    stringgrid1.Options := stringgrid1.Options+[goEditing];
  end
  else
  begin
    stringgrid1.Options := stringgrid1.Options-[goEditing];
  end;

end;

procedure Tbaixa.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  StringGrid1.Enabled:=false;
end;
procedure Tbaixa.Fechar1Click(Sender: TObject);
begin
  limpar;
  close;
end;

procedure Tbaixa.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    with qrConsNovo do
    begin
       Close;
       SQL.Clear;
       SQL.add('select descricao,precoVenda,precoCompra,');
       SQL.add('(select (case when (sum(e.creditoQtd)-sum(e.debitoQtd))>0 then sum(e.creditoQtd)-sum(e.debitoQtd) else 0 end)as qtd');
       SQL.add('from controleestoque e where p.descricao=e.produto and e.ativo=1 and e.caixa='''+cbCaixa.Text+''' ) as qtd');
       SQL.add('from produto p where ativo=1  and sel=1 and p.descricao like '''+txtProduto.Text+'%'' order by p.descricao asc');
       Open;
    end;
    config;
    StringGrid1.Enabled:=true;
  end
  else
  begin
    with qrConsNovo do
    begin
       Close;
       SQL.Clear;
       SQL.add('select descricao,precoVenda,precoCompra,');
       SQL.add('(select (case when (sum(e.creditoQtd)-sum(e.debitoQtd))>0 then sum(e.creditoQtd)-sum(e.debitoQtd) else 0 end)as qtd');
       SQL.add('from controleestoque e where p.descricao=e.produto and e.ativo=1 and e.caixa='''+cbCaixa.Text+''') as qtd');
       SQL.add('from produto p where ativo=1  and sel=1 order by p.descricao asc');
       Open;
    end;
    config;
    StringGrid1.Enabled:=true;
  end;
end;

procedure Tbaixa.config;
var i,idx,q:integer;
begin
  with stringgrid1 do
  begin
   Cells[0,0] := 'Produtos';
   Cells[1,0] := 'QTD Atual';
   Cells[2,0] := 'QTD Enc';
   Cells[3,0] := 'Sobra';
   Cells[4,0] := 'Falta';
   Cells[5,0] := 'Incluir';
   Cells[6,0] := 'P.Compra';
   Cells[7,0] := 'P.Venda';
   Cells[8,0] := 'QTD Atual';
   Cells[9,0] := 'Obs';



   ColWidths[0] := 220;
   ColWidths[1] := 100;
   ColWidths[2] := 80;
   ColWidths[3] := 80;
   ColWidths[4] := 80;
   ColWidths[5] := 80;
   ColWidths[6] := 80;
   ColWidths[7] := 80;
   ColWidths[8] := 80;
   ColWidths[9] := 350;
  // FixedRows:=1;
  end;
  idx := 1;
  while not qrConsNovo.eof do
  begin
    stringgrid1.RowCount:=idx;
    StringGrid1.cells[0, idx] := qrConsNovo.fieldbyname('descricao').Asstring; //access field by index
    StringGrid1.cells[1, idx] := FormatFloat('00',StrToInt(qrConsNovo.fieldbyname('qtd').Asstring));//access field by name
    StringGrid1.cells[6, idx] := FormatFloat('0.00',StrToFloat(qrConsNovo.fieldbyname('precoCompra').Asstring));
    StringGrid1.cells[7, idx] := FormatFloat('0.00',StrToFloat(qrConsNovo.fieldbyname('precoVenda').Asstring));//access field by name


    qrConsNovo.next;
    idx := idx + 1;
  end;
  stringgrid1.RowCount:=idx;
end;

procedure Tbaixa.BitBtn1Click(Sender: TObject);
begin
  with qrConsNovo do
  begin
     Close;
     SQL.Clear;
     SQL.add('select descricao,precoVenda,precoCompra,');
     SQL.add('(select (case when (sum(e.creditoQtd)-sum(e.debitoQtd))>0 then sum(e.creditoQtd)-sum(e.debitoQtd) else 0 end)as qtd');
     SQL.add('from controleestoque e where p.descricao=e.produto  and e.ativo=1 and e.caixa='''+cbCaixa.Text+''') as qtd');
     SQL.add('from produto p inner join produto_caixa pc on p.id=pc.id_produto where ativo=1 and pc.caixa='''+cbCaixa.Text+''' order by p.descricao asc');
     Open;
  end;
  config;
  StringGrid1.Enabled:=true;
end;

procedure Tbaixa.btnTtClick(Sender: TObject);
var i,idx:integer;enc,inc,sob,fal,qtdAt,qtdAtTT:string;
begin
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
     enc:= StringGrid1.cells[2, i];
     if enc='' then enc:='0';
     sob:= StringGrid1.cells[3, i];
     if sob='' then sob:='0';
     fal:= StringGrid1.cells[4, i];
     if fal='' then fal:='0';
     inc:= StringGrid1.cells[5, i];
     if inc='' then inc:='0';
     qtdAt:= StringGrid1.cells[1, i];
     if qtdAt='' then qtdAt:='0';

       if(StrToInt(enc)> StrToInt(qtdAt))then
       begin
         sob:=FormatFloat('00',strtoint(enc)-strtoint(qtdAt));
         fal:='0';
       end
       else
       if(StrToInt(enc)< StrToInt(qtdAt))then
       begin
         fal:=FormatFloat('00',strtoint(qtdAt)-strtoint(enc));
         sob:='0';
       end
       else
       if(StrToInt(enc)= StrToInt(qtdAt))then
       begin
         sob:='0';
         fal:='0';
       end;
       if(enc='0')then
       begin
         sob:='0';
         fal:='0';
       end;
       StringGrid1.cells[3, i] := FormatFloat('00',strtoint(sob));
       StringGrid1.cells[4, i] := FormatFloat('00',strtoint(fal));
       if(sob='0')and(fal='0')then
       begin
           StringGrid1.cells[8, i] := FormatFloat('00',(strtoint(qtdAt)+StrToInt(inc)));
       end
       else
       begin
           StringGrid1.cells[8, i] := FormatFloat('00',(strtoint(fal)-(strtoint(sob))+StrToInt(inc)));
       end;
   // idx := idx + i;
  end;
  //stringgrid1.RowCount:=idx;
end;

procedure Tbaixa.btnClick(Sender: TObject);
 var rp,i:integer; enc,inc,sob,fal,qtdAt,qtdAtTT,pc,pv:string;
begin
  rp:=application.MessageBox('Deseja realizar a Operação?','Confirmação',4);
  if rp=6 then
  begin
    btnTt.Click;

    for i :=1 to StringGrid1.RowCount - 1 do
    begin
       sob:= StringGrid1.cells[3, i];
       if sob='' then sob:='0';
       fal:= StringGrid1.cells[4, i];
       if fal='' then fal:='0';
       inc:= StringGrid1.cells[5, i];
       if inc='' then inc:='0';
       pc:= StringGrid1.cells[6, i];
       if pc='' then pc:='0';
       pv:= StringGrid1.cells[7, i];
       if pv='' then pv:='0';
      if(StrToInt(sob)>0)then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixa.Text,
        data,'SOBRA DE ESTOQUE',
        StringGrid1.Cells[0,i],StringGrid1.Cells[3,i],'0','0',
        '0','1',idUsuario,'1', AnsiUpperCase(StringGrid1.Cells[9,i]),0,'');

      end
      else
      if(StrToInt(fal)>0)then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixa.Text,
        data,'FALTA DE ESTOQUE',
        StringGrid1.Cells[0,i],'0',StringGrid1.Cells[4,i],
        '0','0','0',idUsuario,'1',StringGrid1.Cells[9,i],0,'');

      end;

      if(StrToInt(inc)>0)then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixa.Text,
        data,'INCLUIR PRODUTO',
        StringGrid1.Cells[0,i],StringGrid1.Cells[5,i],'0',
        '0','0','1',idUsuario,'1',AnsiUpperCase(StringGrid1.Cells[9,i]),0,'');

      end;
      if(StrToFloat(pc)>0)then
      begin
        msql(qrRegistrar,'update produto set precoCompra='''+Tiravirgula(StringGrid1.Cells[6,i])+''' where descricao='''+StringGrid1.Cells[0,i]+'''',0,0);

      end;
      if(StrToFloat(pv)>0)then
      begin
        msql(qrRegistrar,'update produto set precoVenda='''+Tiravirgula(StringGrid1.Cells[7,i])+''' where descricao='''+StringGrid1.Cells[0,i]+'''',0,0);

      end;
    end;
      ShowMessage('Operação realizada com sucesso');
      BitBtn1.Click;
      btnTt.Click;
      BitBtn3.Click;
  end;
end;

procedure Tbaixa.limpar;
var i:integer;
begin
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
    StringGrid1.cells[0, i]:='';
    StringGrid1.cells[1, i]:='';
    StringGrid1.cells[2, i]:='';
    StringGrid1.cells[3, i]:='';
    StringGrid1.cells[4, i]:='';
    StringGrid1.cells[5, i]:='';
    StringGrid1.cells[6, i]:='';
    StringGrid1.cells[7, i]:='';
    StringGrid1.cells[8, i]:='';
    StringGrid1.cells[9, i]:='';
  end;
end;

procedure Tbaixa.BitBtn3Click(Sender: TObject);
var i:integer;
begin
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
    StringGrid1.cells[2, i]:='';
    StringGrid1.cells[3, i]:='';
    StringGrid1.cells[4, i]:='';
    StringGrid1.cells[5, i]:='';
    StringGrid1.cells[8, i]:='';
    StringGrid1.cells[9, i]:='';
  end;
end;

procedure Tbaixa.btnSClick(Sender: TObject);
begin
  limpar;
  CKConsProd.showModal;
end;

procedure Tbaixa.ransferncia1Click(Sender: TObject);
begin
  transferencia.data:=data;
  transferencia.idUsuario:=idUsuario;
  transferencia.showModal;
end;

procedure Tbaixa.cbCaixaSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

end.
