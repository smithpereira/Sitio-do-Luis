unit UControleCliente;

interface

uses
  DateUtils,Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, ExtCtrls, Buttons, ComCtrls,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TcontroleCliente = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Label1: TLabel;
    cbCliente: TComboBox;
    Pagamento1: TMenuItem;
    DBGrid1: TDBGrid;
    Label2: TLabel;
    Label3: TLabel;
    DBGrid2: TDBGrid;
    ttF: TLabeledEdit;
    ttP: TLabeledEdit;
    ttDeb: TLabeledEdit;
    dt1: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    dt2: TDateTimePicker;
    BitBtn1: TBitBtn;
    qrVendas: TZQuery;
    qrPgtos: TZQuery;
    dsVendas: TDataSource;
    qrCliente: TZQuery;
    DataSource1: TDataSource;
    qrTotal: TZQuery;
    Cadastro1: TMenuItem;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    AtivareDesativarClientes1: TMenuItem;
    qrMax: TZQuery;
    qrTr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbClienteSelect(Sender: TObject);
    procedure total;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Pagamento1Click(Sender: TObject);
    procedure Cadastro1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure AtivareDesativarClientes1Click(Sender: TObject);
  private
    { Private declarations }
  public
    data,idUsuario,caixa:string;
    naoPodeInserir:Boolean;
  end;

var
  controleCliente: TcontroleCliente;

implementation

uses Biblioteca, Udm, UItensVenda, UPagamentos, uManterCliente, uRelFiado,
  uRelFiado2, UPagVendas, uRelFiado3, uRelFiado4, uRelFiado5, uRelGeral,
  UAtivarDesativarClientes;

{$R *.dfm}

procedure TcontroleCliente.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcontroleCliente.FormShow(Sender: TObject);
begin
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  msql(qrCliente,'select id,nome from cliente where ativo=1 order by nome asc',0,1);
  cbCliente.Items.Clear;
  cbCliente.Items.Add('');
  with qrCliente do
  begin
    while not qrCliente.Eof do
      begin
        cbCliente.Items.Add(qrCliente.fieldbyname('nome').AsString);
        qrCliente.Next;
      end;
  end;
end;

