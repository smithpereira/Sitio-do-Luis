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
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbClienteSelect(Sender: TObject);
    procedure total;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Pagamento1Click(Sender: TObject);
    procedure Cadastro1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    data,idUsuario,caixa:string;
  end;

var
  controleCliente: TcontroleCliente;

implementation

uses Biblioteca, Udm, UItensVenda, UPagamentos, uManterCliente, uRelFiado;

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
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1   group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.id desc');
      Open;
    end;
    with qrPgtos do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario,');
      SQL.Add('sum((case when v.forma=''DINHEIRO'' then v.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when v.forma=''CCREDITO'' then v.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when v.forma=''CDEBITO'' then v.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when v.forma=''DESCONTO'' then v.valor else 0 end))as desconto,');
       SQL.Add('sum((case when v.valor > 0 then v.valor else 0 end))as total');
      SQL.Add('from pagamentos v left join cliente c on c.id=v.id_cliente ');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1  group by v.dataCadastro,v.hora,v.caixa, v.id_usuario order by v.id desc');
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
    Sql.add('where f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');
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
  msql(itensVenda.qrC,'select * from itens_vendas where id_vendas='''+qrVendas.fieldbyname('id').AsString+'''',0,1);
  itensVenda.ShowModal;
end;

procedure TcontroleCliente.Pagamento1Click(Sender: TObject);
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

procedure TcontroleCliente.Cadastro1Click(Sender: TObject);
begin
  manterCliente.showModal;
end;

procedure TcontroleCliente.BitBtn2Click(Sender: TObject);
var d,cc,cd,ttf,deb,par,desc,liq:string; tvDin,tvCC,tvCD,tvF,tvDes:real;
begin
  with relFiado.qrRelFiado do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select r.id,r.dataCadastro,i.peso,i.produto as descricao,i.desconto * i.quantidade as desconto,i.quantidade,i.precoVenda,');
    SQL.Add('IF(i.peso > 0 ,i.peso * i.precoVenda,i.quantidade * i.precoVenda) -  IF(i.peso > 0 ,i.peso * i.desconto,i.quantidade * i.desconto)as total from vendas r inner join itens_vendas i on r.id=i.id_vendas inner join cliente c on r.id_cliente=c.id where');
    SQL.Add('c.nome='''+cbCliente.Text+'''  order by r.id desc');
    Open;
  end;
  WITH qrTotal do
  begin
    close;
    Sql.Clear;
    Sql.Add('select sum(f.valor)as fiado from formapgto f') ;
    Sql.add('inner join vendas v on v.id=f.id_vendas');
    Sql.add('inner join cliente c on v.id_cliente=c.id');
    Sql.add('where f.forma=''FIADO'' and c.nome='''+cbCliente.Text+''' ');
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
    Sql.add('where f.forma=''DINHEIRO'' and c.nome='''+cbCliente.Text+''' ');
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
    Sql.add('where f.forma=''CDEBITO'' and c.nome='''+cbCliente.Text+''' ');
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
    Sql.add('where f.forma=''CCREDITO'' and c.nome='''+cbCliente.Text+''' ');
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
    Sql.add('where f.forma=''DESCONTO'' and c.nome='''+cbCliente.Text+''' ');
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

   liq:=FormatFloat('0.00',tvF - (StrToFloat(desc)+StrToFloat(d)+StrToFloat(cd)+StrToFloat(cc)));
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
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.caixa,v.id desc');
      Open;
    end;
    with qrPgtos do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario,');
      SQL.Add('sum((case when v.forma=''DINHEIRO'' then v.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when v.forma=''CCREDITO'' then v.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when v.forma=''CDEBITO'' then v.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when v.forma=''DESCONTO'' then v.valor else 0 end))as desconto,');
       SQL.Add('sum((case when v.valor > 0 then v.valor else 0 end))as total');
      SQL.Add('from pagamentos v left join cliente c on c.id=v.id_cliente ');
      SQL.Add('where c.nome='''+cbCliente.Text+''' and v.ativo=1  group by v.dataCadastro,v.hora,v.caixa, v.id_usuario order by v.id desc');
      Open;
    end;
    total;
  end;
end;

end.
