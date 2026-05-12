unit UAtualizarResgatarServidor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Menus, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Grids, DBGrids;

type
  TatualizaServ = class(TForm)
    pb: TProgressBar;
    lbCx: TLabel;
    lbDt: TLabel;
    lbUsu: TLabel;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrConsServ: TZQuery;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Button1: TButton;
    qrAcao: TZQuery;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    btnMD: TButton;
    qrCons: TZQuery;
    qrAcaoServ: TZQuery;
    btnV: TButton;
    TabSheet3: TTabSheet;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    qrTrans: TZQuery;
    btnRF: TButton;
    btnEC: TButton;
    Button10: TButton;
    btnEst: TButton;
    qrConsIV: TZQuery;
    Button6: TButton;
    qrEncerra: TZQuery;
    txtRecFiD: TEdit;
    txtRecFiC: TEdit;
    qrT: TZQuery;
    procedure FormShow(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure btnMDClick(Sender: TObject);
    procedure TabSheet3Show(Sender: TObject);
    procedure btnVClick(Sender: TObject);
    procedure btnRFClick(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure btnECClick(Sender: TObject);
    procedure btnEstClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
  private
    { Private declarations }
  public
     caixa,idUsuario,usuario,data2,data,dataInicial:string;
  end;

var
  atualizaServ: TatualizaServ;

implementation

uses Biblioteca, Udm, ULogin;

{$R *.dfm}

procedure TatualizaServ.FormShow(Sender: TObject);
begin
  lbCx.Caption:='Caixa: '+caixa;
  lbDt.Caption:='Data: '+data2;
  lbUsu.Caption:='Usuário: '+usuario;
end;

procedure TatualizaServ.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TatualizaServ.Button1Click(Sender: TObject);
begin
  msql(qrAcao,'delete from controleEstoque where caixa='''+caixa+'''',0,0);
  msql(qrConsServ,'select * from controleEstoque  where caixa='''+caixa+'''',0,1);
  if qrConsServ.RecordCount > 0 then
  begin
    pb.Max:= qrConsServ.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrConsServ.Eof do
     begin
       inserirControleEstoque(qrAcao,caixa,
       convdt(qrConsServ.fieldbyname('dataCadastro').AsString),qrConsServ.fieldbyname('descricao').AsString,
       qrConsServ.fieldbyname('produto').AsString,qrConsServ.fieldbyname('creditoQtd').AsString,qrConsServ.fieldbyname('debitoQtd').AsString,
       qrConsServ.fieldbyname('creditoPeso').AsString,qrConsServ.fieldbyname('debitoPeso').AsString,qrConsServ.fieldbyname('cd').AsString,idUsuario,qrConsServ.fieldbyname('ativo').AsString,qrConsServ.fieldbyname('obs').AsString, qrConsServ.fieldbyname('id_transf').AsInteger,'');
       pb.Position:= pb.Position+1;
       qrConsServ.Next;
      end;
      ShowMessage('Estoque atualizado com sucesso');
   end;
end;

procedure TatualizaServ.Button2Click(Sender: TObject);
begin
  msql(qrAcao,'delete from produto',0,0);
  msql(qrConsServ,'select * from produto',0,1);
  if qrConsServ.RecordCount > 0 then
  begin
    pb.Max:= qrConsServ.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrConsServ.Eof do
     begin
       msql(qrAcao,'insert into produto values('''+qrConsServ.fieldbyname('id').AsString+''','''+qrConsServ.fieldbyname('id_categoria').AsString+''', '''+qrConsServ.fieldbyname('descricao').AsString+''','''+qrConsServ.fieldbyname('ativo').AsString+''','''+qrConsServ.fieldbyname('vendaspor').AsString+''','''+Tiravirgula(qrConsServ.fieldbyname('precoCompra').AsString)+''','''+Tiravirgula(qrConsServ.fieldbyname('precoVenda').AsString)+''','''+qrConsServ.fieldbyname('sel').AsString+''','''+IntToStr(qrConsServ.fieldbyname('ehcombo').AsInteger)+''')',0,0);
       pb.Position:= pb.Position+1;
       qrConsServ.Next;
      end;
      ShowMessage('Produto atualizado com sucesso');
   end;
end;

procedure TatualizaServ.Button3Click(Sender: TObject);
begin

  msql(qrAcao,'delete from cliente',0,0);
  msql(qrConsServ,'select * from cliente',0,1);
  if qrConsServ.RecordCount > 0 then
  begin
    pb.Max:= qrConsServ.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrConsServ.Eof do
     begin
       msql(qrAcao,'insert into cliente values('''+qrConsServ.fieldbyname('id').AsString+''','''+qrConsServ.fieldbyname('nome').AsString+''','''+qrConsServ.fieldbyname('endereco').AsString+''','''+qrConsServ.fieldbyname('telefones').AsString+''',null,'''+qrConsServ.fieldbyname('ativo').AsString+''','''+qrConsServ.fieldbyname('func').AsString+''')',0,0);
        pb.Position:= pb.Position+1;
       qrConsServ.Next;
      end;
      ShowMessage('Cliente atualizado com sucesso');
   end;
end;

procedure TatualizaServ.Button4Click(Sender: TObject);
begin
  msql(qrAcao,'delete from categoria',0,0);
  msql(qrConsServ,'select * from categoria',0,1);
  if qrConsServ.RecordCount > 0 then
  begin
    pb.Max:= qrConsServ.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrConsServ.Eof do
     begin
       msql(qrAcao,'insert into categoria values('''+qrConsServ.fieldbyname('id').AsString+''','''+qrConsServ.fieldbyname('tipo').AsString+''','''+qrConsServ.fieldbyname('descricao').AsString+''','''+qrConsServ.fieldbyname('qtdImpressao').AsString+''','''+qrConsServ.fieldbyname('ativo').AsString+''')',0,0);
        pb.Position:= pb.Position+1;
       qrConsServ.Next;
      end;
      ShowMessage('Categoria atualizado com sucesso');
   end;
end;

procedure TatualizaServ.Button5Click(Sender: TObject);
begin
  msql(qrAcao,'delete from configBalde',0,0);
  msql(qrConsServ,'select * from configBalde',0,1);
  if qrConsServ.RecordCount > 0 then
  begin
    pb.Max:= qrConsServ.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrConsServ.Eof do
     begin
       msql(qrAcao,'insert into configBalde values('''+qrConsServ.fieldbyname('id').AsString+''','''+qrConsServ.fieldbyname('produto').AsString+''','''+qrConsServ.fieldbyname('descricao').AsString+''','''+qrConsServ.fieldbyname('quantidade').AsString+''','''+qrConsServ.fieldbyname('ativo').AsString+''')',0,0);
        pb.Position:= pb.Position+1;
       qrConsServ.Next;
      end;
      ShowMessage('Configruação de Balde atualizado com sucesso');
   end;
end;

procedure TatualizaServ.btnMDClick(Sender: TObject);
var valor,credito,debito,cd:string;
label x;
begin
  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''MOVIMENTO DIVERSOS''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados do movimento diversos para o servidor nesta data: '+data2);
    goto x;
  end;

        with qrAcao do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into atualiza_serv values(null,'''+data+''','''+TimeToStr(now)+''',');
            SQL.Add(''''+usuario+''','''+caixa+''',''MOVIMENTO DIVERSOS'')');
            ExecSQL;
          end;

  msql(qrCons,'select * from mov where caixa='''+caixa+''' and dataCadastro='''+data+''' and categoria <> ''SALDO ANTERIOR'' ',0,1);
  if qrCons.RecordCount > 0 then
  begin
    pb.Max:= qrCons.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrCons.Eof do
     begin
       if qrCons.FieldByName('cd').AsString = 'C' then
       begin
         credito := qrCons.FieldByName('credito').AsString;
         cd:='1';
       end
       else
       if qrCons.FieldByName('cd').AsString = 'D' then
       begin
         debito := qrCons.FieldByName('debito').AsString;
         cd:='0';
       end;

       if qrCons.FieldByName('categoria').AsString='PGTO FUNCIONARIOS' then
        begin
          with qrAcaoServ do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into controleFuncionario values(null,'''+qrCons.FieldByName('id').AsString+''','''+data+''','''+TimeToStr(now)+''',');
            SQL.Add(''''+cd+''','''+qrCons.FieldByName('funcionario').AsString+''','''+tiravirgula(qrCons.FieldByName('credito').AsString)+''','''+tiravirgula(qrCons.FieldByName('debito').AsString)+''',''1'','''+idUsuario+''')');
            ExecSQL;
          end;
        end;
        with qrAcaoServ do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add(''''+qrCons.FieldByName('cd').AsString+''',''MD'','''+RemoveAcento(trim(qrCons.FieldByName('descricao').AsString))+''','''+tiravirgula(qrCons.FieldByName('credito').AsString)+''','''+tiravirgula(qrCons.FieldByName('debito').AsString)+''',''1'','''+idUsuario+''',');
          SQL.Add(''''+qrCons.FieldByName('categoria').AsString+''',''MOV.DIVERSOS'',''0'','''+qrCons.FieldByName('evento').AsString+''','''+qrCons.FieldByName('funcionario').AsString+''', null, null)');
          ExecSQL;
        end;
       pb.Position:= pb.Position+1;
       qrCons.Next;
      end;
      ShowMessage('Movimento Diversos transmitido com sucesso');
   end
   else
   begin
      ShowMessage('Não existe Movimento Diversos');
   end;
   x:
end;

procedure TatualizaServ.TabSheet3Show(Sender: TObject);
begin
  msql(qrTrans,'select * from atualiza_serv where caixa='''+caixa+''' order by dtCad desc',0,1);
end;

{procedure TatualizaServ.btnVClick(Sender: TObject);
var 
  maxIdVendas: Integer;  
  idCliente: String;
  idVendaAtual: Integer;  // Variável para armazenar o id da venda atual
  label x;
begin
  // Verificar se já foi transmitido os dados de Vendas nesta data
  msql(qrCons, 'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''VENDAS''', 0, 1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados de Vendas para o servidor nesta data: '+data2);
    goto x;
  end;

  // Consultar o maior id de vendas já existente
  msql(qrConsServ, 'select max(id) as max_id from vendas', 0, 1);

  if qrConsServ.RecordCount > 0 then
  begin
    maxIdVendas := qrConsServ.FieldByName('max_id').AsInteger;
  end
  else
  begin
    maxIdVendas := 0;
  end;

  // Consultar os dados das vendas e seus itens
  with qrCons do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select p.produto, p.situacao, p.horaBaixa, p.numero, vp.fiado, vp.id_pgto, vp.vlPago, fp.forma,' );
    SQL.Add('fp.valor, v.mesa, v.nome_mesa, v.id_cliente as idCliente, iv.caixa, iv.id_vendas, iv.produto as produtoItem, iv.quantidade, iv.peso, iv.precoCompra, iv.precoVenda,' );
    SQL.Add('v.motivo, v.total, v.ativo, v.pg, v.valorPago, v.evento, v.tevedesconto, iv.desconto, iv.ativo, iv.hora from itens_vendas iv ' );
    SQL.Add('inner join vendas v on iv.id_vendas = v.id ' );
    SQL.Add('inner join formapgto fp on fp.id_vendas = v.id ' );
    SQL.Add('left join vendas_pgto vp on vp.id_venda = v.id ' );
    SQL.Add('left join porcoes p on p.cv = v.id ' );
    SQL.Add('where v.caixa = ''' + caixa + ''' and v.dataCadastro = ''' + data + '''');
    Open;
  end;

  // Se houver vendas, processar os dados
  if qrCons.RecordCount > 0 then
  begin
    pb.Max := qrCons.RecordCount;
    pb.Min := 0;
    pb.Position := 0;

    while not qrCons.Eof do
    begin
      // Recuperar o ID do cliente
      if qrCons.FieldByName('idCliente').AsString = '' then
        idCliente := '0'
      else
        idCliente := qrCons.FieldByName('idCliente').AsString;

      maxIdVendas := maxIdVendas + 1;

      // Inserir os dados da venda - Somente uma vez para cada venda
      with qrAcaoServ do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas(id,caixa,dataCadastro,hora,id_usuario,id_cliente,mesa,nome_mesa,total,ativo,motivo,tevedesconto,pg,valorPago,evento) values ('''+IntToStr(maxIdVendas)+''','''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''','''+idCliente+''','''+IntToStr(qrCons.FieldByName('mesa').AsInteger)+''','''+qrCons.FieldByName('nome_mesa').AsString+''',');
        SQL.Add(''''+Tiravirgula(qrCons.FieldByName('total').AsString)+''','''+qrCons.FieldByName('ativo').AsString+''',');
        SQL.Add(''''+qrCons.FieldByName('motivo').AsString+''','''+ qrCons.FieldByName('tevedesconto').AsString+''',');
        SQL.Add(''''+qrCons.FieldByName('pg').AsString+''','''+qrCons.FieldByName('valorPago').AsString+''','''+qrCons.FieldByName('evento').AsString+''')');
        ExecSQL;
      end;

      // Agora insere os itens relacionados à venda
      while (qrCons.FieldByName('id_vendas').AsInteger = maxIdVendas) do
      begin
        with qrAcaoServ do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into itens_vendas (caixa, id_vendas, produto, quantidade, peso, precoCompra, precoVenda, desconto, ativo, hora) values (');
          SQL.Add('''' + caixa + ''', ''' + IntToStr(maxIdVendas) + ''', ''' + qrCons.FieldByName('produtoItem').AsString + ''', ''' );
          SQL.Add('''' + qrCons.FieldByName('quantidade').AsString + ''', ''' + Tiravirgula(qrCons.FieldByName('peso').AsString) + ''', ''' );
          SQL.Add('''' + Tiravirgula(qrCons.FieldByName('precoCompra').AsString) + ''', ''' + Tiravirgula(qrCons.FieldByName('precoVenda').AsString) + ''', ''' );
          SQL.Add('''' + Tiravirgula(qrCons.FieldByName('desconto').AsString) + ''', ''1'', ''' + TimeToStr(now) + ''')');
          ExecSQL;
        end;

        // Inserir forma de pagamento
        msql(qrAcaoServ, 'insert into formapgto (id_vendas, caixa, forma, valor) values (''' + IntToStr(maxIdVendas) + ''', ''' + caixa + ''',''' + qrCons.FieldByName('forma').AsString + ''',''' + Tiravirgula(qrCons.FieldByName('valor').AsString) + ''')', 0, 0);

        // Inserir fiado, se existir
        if qrCons.FieldByName('fiado').AsString <> '' then
        begin
          with qrAcaoServ do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into vendas_pgto (caixa, id_venda, id_pgto, fiado, vlPago, dataPgto) values (');
            SQL.Add('''' + caixa + ''', ''' + IntToStr(maxIdVendas) + ''', ''' + IntToStr(qrCons.FieldByName('id_pgto').AsInteger) + ''', ''' );
            SQL.Add('''' + Tiravirgula(qrCons.FieldByName('fiado').AsString) + ''',''' + Tiravirgula(qrCons.FieldByName('vlPago').AsString) + ''', ''' + data + ''')');
            ExecSQL;
          end;
        end;

        // Inserir porções, se existir
        if qrCons.FieldByName('numero').AsString <> '' then
        begin
          with qrAcaoServ do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into porcoes (data, hora, caixa, numero, id_venda, produto, situacao, horaBaixa) values (');
            SQL.Add('''' + data + ''', ''' + TimeToStr(now) + ''', ''' + caixa + ''',''' + IntToStr(qrCons.FieldByName('numero').AsInteger) + ''', ''' );
            SQL.Add('''' + IntToStr(maxIdVendas) + ''',''' + qrCons.FieldByName('produto').AsString + ''',''' + qrCons.FieldByName('situacao').AsString + ''', ''' + qrCons.FieldByName('horaBaixa').AsString + ''')');
            ExecSQL;
          end;
        end;

        // Avançar para o próximo item de venda
        qrCons.Next;
      end;

      // Avançar para a próxima venda
      pb.Position := pb.Position + 1;
      qrCons.Next;
    end;

    // Registrar que as vendas foram transmitidas
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into atualiza_serv values(null,''' + data + ''',''' + TimeToStr(now) + ''',' );
      SQL.Add('''' + usuario + ''',''' + caixa + ''',''VENDAS'')');
      ExecSQL;
    end;

    ShowMessage('Vendas transmitidas com sucesso');
  end;

  x:
end;
}

procedure TatualizaServ.btnVClick(Sender: TObject);
var 
  maxIdVendas: Integer;  
  idCliente: String;
  idVendaAtual: Integer;
  label x;
begin
  // Verificar se os dados já foram transmitidos
  msql(qrCons, 'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''VENDAS''', 0, 1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados de Vendas para o servidor nesta data: '+data2);
    goto x;
  end;

      with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into atualiza_serv values(null,''' + data + ''',''' + TimeToStr(now) + ''',' );
      SQL.Add('''' + usuario + ''',''' + caixa + ''',''VENDAS'')');
      ExecSQL;
    end;



  // Consultar o maior id de vendas já existente
  msql(qrConsServ, 'select max(id) as max_id from vendas', 0, 1);
  if qrConsServ.RecordCount > 0 then
  begin
    maxIdVendas := qrConsServ.FieldByName('max_id').AsInteger;
  end
  else
  begin
    maxIdVendas := 0;
  end;

  with qrCons do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from vendas v ' );
    SQL.Add('where v.caixa = ''' + caixa + ''' and v.dataCadastro = ''' + data + '''');
    Open;
  end;

  // Se houver vendas, processar os dados
  if qrCons.RecordCount > 0 then
  begin
    pb.Max := qrCons.RecordCount;
    pb.Min := 0;
    pb.Position := 0;

    while not qrCons.Eof do
    begin
      // Recuperar o ID do cliente
      idCliente := qrCons.FieldByName('id_cliente').AsString;
      if idCliente = '' then
        idCliente := '0';

      maxIdVendas := maxIdVendas + 1;

      // Inserir os dados da venda - Somente uma vez para cada venda
      with qrAcaoServ do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas(id,caixa,dataCadastro,hora,id_usuario,id_cliente,mesa,nome_mesa,total,ativo,motivo,tevedesconto,pg,valorPago,evento) values ('''+IntToStr(maxIdVendas)+''','''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''','''+idCliente+''','''+IntToStr(qrCons.FieldByName('mesa').AsInteger)+''','''+qrCons.FieldByName('nome_mesa').AsString+''',');
        SQL.Add(''''+Tiravirgula(qrCons.FieldByName('total').AsString)+''','''+qrCons.FieldByName('ativo').AsString+''',');
        SQL.Add(''''+qrCons.FieldByName('motivo').AsString+''','''+ qrCons.FieldByName('tevedesconto').AsString+''',');
        SQL.Add(''''+qrCons.FieldByName('pg').AsString+''','''+qrCons.FieldByName('valorPago').AsString+''','''+qrCons.FieldByName('evento').AsString+''')');
        ExecSQL;
      end;


      msql(qrConsIV,'select * from itens_vendas where id_vendas = '''+qrCons.FieldByName('id').AsString+'''',0,1);
      while not qrConsIV.Eof do
      begin
          with qrAcaoServ do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into itens_vendas (caixa, id_vendas, produto, quantidade, peso, precoCompra, precoVenda, desconto, ativo, hora) values (' );
            SQL.Add('''' + caixa + ''', ''' + IntToStr(maxIdVendas) + ''', ''' + qrConsIV.FieldByName('produto').AsString + ''', ' );
            SQL.Add('''' + qrConsIV.FieldByName('quantidade').AsString + ''', ''' + Tiravirgula(qrConsIV.FieldByName('peso').AsString) + ''', ' );
            SQL.Add('''' + Tiravirgula(qrConsIV.FieldByName('precoCompra').AsString) + ''', ''' + Tiravirgula(qrConsIV.FieldByName('precoVenda').AsString) + ''', ' );
            SQL.Add('''' + Tiravirgula(qrConsIV.FieldByName('desconto').AsString) + ''', ''1'', ''' + TimeToStr(now) + ''')');
            ExecSQL;
          end;
        qrConsIV.Next;
      end;


      msql(qrConsIV,'select * from formapgto where id_vendas = '''+qrCons.FieldByName('id').AsString+'''',0,1);
      while not qrConsIV.Eof do
      begin
        msql(qrAcaoServ, 'insert into formapgto (id_vendas, caixa, forma, valor) values (''' + IntToStr(maxIdVendas) + ''', ''' + caixa + ''',''' + qrConsIV.FieldByName('forma').AsString + ''',''' + Tiravirgula(qrConsIV.FieldByName('valor').AsString) + ''')', 0, 0);
        qrConsIV.Next;
      end;

      msql(qrConsIV,'select * from vendas_pgto where id_venda = '''+qrCons.FieldByName('id').AsString+'''',0,1);
      while not qrConsIV.Eof do
      begin
        with qrAcaoServ do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into vendas_pgto (caixa, id_venda, id_pgto, fiado, vlPago, dataPgto) values (' );
          SQL.Add('''' + caixa + ''', ''' + IntToStr(maxIdVendas) + ''', ''' + IntToStr(qrConsIV.FieldByName('id_pgto').AsInteger) + ''', ' );
          SQL.Add('''' + Tiravirgula(qrConsIV.FieldByName('fiado').AsString) + ''',''' + Tiravirgula(qrConsIV.FieldByName('vlPago').AsString) + ''', ''' + data + ''')');
          ExecSQL;
        end;
        qrConsIV.Next;
      end;

      msql(qrConsIV,'select * from porcoes where cv = '''+qrCons.FieldByName('id').AsString+'''',0,1);
      while not qrConsIV.Eof do
      begin
          with qrAcaoServ do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into porcoes (dataCadastro, hora, caixa, numero, cv, produto, situacao, horaBaixa) values (' );
            SQL.Add('''' + data + ''', ''' + TimeToStr(now) + ''', ''' + caixa + ''',''' + IntToStr(qrConsIV.FieldByName('numero').AsInteger) + ''', ' );
            SQL.Add('''' + IntToStr(maxIdVendas) + ''',''' + qrConsIV.FieldByName('produto').AsString + ''',''' + qrConsIV.FieldByName('situacao').AsString + ''', now())');
            ExecSQL;
          end;
        qrConsIV.Next;
      end;

    pb.Position := pb.Position + 1;
    qrCons.Next;
    end;

    ShowMessage('Vendas transmitidas com sucesso!');


  end
   else
   begin
      ShowMessage('Não existe Vendas');
   end;
  x:
end;





procedure TatualizaServ.btnRFClick(Sender: TObject);
var valor,credito,debito,cd:string;
label x;
begin
  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''RECEBIMENTOS FIADO''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados de Recebimentos de fiado para o servidor nesta data: '+data2);
    goto x;
  end;

        with qrAcao do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into atualiza_serv values(null,'''+data+''','''+TimeToStr(now)+''',');
            SQL.Add(''''+usuario+''','''+caixa+''',''RECEBIMENTOS FIADO'')');
            ExecSQL;
          end;

  msql(qrCons,'select * from pagamentos where caixa='''+caixa+''' and dataCadastro='''+data+'''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    pb.Max:= qrCons.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrCons.Eof do
     begin
        with qrAcaoServ do
        begin
          Close;
          SQL.Clear;
          SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.add(''''+IntToStr(qrCons.fieldbyname('id_cliente').AsInteger)+''','''+idUsuario+''','''+qrCons.fieldbyname('forma').AsString+''','''+Tiravirgula(qrCons.fieldbyname('valor').AsString)+''','''+qrCons.fieldbyname('ativo').AsString+''','''+IntToStr(qrCons.fieldbyname('idPg').AsInteger)+''')');
          ExecSQL;
        end;
       pb.Position:= pb.Position+1;
       qrCons.Next;
      end;

      ShowMessage('Recebimentos de fiado transmitido com sucesso');
   end
   else
   begin
      ShowMessage('Não existe recebimentos de fiado');
   end;
   x:
end;

procedure TatualizaServ.Button10Click(Sender: TObject);
begin
  btnMD.OnClick(Sender);
  btnV.OnClick(Sender);
  btnRF.OnClick(Sender);
  btnEC.OnClick(Sender);
  btnEst.OnClick(Sender);
end;

procedure TatualizaServ.btnECClick(Sender: TObject);
label x;
begin
  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''MOVIMENTO DIVERSOS''',0,1);
  if qrCons.RecordCount = 0 then
  begin
    ShowMessage('Não foi transmitido os dados do movimento diversos para o servidor nesta data: '+data2);
    goto x;
  end;

  msql(qrCons, 'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''VENDAS''', 0, 1);
  if qrCons.RecordCount = 0 then
  begin
    ShowMessage('Não foi transmitido os dados de Vendas para o servidor nesta data: '+data2);
    goto x;
  end;

  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''RECEBIMENTOS FIADO''',0,1);
  if qrCons.RecordCount = 0 then
  begin
    ShowMessage('Não foi transmitido os dados de Recebimentos de fiado para o servidor nesta data: '+data2);
    goto x;
  end;

  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''ESTOQUE''',0,1);
  if qrCons.RecordCount = 0 then
  begin
    ShowMessage('Não foi transmitido os dados de Estoque para o servidor nesta data: '+data2);
    goto x;
  end;
  

  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''ENCERRA CAIXA''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados de Encerra caixa para o servidor nesta data: '+data2);
    goto x;
  end;

  msql(qrConsServ,'select * from encerra_caixa where caixa='''+caixa+''' and dtCad='''+data+'''',0,1);
  if qrConsServ.RecordCount = 0 then
  begin
    with qrAcaoServ do
    begin
      Close;
      SQL.Clear;
      SQl.Add('insert into encerra_caixa values(null,'''+data+''','''+TimeToStr(now)+''',');
      SQL.add('''ENCERRADO PELA TRANSMISSÃO'','''+usuario+''','''+caixa+''',''ENCERRADO'')');
      ExecSQL;
    end;
  end;
  msql(qrCons,'select * from encerra_caixa where caixa='''+caixa+''' and dtCad='''+data+'''',0,1);
  if qrCons.RecordCount = 0 then
  begin
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQl.Add('insert into encerra_caixa values(null,'''+data+''','''+TimeToStr(now)+''',');
      SQL.add('''ENCERRADO PELA TRANSMISSÃO'','''+usuario+''','''+caixa+''',''ENCERRADO'')');
      ExecSQL;
    end;
  end;

  with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into atualiza_serv values(null,'''+data+''','''+TimeToStr(now)+''',');
      SQL.Add(''''+usuario+''','''+caixa+''',''ENCERRA CAIXA'')');
      ExecSQL;
    end;

    msql(qrCons,'select * from encerra_caixa where dtCad = '''+data+''' and caixa='''+caixa+'''',0,1);
    if qrCons.RecordCount > 0 then
    begin
      msql(qrAcao,'update encerra_caixa set status = ''ENCERRADO'' where id = '''+qrCons.fieldbyname('id').AsString+'''',0,0);

    end
    else
    begin
      msql(qrAcao,'insert into encerra_caixa values(null,'''+data+''',now(),null,'''+usuario+''','''+caixa+''',''ENCERRADO'')',0,0);


    end;
                ShowMessage('Caixa encerrado e transmitido com sucesso');
     Application.Terminate;


   x:

end;

procedure TatualizaServ.btnEstClick(Sender: TObject);
label x;
begin
  msql(qrCons,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''ESTOQUE''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    ShowMessage('Já foi transmitido os dados de Estoque para o servidor nesta data: '+data2);
    goto x;
  end;

       with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into atualiza_serv values(null,'''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+usuario+''','''+caixa+''',''ESTOQUE'')');
        ExecSQL;
      end;

  msql(qrCons,'select * from controleEstoque  where caixa='''+caixa+''' and dataCadastro='''+data+'''',0,1);
  if qrCons.RecordCount > 0 then
  begin
    pb.Max:= qrCons.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
     while not qrCons.Eof do
     begin
       inserirControleEstoque(qrAcaoServ,caixa,
       data,qrCons.fieldbyname('descricao').AsString,
       qrCons.fieldbyname('produto').AsString,qrCons.fieldbyname('creditoQtd').AsString,qrCons.fieldbyname('debitoQtd').AsString,
       qrCons.fieldbyname('creditoPeso').AsString,qrCons.fieldbyname('debitoPeso').AsString,qrCons.fieldbyname('cd').AsString,idUsuario,qrCons.fieldbyname('ativo').AsString,qrCons.fieldbyname('obs').AsString, qrCons.fieldbyname('id_transf').AsInteger,'');
       pb.Position:= pb.Position+1;
       qrCons.Next;
      end;
  end;

     ShowMessage('Estoque transmitido com sucesso');
      x:
end;


procedure TatualizaServ.Button6Click(Sender: TObject);
var rp:integer; saldo,recf,din,trC,tic,ttcc,ttcd,movc,trac,trad,movd,recFiadoDin,recFiaCC,recFiaCD,saldoAnterior,trd:string;
begin
  rp:=application.MessageBox('Deseja excluir as vendas?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrAcao,'delete from vendas where caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from formapgto where caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from vendas_pgto where caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from porcoes where caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from pagamentos where caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from mov where caixa='''+caixa+'''',0,0);

       //saldo Anterior
   msql(qrEncerra,'select sum(f.valor)as tic from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro<'''+data+''' and v.ativo=1 and f.caixa='''+caixa+''' and f.forma=''DINHEIRO''',0,1);
   tic:=qrEncerra.fieldbyname('tic').AsString;
   if tic = '' then tic:='0';

   msql(qrEncerra,'select sum(f.valor)as ttcc from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro<'''+data+''' and v.caixa='''+caixa+''' and v.ativo=1 and f.forma=''CCREDITO''',0,1);
   ttcc:=qrEncerra.fieldbyname('ttcc').AsString;
   if ttcc = '' then ttcc:='0';

   msql(qrEncerra,'select sum(f.valor)as ttcd from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro<'''+data+''' and v.caixa='''+caixa+''' and v.ativo=1 and f.forma=''CDEBITO''',0,1);
   ttcd:=qrEncerra.fieldbyname('ttcd').AsString;
   if ttcd = '' then ttcd:='0';


   msql(qrEncerra,'select sum(credito)as movc from mov where dataCadastro<'''+data+''' and ativo=1 and cd=''C'' and caixa='''+caixa+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''',0,1);
   movc:=qrEncerra.fieldbyname('movc').AsString;
   if movc = '' then movc:='0';

   msql(qrEncerra,'select sum(m.credito)as trac from mov m  where m.dataCadastro<'''+data+''' and m.ativo=1 and m.caixa='''+caixa+''' and m.cd=''C''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trac:=qrEncerra.fieldbyname('trac').AsString;
   if trac = '' then trac:='0';

   msql(qrEncerra,'select sum(m.debito)as trad from mov m  where m.dataCadastro<'''+data+''' and m.ativo=1 and  m.caixa='''+caixa+''' and m.cd=''D''   and m.categoria=''TRANSF.RECURSOS''',0,1);
   trad:=qrEncerra.fieldbyname('trad').AsString;
   if trad = '' then trad:='0';

   msql(qrEncerra,'select sum(debito)as movd from mov where dataCadastro<'''+data+''' and cd=''D'' and caixa='''+caixa+''' and mov=''MD'' and ativo=1 and categoria<>''TRANSF.RECURSOS''',0,1);
   movd:=qrEncerra.fieldbyname('movd').AsString;
   if movd = '' then movd:='0';

   msql(qrEncerra,'select sum(VALOR)as recFiadoDin from pagamentos where  forma=''DINHEIRO'' AND dataCadastro<'''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recFiadoDin:=qrEncerra.fieldbyname('recFiadoDin').AsString;
   if recFiadoDin =''  then recFiadoDin:='0';

   msql(qrEncerra,'select sum(VALOR)as recFiaCC from pagamentos where  forma=''CCREDITO'' AND dataCadastro<'''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recFiaCC:=qrEncerra.fieldbyname('recFiaCC').AsString;
   if recFiaCC =''  then recFiaCC:='0';

   msql(qrEncerra,'select sum(VALOR)as recFiaCD from pagamentos where  forma=''CDEBITO'' AND dataCadastro<'''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recFiaCD:=qrEncerra.fieldbyname('recFiaCD').AsString;
   if recFiaCD =''  then recFiaCD:='0';

   saldoAnterior:=FormatFloat('0.00',(StrToFloat(tic)+StrToFloat(movc)+StrToFloat(trac)+StrToFloat(recFiadoDin))-(StrToFloat(movd)+StrToFloat(trad)));

   if saldoAnterior ='' then saldoAnterior:='0';




    msql(qrEncerra,'select sum(VALOR)as F1 from pagamentos where  forma=''DINHEIRO'' AND dataCadastro='''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recf:=qrEncerra.fieldbyname('f1').AsString;
   if recf = '' then recf:='0';

   msql(qrEncerra,'select sum(m.credito)as trC from  mov m where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''C''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trC:=qrEncerra.fieldbyname('trC').AsString;
   if trC = '' then trC:='0';

   msql(qrEncerra,'select sum(f.valor)as din from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and f.caixa='''+caixa+''' and v.ativo=1 and f.forma=''DINHEIRO''',0,1);
   din:=qrEncerra.fieldbyname('din').AsString;
   if din = '' then din:='0';

   msql(qrEncerra,'select sum(m.credito)as movc from mov m  where m.dataCadastro='''+data+''' and m.ativo=1 and m.caixa='''+caixa+''' and m.cd=''C''   and m.categoria<>''TRANSF.RECURSOS''',0,1);
   movc:=qrEncerra.fieldbyname('movc').AsString;
   if movc = '' then movc:='0';

      msql(qrEncerra,'select sum(m.debito)as movd from mov m where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''D''   and m.categoria<>''TRANSF.RECURSOS''',0,1);
   movd:=qrEncerra.fieldbyname('movd').AsString;
   if movd = '' then movd:='0';

      msql(qrEncerra,'select sum(m.debito)as trD from  mov m  where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''D''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trD:=qrEncerra.fieldbyname('trD').AsString;
   if trD = '' then trD:='0';

   saldo:=FormatFloat('0.00',(StrToFloat(recf)+StrToFloat(trC)+StrToFloat(din)+StrToFloat(movc)+StrToFloat(saldoAnterior))-(strToFloat(movd)+ StrToFloat(trD)));

    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
      SQL.Add('''C'',''MD'',''SALDO ANTERIOR'','''+Tiravirgula(saldo)+''',''0'',''1'','''+idUsuario+''',');
      SQL.Add('''SALDO ANTERIOR'',''MOV.DIVERSOS'',''0'',''0'',null, null, null)');
      ExecSQL;
    end;
    ShowMessage('Operação realizada com sucesso');
  end;

end;

end.