procedure TcontroleCliente.cbClienteSelect(Sender: TObject);
begin
  if cbCliente.Text<>'' then
  begin
  //  msql(qrAcao,'select id from cliente where nome='''+cbCliente.Text+'''',0,1);
 //   idCliente:=qrAcao.fieldbyname('id').AsInteger;
    with qrVendas do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, u.login, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v inner join usuario u on u.id=v.id_usuario  left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and c.nome='''+cbCliente.Text+''' and v.ativo=1   group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.id desc');
      Open;
    end;
    with qrPgtos do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.idPg,v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario,');
      SQL.Add('sum((case when v.forma=''DINHEIRO'' then v.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when v.forma=''CCREDITO'' then v.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when v.forma=''CDEBITO'' then v.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when v.forma=''DESCONTO'' then v.valor else 0 end))as desconto,');
       SQL.Add('sum((case when v.valor > 0 then v.valor else 0 end))as total');
      SQL.Add('from pagamentos v left join cliente c on c.id=v.id_cliente ');
      SQL.Add('where v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and c.nome='''+cbCliente.Text+''' and v.ativo=1  group by v.dataCadastro,v.hora,v.caixa, v.id_usuario order by v.id desc');
      Open;
    end;
    total;
  end;
end;

procedure TcontroleCliente.total;
var ttf2,ttp2,deb:string;
begin
  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as fiado from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
   // Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');
    Sql.add('where v.ativo=1  and f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');

    Open;
  end;
  ttf2:=qrTotal.fieldbyname('fiado').AsString;
  if ttf2='' then ttf2:='0';
  ttF.Text:=FormatFloat('0.00',StrToFloat(ttf2));
  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as total from pagamentos f') ;
    Sql.add('inner join cliente c on f.id_cliente=c.id');
   // Sql.add('where f.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and c.nome='''+cbCliente.Text+'''');
    Sql.add('where  c.nome='''+cbCliente.Text+'''');

    Open;
  end;
  ttP2:=qrTotal.fieldbyname('total').AsString;
  if ttP2='' then ttP2:='0';
  ttP.Text:= FormatFloat('0.00',StrToFloat(ttP2));

  ttDeb.Text:=FormatFloat('0.00',StrToFloat(ttf2)-StrToFloat(ttp2));
end;

procedure TcontroleCliente.DBGrid1DblClick(Sender: TObject);
begin
  itensVenda.txtCV.Text:=qrVendas.fieldbyname('id').AsString;
  itensVenda.txtNome.Text:=cbCliente.Text;
  msql(itensVenda.qrC,'select * from itens_vendas where ativo=1 and id_vendas='''+qrVendas.fieldbyname('id').AsString+'''',0,1);
  itensVenda.ShowModal;
end;

procedure TcontroleCliente.Pagamento1Click(Sender: TObject);
begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''RECEBIMENTOS FIADO''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
    end
    else if naoPodeInserir = true then
  begin
    ShowMessage('Caixa já encerrado e transmitido');
  end
  else
  begin
    qrVendas.SQL.Clear;
    qrPgtos.SQL.Clear;
    qrTotal.SQL.Clear;
    ttF.Clear;
    ttP.Clear;
    ttDeb.Clear;
    pagamentos.idUsuario:=idUsuario;
    pagamentos.caixa:=caixa;
    pagamentos.data:=data;
    pagamentos.showModal;
  end;
end;

procedure TcontroleCliente.Cadastro1Click(Sender: TObject);
begin
  manterCliente.showModal;
end;

procedure TcontroleCliente.BitBtn2Click(Sender: TObject);
var d,cc,cd,ttf,deb,par,desc,liq:string; idesc,tvDin,tvCC,tvCD,tvF,tvDes:real;
begin
  with relFiado.qrRelFiado do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select r.id,r.dataCadastro,i.peso,i.produto as descricao,i.desconto * i.quantidade as desconto,i.quantidade,i.precoVenda,');
    SQL.Add('IF(i.peso > 0 ,i.peso * i.precoVenda,i.quantidade * i.precoVenda) -  IF(i.peso > 0 ,i.peso * i.desconto,i.quantidade * i.desconto)as total from vendas r inner join itens_vendas i on r.id=i.id_vendas inner join cliente c on r.id_cliente=c.id where');
    SQL.Add('r.ativo=1  and c.nome='''+cbCliente.Text+'''  order by r.id desc');
    // SQL.Add('r.ativo=1 and  r.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and r.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and c.nome='''+cbCliente.Text+'''  order by r.id desc');

    Open;
  end;

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.desconto * quantidade)as desconto from itens_vendas f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
    Sql.add('where v.ativo=1    and c.nome='''+cbCliente.Text+''' ');

   // Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''   and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  idesc:=qrTotal.fieldbyname('desconto').AsFloat;

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as fiado from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
   // Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  and f.forma=''FIADO'' and c.nome='''+cbCliente.Text+''' ');
    Sql.add('where v.ativo=1 and  f.forma=''FIADO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  tvF:=qrTotal.fieldbyname('fiado').AsFloat;

    WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as dinheiro from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
  //  Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and f.forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');
    Sql.add('where v.ativo=1  and f.forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  tvDin:=qrTotal.fieldbyname('dinheiro').AsFloat;

    WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as cd from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
    Sql.add('where v.ativo=1 and f.forma=''CDEBITO'' and c.nome='''+cbCliente.Text+''' ');
   // Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and f.forma=''CDEBITO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  tvCD:=qrTotal.fieldbyname('cd').AsFloat;

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as cC from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
    Sql.add('where v.ativo=1 and f.forma=''CCREDITO'' and c.nome='''+cbCliente.Text+''' ');
//Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''and f.forma=''CCREDITO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  tvcc:=qrTotal.fieldbyname('CC').AsFloat;

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as descc from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
    Sql.add('where v.ativo=1 and f.forma=''DESCONTO'' and c.nome='''+cbCliente.Text+''' ');
   //Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and f.forma=''DESCONTO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  tvdES:=qrTotal.fieldbyname('descc').AsFloat;

  WITH qrPgtos do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(p.valor)as dinheiro from pagamentos p') ;
    Sql.add('inner join cliente c on p.id_cliente=c.id');
    Sql.add('where p.forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');
    //Sql.add('where p.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and p.forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');

    Open;
  end;

  d:=qrPgtos.fieldbyname('dinheiro').AsString;
  if d='' then d:='0';

  WITH qrPgtos do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(p.valor)as fiado from pagamentos p') ;
    Sql.add('inner join cliente c on p.id_cliente=c.id');
    Sql.add('where p.forma=''FIADO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  ttf:=qrPgtos.fieldbyname('fiado').AsString;
  if ttf='' then ttf:='0';

  WITH qrPgtos do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(p.valor)as desconto from pagamentos p') ;
    Sql.add('inner join cliente c on p.id_cliente=c.id');
    Sql.add('where p.forma=''DESCONTO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  desc:=qrPgtos.fieldbyname('desconto').AsString;
  if desc='' then desc:='0';

  WITH qrPgtos do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(p.valor)as cc from pagamentos p') ;
    Sql.add('inner join cliente c on p.id_cliente=c.id');
    Sql.add('where p.forma=''CCREDITO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  cc:=qrPgtos.fieldbyname('cc').AsString;
  if cc='' then cc:='0';

  WITH qrPgtos do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(p.valor)as cd from pagamentos p') ;
    Sql.add('inner join cliente c on p.id_cliente=c.id');
    Sql.add('where p.forma=''CDEBITO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  cd:=qrPgtos.fieldbyname('cd').AsString;
  if cd='' then cd:='0';

  deb:=FormatFloat('0.00',tvF - (StrToFloat(d)+StrToFloat(cd)+StrToFloat(cc)));
  if deb='' then deb:='0';

   liq:=FormatFloat('0.00',tvF + idesc +tvDes);
  if liq='' then liq:='0';

  with relFiado do
  begin
     qrCliente.Caption:=cbCliente.Text;
     qrDeb.caption:=formataVl(deb);
     qrD.caption:=formataVl(d);
     qrLiq.Caption:=formataVl(liq);
     qrcc.caption:=formataVl(cc);
     qrcd.caption:=formataVl(cd);
     qrDesconto.caption:=formataVl(desc);
     qriDesc.Caption:=formataVl(FloatToStr(idesc));
     qrDesc.caption:=formataVl(FloatToStr(tvDes));
     qrTvD.caption:=formataVl(FloatToStr(tvDin));
     qrTvcc.caption:=formataVl(FloatToStr(tvCC));
     qrTvcd.caption:=formataVl(FloatToStr(tvCD));
     qrVF.caption:=formataVl(FloatToStr(tvF));
     Preview;
  end;
end;

procedure TcontroleCliente.BitBtn1Click(Sender: TObject);
begin
  if cbCliente.Text<>'' then
  begin
    with qrVendas do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, u.login, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v inner join usuario u on u.id=v.id_usuario left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
     // SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.caixa,v.id desc');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1   group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.dataCadastro,v.hora desc');


      Open;
    end;
    with qrPgtos do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.idpg,v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario,');
      SQL.Add('sum((case when v.forma=''DINHEIRO'' then v.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when v.forma=''CCREDITO'' then v.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when v.forma=''CDEBITO'' then v.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when v.forma=''DESCONTO'' then v.valor else 0 end))as desconto,');
       SQL.Add('sum((case when v.valor > 0 then v.valor else 0 end))as total');
      SQL.Add('from pagamentos v left join cliente c on c.id=v.id_cliente ');
     // SQL.Add('where v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and c.nome='''+cbCliente.Text+''' and v.ativo=1  group by v.dataCadastro,v.hora,v.caixa, v.id_usuario order by v.id desc');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1  group by v.dataCadastro,v.hora,v.caixa, v.id_usuario order by v.dataCadastro desc');

      Open;
    end;
    total;
  end;
end;

procedure TcontroleCliente.BitBtn3Click(Sender: TObject);
var din,cc,desc,cd,ttf2:string;
begin
  relFiado5.qrCliente.Caption:=cbCliente.Text;

  msql(qrMax,'select max(p.dataCadastro) as data from pagamentos p inner join cliente c on c.id=p.id_cliente  where c.nome='''+cbCliente.Text+'''',0,1);

  with relFiado5.qrRelGeral do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.id,v.dataCadastro,hora,v.caixa,v.total,v.total,');
    SQL.Add('sum(case when f.forma=''DESCONTO'' then f.valor else 0 end)as desconto,');
    SQL.Add('sum(case when f.forma=''DINHEIRO'' then f.valor else 0 end)as dinheiro,');
    SQL.Add('sum(case when f.forma=''CCREDITO'' then f.valor else 0 end)as ccredito,');
    SQL.Add('sum(case when f.forma=''CDEBITO'' then f.valor else 0 end)as cdebito,');
    SQL.Add('sum(case when f.forma=''FIADO'' then f.valor else 0 end)as fiado,');
    SQL.Add('sum(case when f.forma=''FIADO'' then f.valor else 0 end)-vp.fiado as parcial,vp.fiado as debito');
    SQL.Add('from vendas v inner join vendas_pgto vp on v.id=vp.id_venda') ;
    SQL.Add('inner join cliente c on v.id_cliente=c.id');
    SQL.Add('inner join formapgto f on v.id=f.id_vendas');
    SQL.Add('where c.nome='''+cbCliente.Text+''' and v.dataCadastro='''+convdt(qrMax.fieldbyname('data').AsString)+''' and vp.sel=0 and v.ativo=1');
    SQL.Add('group by v.id,v.dataCadastro,hora,v.caixa,v.total,v.total order by v.id desc');


    //SQL.Add('select id,nome,dataCadastro,peso,descricao,desconto,quantidade,precoVenda,total,');
    //SQL.Add('(CASE WHEN sum(parcial)=0 THEN sum(total)-sum(parcial) ELSE  sum(parcial) END) as debito ,(CASE WHEN sum(parcial)=0 THEN 0 ELSE sum(total)- sum(parcial) END) as parcial from vw_fiadoDebito');
    //SQL.Add('where nome='''+cbCliente.Text+''' and sel=0 and ativo=1 group by id,nome,dataCadastro,peso,descricao,desconto,quantidade,precoVenda order by dataCadastro desc');
    Open;
  end;
  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as fiado from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
//    Sql.add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');
    Sql.add('where v.ativo=1  and f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');


    Open;
  end;
  ttf2:=qrTotal.fieldbyname('fiado').AsString;
  if ttf2='' then ttf2:='0';
  relFiado5.ttGeral.Caption:=FormatFloat('0.00',StrToFloat(ttf2));
  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(valor)as d from pagamentos p  inner join cliente c on c.id=p.id_cliente') ;
    Sql.add('where p.ativo=1 and forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  din:=qrTotal.fieldbyname('d').AsString;
  if din='' then din:='0';
  relFiado5.dinheiro.Caption:=FormatFloat('0.00',StrToFloat(din));

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(valor)as cc from pagamentos p inner join cliente c on c.id=p.id_cliente') ;
    Sql.add('where p.ativo=1 and forma=''CCREDITO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  cc:=qrTotal.fieldbyname('cc').AsString;
  if cc='' then cc:='0';

  relFiado5.cc.Caption:=FormatFloat('0.00',StrToFloat(cc));

    WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(valor)as cd from pagamentos p  inner join cliente c on c.id=p.id_cliente') ;
    Sql.add('where p.ativo=1 and forma=''CDEBITO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  cd:=qrTotal.fieldbyname('cd').AsString;
  if cd='' then cd:='0';

  relFiado5.cd.Caption:=FormatFloat('0.00',StrToFloat(cd));

  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(valor)as desconto from pagamentos p inner join cliente c on c.id=p.id_cliente') ;
    Sql.add('where p.ativo=1 and forma=''DESCONTO'' and c.nome='''+cbCliente.Text+''' ');
    Open;
  end;

  desc:=qrTotal.fieldbyname('desconto').AsString;
  if desc='' then desc:='0';
  relFiado5.desconto.Caption:=FormatFloat('0.00',StrToFloat(desc));
  relFiado5.da.Caption:=FormatFloat('0.00',StrToFloat(ttf2)-(StrToFloat(din)+StrToFloat(cc)+StrToFloat(cd)+StrToFloat(desc)));
  relFiado5.Preview;
end;

procedure TcontroleCliente.DBGrid2DblClick(Sender: TObject);
begin
  with pagVendas.qr do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.caixa,v.hora,v.dataCadastro,vp.id_venda,i.produto,i.precoVenda,i.quantidade as qtd');
    SQL.Add('from vendas_pg vp inner join  vendas v on vp.id_venda=v.id');
    SQL.Add('inner join itens_vendas i on vp.id_venda=i.id_vendas');
    SQL.Add('where vp.id_pg='''+qrPgtos.fieldbyname('id').AsString+'''');
    Open;
  end;
  pagVendas.ShowModal;
end;

procedure TcontroleCliente.AtivareDesativarClientes1Click(Sender: TObject);
begin
  ativarDesativarClientes.showmodal;
end;

end.
