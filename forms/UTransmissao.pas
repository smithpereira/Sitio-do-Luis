unit UTransmissao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, StdCtrls,
  ZConnection, Menus, ComCtrls, IdBaseComponent, IdComponent, IdRawBase,
  IdRawClient, IdIcmpClient,ShellApi;

type
  Ttransmissao = class(TForm)
    btnTrans: TButton;
    qrConsultar: TZQuery;
    qrCadastrar: TZQuery;
    txtData: TEdit;
    Label1: TLabel;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    pb: TProgressBar;
    btnDesfazer: TButton;
    Button4: TButton;
    qrTrans: TZQuery;
    qrCadastrar2: TZQuery;
    qrConsultar2: TZQuery;
    procedure btnDesfazerClick(Sender: TObject);
    procedure btnTransClick(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
     usuario:integer;
  end;

var
  transmissao: Ttransmissao;

implementation

uses Biblioteca, udm;

{$R *.dfm}

procedure Ttransmissao.btnDesfazerClick(Sender: TObject);
LABEL X;
begin

 msql(qrTrans,'select * from transmissao where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
  if qrTrans.RecordCount = 0 then
  begin
    showmessage('Transmissão Não existe');
  end
  else
  begin

    msql(qrConsultar2,'select * from controleEstoque where dataCadastro='''+convdt(txtData.Text)+''' ',0,1);
   pb.Max:= qrConsultar2.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar2.Eof do
    begin
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from controleEstoque where dataCadastro='''+convdt(txtData.Text)+''' and caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar2.next;
    end;

   msql(qrConsultar2,'select * from mov where dataCadastro='''+convdt(txtData.Text)+''' and caixa=''FILIAL 2''',0,1);
   pb.Max:= qrConsultar2.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar2.Eof do
    begin
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from mov where dataCadastro='''+convdt(txtData.Text)+''' and caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar2.next;
    end;

   msql(qrConsultar2,'select * from vendas where dataCadastro='''+convdt(txtData.Text)+''' and caixa=''FILIAL 2''',0,1);
   pb.Max:= qrConsultar2.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar2.Eof do
    begin
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from itens_vendas  where id_vendas='''+qrConsultar2.fieldbyname('id').assTring+'''');
        ExecSQL;
      end;
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from formapgto  where id_vendas='''+qrConsultar2.fieldbyname('id').assTring+'''');
        ExecSQL;
      end;
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from vendas where dataCadastro='''+convdt(txtData.Text)+''' and caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar2.next;
    end;

   msql(qrConsultar2,'select * from pagamentos where dataCadastro='''+convdt(txtData.Text)+'''and caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''',0,1);
   pb.Max:= qrConsultar2.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar2.Eof do
    begin
      with qrCadastrar2 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('delete from pagamentos where dataCadastro='''+convdt(txtData.Text)+''' and caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar2.next;
    end;
{
   msql(qrConsultar2,'select * from formapgto f inner join vendas v on f.id_vendas=v.id where v.dataCadastro='''+convdt(txtData.Text)+''' and v.caixa='''+qrConsultar2.fieldbyname('caixa').AsString+'''',0,1);
   pb.Max:= qrConsultar2.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar2.Eof do
    begin

      pb.Position:= pb.Position+1;
      qrConsultar2.next;
    end;      }

    showmessage('Transmissão desfeita com sucesso');
    msql(qrTrans,'delete from transmissao where dataCadastro='''+convdt(txtData.Text)+'''',0,0);
  end;
  x:
end;

procedure Ttransmissao.btnTransClick(Sender: TObject);
LABEL X;
begin
  msql(qrTrans,'select * from transmissao where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
  if qrTrans.RecordCount > 0 then
  begin
    showmessage('Transmissão Já realizada');
  end
  else
  begin
    msql(qrConsultar,'select * from controleEstoque where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
    pb.Max:= qrConsultar.RecordCount;
    pb.Min:= 0;
    pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into controleEstoque values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+convdt(txtData.Text)+''',');
        SQL.Add(''''+TimeToStr(now)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('descricao').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('produto').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('creditoQtd').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('debitoQtd').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('creditoPeso').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('debitoPeso').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('cd').AsString+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_usuario').AsInteger)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('ativo').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('obs').AsString+''', ''0'')');
        ExecSQL;
      end;
    pb.Position:= pb.Position+1;
    qrConsultar.next;
  end;


    msql(qrConsultar,'select * from mov where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
       pb.Max:= qrConsultar.RecordCount;
       pb.Min:= 0;
       pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into mov values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+convdt(txtData.Text)+''',');
        SQL.Add(''''+TimeToStr(now)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('cd').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('mov').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('descricao').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('credito').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('debito').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('ativo').AsString+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_usuario').AsInteger)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('categoria').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('origem').AsString+''')');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar.next;
    end;
   msql(qrConsultar,'select * from vendas where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
   pb.Max:= qrConsultar.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+convdt(txtData.Text)+''',');
        SQL.Add(''''+TimeToStr(now)+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_usuario').AsInteger)+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_cliente').AsInteger)+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('mesa').AsInteger)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('nome_mesa').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('total').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('ativo').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('motivo').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('tevedesconto').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('pg').AsString+''')');
        SQL.Add(''''+qrConsultar.fieldbyname('valorPago').AsString+''')');
        ExecSQL;
      end;

      pb.Position:= pb.Position+1;
      qrConsultar.next;
    end;

   msql(qrConsultar,'select * from itens_vendas f inner join vendas v on f.id_vendas=v.id  where v.dataCadastro='''+convdt(txtData.Text)+'''',0,1);
   pb.Max:= qrConsultar.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into itens_vendas values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('id_vendas').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('produto').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('quantidade').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('peso').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('precoCompra').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('precoVenda').AsString+''',');
         SQL.Add(''''+qrConsultar.fieldbyname('desconto').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('ativo').AsString+''','''+TimeToStr(now)+''')');
        ExecSQL;
      end;

      pb.Position:= pb.Position+1;
      qrConsultar.next;
    end;


   msql(qrConsultar,'select * from formapgto f inner join vendas v on f.id_vendas=v.id  where v.dataCadastro='''+convdt(txtData.Text)+'''',0,1);
   pb.Max:= qrConsultar.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into formapgto values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('id_vendas').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('forma').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('valor').AsString+''')');
        ExecSQL;
      end;

      pb.Position:= pb.Position+1;
      qrConsultar.next;
    end;
    msql(qrConsultar,'select * from pagamentos  where dataCadastro='''+convdt(txtData.Text)+'''',0,1);
   pb.Max:= qrConsultar.RecordCount;
   pb.Min:= 0;
   pb.Position:= 0;
    while not qrConsultar.Eof do
    begin
      with qrCadastrar do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into pagamentos values(null,');
        SQL.Add(''''+qrConsultar.fieldbyname('caixa').AsString+''',');
        SQL.Add(''''+convdt(txtData.Text)+''',');
        SQL.Add(''''+TimeToStr(now)+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_cliente').AsInteger)+''',');
        SQL.Add(''''+IntToStr(qrConsultar.fieldbyname('id_usuario').AsInteger)+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('forma').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('valor').AsString+''',');
        SQL.Add(''''+qrConsultar.fieldbyname('ativo').AsString+''')');
        ExecSQL;
      end;
      pb.Position:= pb.Position+1;
      qrConsultar.next;
    end;

    showmessage('Transmissão concluida com sucesso');
    msql(qrTrans,'insert into transmissao values(null,'''+convdt(txtData.Text)+''','''+TimeToStr(now)+''','''+IntToStr(usuario)+''')',0,0);
    x:
  end;
end;


procedure Ttransmissao.Fechar1Click(Sender: TObject);
begin
 close;
end;

end.

