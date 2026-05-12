unit UTransferencia;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ZConnection, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  StdCtrls, Grids, DBGrids, Menus, ExtCtrls, Buttons;

type
  Ttransferencia = class(TForm)
    Button1: TButton;
    qrConsVelho: TZQuery;
    qrConsNovo: TZQuery;
    StringGrid1: TStringGrid;
    txtProduto: TLabeledEdit;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    cbCaixaDe: TComboBox;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    btn: TBitBtn;
    qrRegistrar: TZQuery;
    BitBtn3: TBitBtn;
    btnS: TBitBtn;
    Label2: TLabel;
    cbCaixaPara: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Fechar1Click(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure config;
    procedure BitBtn1Click(Sender: TObject);
    procedure btnClick(Sender: TObject);
    procedure limpar;
    procedure BitBtn3Click(Sender: TObject);
    procedure btnSClick(Sender: TObject);
    procedure cbCaixaDeSelect(Sender: TObject);
  private
    { Private declarations }
  public
    data,idUsuario:string;
  end;

var
  transferencia: Ttransferencia;

implementation

uses Biblioteca, Udm, UCkConsultaProdutos;

{$R *.dfm}

procedure Ttransferencia.Button1Click(Sender: TObject);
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

procedure Ttransferencia.StringGrid1KeyPress(Sender: TObject; var Key: Char);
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

procedure Ttransferencia.StringGrid1SelectCell(Sender: TObject; ACol,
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

procedure Ttransferencia.FormShow(Sender: TObject);
begin
  StringGrid1.Enabled:=false;
end;
procedure Ttransferencia.Fechar1Click(Sender: TObject);
begin
  limpar;
  close;
end;

procedure Ttransferencia.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    with qrConsNovo do
    begin
       Close;
       SQL.Clear;
       SQL.add('select descricao,precoVenda,precoCompra,');
       SQL.add('(select (case when (sum(e.creditoQtd)-sum(e.debitoQtd))>0 then sum(e.creditoQtd)-sum(e.debitoQtd) else 0 end)as qtd');
       SQL.add('from controleestoque e where p.descricao=e.produto and e.ativo=1 and e.caixa='''+cbCaixaDe.Text+''' and p.descricao like '''+txtProduto.Text+'%'') as qtd');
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
       SQL.add('from controleestoque e where p.descricao=e.produto and e.ativo=1 and e.caixa='''+cbCaixaDe.Text+''') as qtd');
       SQL.add('from produto p where ativo=1  and sel=1 order by p.descricao asc');
       Open;
    end;config;
    StringGrid1.Enabled:=true;
  end;
end;

procedure Ttransferencia.config;
var i,idx,q:integer;
begin
  with stringgrid1 do
  begin
   Cells[0,0] := 'Produtos';
   Cells[1,0] := 'QTD Atual';
   Cells[2,0] := 'Quantidade';

   ColWidths[0] := 220;
   ColWidths[1] := 100;
   ColWidths[2] := 100;

  // FixedRows:=1;
  end;
  idx := 1;
  while not qrConsNovo.eof do
  begin
    stringgrid1.RowCount:=idx;
    StringGrid1.cells[0, idx] := qrConsNovo.fieldbyname('descricao').Asstring; //access field by index
    StringGrid1.cells[1, idx] := FormatFloat('00',StrToInt(qrConsNovo.fieldbyname('qtd').Asstring));//access field by name

    qrConsNovo.next;
    idx := idx + 1;
  end;
  stringgrid1.RowCount:=idx;
end;

procedure Ttransferencia.BitBtn1Click(Sender: TObject);
begin

  with qrConsNovo do
  begin
    Close;
    SQL.Clear;
     SQL.add('select descricao,precoVenda,precoCompra,');
     SQL.add('(select (case when (sum(e.creditoQtd)-sum(e.debitoQtd))>0 then sum(e.creditoQtd)-sum(e.debitoQtd) else 0 end)as qtd');
     SQL.add('from controleestoque e where p.descricao=e.produto and e.ativo=1 and e.caixa='''+cbCaixaDe.Text+''') as qtd');
     SQL.add('from produto p where ativo=1  and sel=1 order by p.descricao asc');


     Open;
  end;
  config;
  StringGrid1.Enabled:=true;
end;

procedure Ttransferencia.btnClick(Sender: TObject);
 var rp,i:integer; enc,inc,sob,fal,qtdAt,qtdAtTT,pc,pv:string;
begin
  rp:=application.MessageBox('Deseja realizar a Operação?','Confirmação',4);
  if rp=6 then
  begin
  //  btnTt.Click;

    for i :=1 to StringGrid1.RowCount - 1 do
    begin
       sob:= StringGrid1.cells[2, i];
       if sob='' then sob:='0';

      if(StrToInt(sob)>0)then
      begin
             inserirControleEstoque(qrRegistrar,cbCaixaPara.Text,
        data,'TRANSFERENCIA',
        StringGrid1.cells[0, i],sob,'0',
        '0','0','1',idUsuario,'1','',0,'');

  

        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,'TRANSFERENCIA',
        StringGrid1.cells[0, i],'0',sob,
        '0','0','0',idUsuario,'1','',0,'');

        msql(qrConsVelho,'select max(id)as id from controleEstoque where descricao=''TRANSFERENCIA''',0,1);

        msql(qrRegistrar,'insert into transfProduto values(null,'''+qrConsVelho.Fieldbyname('id').AsString+''','''+data+''','''+cbCaixaDe.Text+''','''+cbCaixaPara.Text+''','''+StringGrid1.cells[0, i]+''','''+StringGrid1.cells[2, i]+''','''+TimeToStr(now)+''','''+idUsuario+''')',0,0);
      end;

      end;
      ShowMessage('Operação realizada com sucesso');
      BitBtn3.Click;
      BitBtn1.Click;
  end;
end;

procedure Ttransferencia.limpar;
var i:integer;
begin
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
    StringGrid1.cells[2, i]:='';
  end;
end;

procedure Ttransferencia.BitBtn3Click(Sender: TObject);
var i:integer;
begin
  for i :=1 to StringGrid1.RowCount - 1 do
  begin
    StringGrid1.cells[2, i]:='';
  end;
end;

procedure Ttransferencia.btnSClick(Sender: TObject);
begin
  limpar;
  CKConsProd.showModal;
end;

procedure Ttransferencia.cbCaixaDeSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

end.
