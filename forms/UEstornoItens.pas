unit UEstornoItens;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ExtCtrls, Buttons, Grids, DBGrids, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TestornoItens = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtCV: TLabeledEdit;
    txtTotal: TLabeledEdit;
    txtProduto: TLabeledEdit;
    txtQtd: TLabeledEdit;
    txtVL: TLabeledEdit;
    txtPV: TLabeledEdit;
    DBGrid1: TDBGrid;
    BitBtn3: TBitBtn;
    txtForma: TLabeledEdit;
    qr: TZQuery;
    DataSource1: TDataSource;
    qrAcao: TZQuery;
    qrBalde: TZQuery;
    txtValor: TLabeledEdit;
    qrConsulTemp: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    caixa,data,idUsuario,id:string; autorizaEstorno:integer;
  end;

var
  estornoItens: TestornoItens;

implementation

uses Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure TestornoItens.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TestornoItens.FormShow(Sender: TObject);
begin
  msql(qr,'select * from formapgto  where id_vendas='''+txtCV.Text+''' and caixa='''+caixa+'''',0,1);
end;

procedure TestornoItens.DBGrid1DblClick(Sender: TObject);
begin
  txtForma.Text:=qr.fieldbyname('forma').AsString;
  txtValor.Text:=qr.fieldbyname('valor').AsString;

end;

procedure TestornoItens.BitBtn3Click(Sender: TObject);
var rp,qtd:integer; v,motivo:string;
 label x;
begin
  if autorizaEstorno=1 then
  begin
    rp:=application.MessageBox('Deseja Estornar o Item da Venda?','Confirmação',4);
    if rp=6 then
    begin
      if txtForma.Text='' then
      begin
        ShowMessage('Clique duas vezes em cima da Forma');
        goto x;
      end;
         //msql(qrAcao,'select id from itens_vendas where id_vendas='''+txtCV.Text+'''');

          if StrToFloat(txtVl.Text)> StrToFloat(txtValor.Text) then
          begin
            ShowMessage('Valor da Forma de Pagamento menor do que o Valor Unitário');
            goto x;
          end;
        motivo := inputbox('Alerta', 'Digite o Motivo do Estorno', '');
        if motivo = '' then
        begin
           ShowMessage('Informe o Motivo');
        end
        else
        begin
          if StrToFloat(txtValor.Text)= StrToFloat(txtVL.Text) then
          begin
            msql(qrAcao,'update vendas set ativo=0,motivo='''+AnsiUpperCase(motivo)+''',total=total-'''+Tiravirgula(txtVL.Text)+''' where id='''+txtCV.Text+''' and caixa='''+caixa+'''',0,0);

          end
          else
          begin
            msql(qrAcao,'update vendas set motivo='''+AnsiUpperCase(motivo)+''',total=total-'''+Tiravirgula(txtVL.Text)+''' where id='''+txtCV.Text+''' and caixa='''+caixa+'''',0,0);

          end;
          msql(qrAcao,'update formapgto set valor=valor - '''+Tiravirgula(txtVL.Text)+''' where forma='''+txtForma.Text+''' and id_vendas='''+txtCV.Text+'''  and caixa='''+caixa+''' ',0,0);

          msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+txtProduto.text+'''',0,1);
          if qrBalde.RecordCount > 0 then
          begin
           { inserirControleEstoque(qrAcao,caixa,
            data,'ESTORNO DE VENDAS',
            txtProduto.Text,
            txtQtd.Text,'0',
            '0','0','1',idUsuario,'1',motivo); }

            v:= FormatFloat('00',StrToFloat(txtQtd.Text)* StrToFloat(qrBalde.fieldbyname('quantidade').AsString));
            if v='' then v:='0';
            inserirControleEstoque(qrAcao,caixa,
            data,'ESTORNO DE VENDAS',
            qrBalde.fieldbyname('produto').AsString,
            v,'0',
            '0','0','1',idUsuario,'1',UpperCase(motivo), 0,'');

          end;
          inserirControleEstoque(qrAcao,caixa,
            data,'ESTORNO DE VENDAS',
            txtProduto.Text,
            txtQtd.Text,
            '0',
            '0','0','1',idUsuario,'1',UpperCase(motivo), 0,'');
          
          msql(qrAcao,'delete from  itens_vendas where id='''+id+'''',0,0);
          txtCV.Clear;
          txtTotal.Clear;
          txtProduto.Clear;
          txtQtd.Clear;
          txtPV.Clear;
          txtVL.Clear;
          txtForma.Clear;
          txtValor.Clear;
          qr.SQL.Clear;
          pdv.btnConsVendas.Click;
          pdv.qrForma.SQL.Clear;
          pdv.qrItensVenda.SQL.Clear;

          end;

        end;
  end;

  x:

end;

end.
