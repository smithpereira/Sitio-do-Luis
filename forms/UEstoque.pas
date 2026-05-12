unit UEstoque;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ComCtrls, ExtCtrls, Buttons, Grids, DBGrids,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, ZConnection;

type
  Testoque = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    rbIncluir: TRadioButton;
    rbBaixa: TRadioButton;
    rbTransferencia: TRadioButton;
    TabSheet2: TTabSheet;
    GroupBox2: TGroupBox;
    cbCaixaDe: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    txtQtd: TLabeledEdit;
    txtPeso: TLabeledEdit;
    Label3: TLabel;
    cbCaixaPara: TComboBox;
    Label4: TLabel;
    cbProduto: TComboBox;
    cbCatBaixa: TComboBox;
    btnCadastrar: TBitBtn;
    GroupBox3: TGroupBox;
    DBGrid1: TDBGrid;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    GroupBox4: TGroupBox;
    txtProduto: TLabeledEdit;
    cbCategoria: TComboBox;
    Label6: TLabel;
    DBGrid2: TDBGrid;
    Label7: TLabel;
    cbCaixa: TComboBox;
    Label8: TLabel;
    cbDesc: TComboBox;
    Label9: TLabel;
    Label10: TLabel;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    Label11: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox5: TGroupBox;
    txtCategoria: TLabeledEdit;
    Label12: TLabel;
    cbQtdImp: TComboBox;
    DBGrid3: TDBGrid;
    qrCategoriaManter: TZQuery;
    qrCategoriaConsultar: TZQuery;
    dsCategoria: TDataSource;
    btnExcluir: TBitBtn;
    btnConsultarCategoria: TBitBtn;
    txtIdCategoria: TLabeledEdit;
    BitBtn3: TBitBtn;
    qrComboCategoria: TZQuery;
    TabSheet5: TTabSheet;
    GroupBox6: TGroupBox;
    DBGrid4: TDBGrid;
    cbBaldeProduto: TComboBox;
    Label13: TLabel;
    txtQtdBalde: TLabeledEdit;
    qrComboProduto: TZQuery;
    qrManterProduto: TZQuery;
    qrConsultarProduto: TZQuery;
    dsProduto: TDataSource;
    BitBtn4: TBitBtn;
    btnConsultarProduto: TBitBtn;
    txtIdProduto: TLabeledEdit;
    txtIdBalde: TLabeledEdit;
    qrManterBalde: TZQuery;
    qrConsultarBalde: TZQuery;
    btnAtualizarBalde: TBitBtn;
    dsBalde: TDataSource;
    btnConsultarBalde: TBitBtn;
    btnExcluirBalde: TBitBtn;
    qrRegistrar: TZQuery;
    txtPrecoCompra: TLabeledEdit;
    txtPrecoVenda: TLabeledEdit;
    txtQtdDe: TLabeledEdit;
    txtQtdPara: TLabeledEdit;
    txtPesoDe: TLabeledEdit;
    txtPesoPara: TLabeledEdit;
    qrTransf: TZQuery;
    qrEstoque: TZQuery;
    dsEstoque: TDataSource;
    ZConnection1: TZConnection;
    Label14: TLabel;
    cbBalde: TComboBox;
    qrConsBalde: TZQuery;
    DBGrid5: TDBGrid;
    dsAcoes: TDataSource;
    qrAcoes: TZQuery;
    txtPComp: TLabeledEdit;
    txtPVenda: TLabeledEdit;
    btnConsRe: TBitBtn;
    txtQtdAt: TLabeledEdit;
    txtPesoAt: TLabeledEdit;
    txtObs: TLabeledEdit;
    BitBtn5: TBitBtn;
    btnInclusao: TBitBtn;
    cbProd2: TComboBox;
    btnBaixa: TBitBtn;
    btnTt: TBitBtn;
    qrE: TZQuery;
    uAt: TMenuItem;
    qrBalde: TZQuery;
    txtQtdAnt: TLabeledEdit;
    txtQtdAtu: TLabeledEdit;
    txtFinal: TLabeledEdit;
    AtivarProdutos1: TMenuItem;
    cbV: TComboBox;
    Label5: TLabel;
    btnG: TBitBtn;
    btnEx: TBitBtn;
    qrBaixa: TZQuery;
    rbTransferenciaProdutos: TRadioButton;
    Label15: TLabel;
    cbProdPara: TComboBox;
    txtQtdDia: TLabeledEdit;
    qrTr: TZQuery;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure txtCategoriaKeyPress(Sender: TObject; var Key: Char);
    procedure txtCategoriaChange(Sender: TObject);
    procedure btnConsultarCategoriaClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure DBGrid3DblClick(Sender: TObject);
    procedure limparCategoria(msg:string);
    procedure limparProduto(msg:string);
    procedure TabSheet3Show(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbCategoriaSelect(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure btnConsultarProdutoClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
    procedure txtBaldeChange(Sender: TObject);
    procedure btnAtualizarBaldeClick(Sender: TObject);
    procedure txtQtdBaldeKeyPress(Sender: TObject; var Key: Char);
    procedure TabSheet5Show(Sender: TObject);
    procedure txtBaldeKeyPress(Sender: TObject; var Key: Char);
    procedure cbBaldeProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure limparBalde(msg:string);
    procedure btnConsultarBaldeClick(Sender: TObject);
    procedure DBGrid4DblClick(Sender: TObject);
    procedure btnExcluirBaldeClick(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure txtPrecoVendaKeyPress(Sender: TObject; var Key: Char);
    procedure cbProdutoSelect(Sender: TObject);
    procedure txtProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure txtPrecoCompraKeyPress(Sender: TObject; var Key: Char);
    procedure cbCategoriaKeyPress(Sender: TObject; var Key: Char);
    procedure rbIncluirClick(Sender: TObject);
    procedure rbBaixaClick(Sender: TObject);
    procedure rbTransferenciaClick(Sender: TObject);
    procedure TabSheet1Show(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure DBGrid5DblClick(Sender: TObject);
    procedure btnConsReClick(Sender: TObject);
    procedure cbProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure cbCatBaixaKeyPress(Sender: TObject; var Key: Char);
    procedure cbCaixaDeSelect(Sender: TObject);
    procedure cbCaixaDeKeyPress(Sender: TObject; var Key: Char);
    procedure cbCaixaParaKeyPress(Sender: TObject; var Key: Char);
    procedure TabSheet2Show(Sender: TObject);
    procedure BitBtn1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cbCaixaSelect(Sender: TObject);
    procedure cbDescSelect(Sender: TObject);
    procedure cbProdSelect(Sender: TObject);
    procedure txtQtdChange(Sender: TObject);
    procedure txtPesoChange(Sender: TObject);
    procedure txtQtdKeyPress(Sender: TObject; var Key: Char);
    procedure txtPesoKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure txtObsKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn5Click(Sender: TObject);
    procedure saldoAnt;
    procedure txtPesoExit(Sender: TObject);
    procedure cbCaixaParaSelect(Sender: TObject);
    procedure TabSheet2Exit(Sender: TObject);
    procedure btnInclusaoClick(Sender: TObject);
    procedure cbProd2Select(Sender: TObject);
    procedure cbProd2Exit(Sender: TObject);
    procedure btnBaixaClick(Sender: TObject);
    procedure btnTtClick(Sender: TObject);
    procedure uAtClick(Sender: TObject);
    procedure dt1Change(Sender: TObject);
    procedure dt2Change(Sender: TObject);
    procedure AtivarProdutos1Click(Sender: TObject);
    procedure btnGClick(Sender: TObject);
    procedure btnExClick(Sender: TObject);
    procedure rbTransferenciaProdutosClick(Sender: TObject);
    procedure cbProdParaKeyPress(Sender: TObject; var Key: Char);
    procedure cbProdParaSelect(Sender: TObject);
    procedure cbProdutoChange(Sender: TObject);
  private
     idCategoria,idProduto,idProdutoReg:string;
  public
    idUsuario,caixa, usuario,data:string;
    naoPodeInserir: Boolean;

  end;

var
  estoque: Testoque;

implementation

uses Biblioteca, Udm, UrelEstoque, DateUtils, uRelControle4,
  uRelConsEstoqye, UPDV, uRelConsEstoqye2, UConsultaEstoque, UConfig,
  UAtivarDesativarProdutos;

{$R *.dfm}

procedure Testoque.Fechar1Click(Sender: TObject);
begin

  close;
end;

procedure Testoque.txtCategoriaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if (cbQtdImp.Text<>'')and(txtCategoria.Text<>'')then
    begin
      msql(qrCategoriaManter,'select descricao from categoria where tipo=''PR'' and descricao='''+txtCategoria.Text+''' ',0,1);
      if qrCategoriaManter.RecordCount > 0 then
      begin
        ShowMessage('Categoria já Existe ou Já foi excluída');
      end
      else
      begin
        msql(qrCategoriaManter,'insert into categoria values(null,''PR'','''+RemoveAcento(trim(txtCategoria.Text))+''','''+cbQtdImp.Text+''',''1'')',0,0);
        limparCategoria('Categoria inserida com sucesso');
      end;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end;
end;

procedure Testoque.txtCategoriaChange(Sender: TObject);
begin
  if txtCategoria.Text<>'' then
  begin
    msql(qrCategoriaConsultar,'select * from categoria where tipo=''PR'' and ativo=1 and descricao like '''+txtCategoria.Text+'%'' order by descricao',0,1);
  end
  else
  begin
    btnConsultarCategoria.Click;
  end;
end;

procedure Testoque.btnConsultarCategoriaClick(Sender: TObject);
begin
  msql(qrCategoriaConsultar,'select * from categoria where tipo=''PR'' and ativo=1  order by descricao',0,1);
end;

procedure Testoque.BitBtn3Click(Sender: TObject);
begin
  if (cbQtdImp.Text<>'')and(txtCategoria.Text<>'')and(txtIdCategoria.Text<>'')then
  begin
    msql(qrCategoriaManter,'update categoria set descricao='''+RemoveAcento(trim(txtCategoria.Text))+''',qtdImpressao='''+cbQtdImp.Text+''' where id='''+txtIdCategoria.Text+'''',0,0);
    limparCategoria('Categoria atualizada com sucesso');
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios ou Selecione uma categoria');
  end;
end;

procedure Testoque.btnExcluirClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if (txtIdCategoria.Text<>'')then
    begin
      msql(qrCategoriaManter,'update categoria set ativo=0 where id='''+txtIdCategoria.Text+'''',0,0);
      limparCategoria('Categoria excluída com sucesso');
    end
    else
    begin
      ShowMessage('Selecione uma categoria');
    end;
  end;
end;

procedure Testoque.DBGrid3DblClick(Sender: TObject);
begin
  txtCategoria.Text:=qrCategoriaConsultar.fieldbyname('descricao').AsString;
  txtIdCategoria.Text:=qrCategoriaConsultar.fieldbyname('id').AsString;
  cbQtdImp.ItemIndex := cbQtdImp.items.IndexOf(qrCategoriaConsultar.fieldbyname('qtdImpressao').AsString);
end;



procedure Testoque.limparCategoria(msg: string);
begin
  txtCategoria.Clear;
  txtCategoria.SetFocus;
  txtIdCategoria.Clear;
 // ShowMessage(msg);
  cbQtdImp.ItemIndex:=-1;
  btnConsultarCategoria.Click;
end;

procedure Testoque.TabSheet3Show(Sender: TObject);
begin
  msql(qrComboCategoria,'select id,descricao from categoria where ativo=1 and tipo=''PR''  order by descricao asc',0,1);
  cbCategoria.Items.Clear;
  with qrComboCategoria do
    begin
      while not qrComboCategoria.Eof do
        begin
          cbCategoria.Items.Add(qrComboCategoria.fieldbyname('descricao').AsString);
          qrComboCategoria.Next;
        end;
    end;
    cbCategoria.SetFocus;
end;

procedure Testoque.FormShow(Sender: TObject);
begin
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  btnConsRe.Click;
  rbIncluir.Checked:=true;
  msql(qrComboProduto,'select descricao from parametros where ativo=1 and tipo=''CBE''  order by descricao asc',0,1);
  cbCatBaixa.Items.Clear;
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbCatBaixa.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;

  msql(qrComboProduto,'(select p.id,p.descricao from produto p where ativo=1)  union (select c.id,c.descr as descricao from combo c)  order by descricao asc',0,1);
  cbBaldeProduto.Items.Clear;
  cbBaldeProduto.Items.Add('');
  cbProduto.Items.Clear;
  cbProduto.Items.Add('');
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbBaldeProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          cbProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          cbProd2.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;
  PageControl1.ActivePageIndex:=0;
  CarregarCaixasCombo(cbCaixa,qrCaix);
  CarregarCaixasCombo(cbCaixaDe,qrCaix);
    CarregarCaixasCombo(cbCaixaPara,qrCaix);
end;

procedure Testoque.cbCategoriaSelect(Sender: TObject);
begin
  msql(qrComboCategoria,'select id from categoria where descricao='''+cbCategoria.Text+'''',0,1);
  idCategoria:=qrComboCategoria.fieldbyname('id').AsString;
end;

procedure Testoque.DBGrid2DblClick(Sender: TObject);
begin
  txtIdProduto.Text:=qrConsultarProduto.fieldbyname('id').AsString;
  txtProduto.Text:=qrConsultarProduto.fieldbyname('descricao').AsString;
  txtPrecoCompra.Text:=qrConsultarProduto.fieldbyname('precoCompra').AsString;
  idCategoria:=qrConsultarProduto.fieldbyname('id_categoria').AsString;
  txtPrecoVenda.Text:=qrConsultarProduto.fieldbyname('precoVenda').AsString;
  cbCategoria.ItemIndex:= cbCategoria.Items.IndexOf(qrConsultarProduto.fieldbyname('categoria').AsString);
  cbV.ItemIndex:= cbV.Items.IndexOf(qrConsultarProduto.fieldbyname('vendaspor').AsString);
end;

procedure Testoque.btnConsultarProdutoClick(Sender: TObject);
begin
  msql(qrConsultarProduto,'select p.*,c.descricao as categoria from produto p inner join categoria c on p.id_categoria =c.id where p.ativo=1 order by p.descricao',0,1);
end;

procedure Testoque.BitBtn4Click(Sender: TObject);
begin
  if(cbV.Text<>'')and (cbCategoria.Text<>'')and(txtProduto.Text<>'')and(txtPrecoVenda.Text<>'')and(txtPrecoCompra.Text<>'')and(txtIdProduto.Text<>'')then
  begin
    msql(qrManterProduto,'update produto set vendaspor='''+cbV.Text+''', descricao='''+RemoveAcento(trim(txtProduto.Text))+''',id_categoria='''+idCategoria+''',precoCompra='''+Tiravirgula(txtPrecoCompra.Text)+''',precoVenda='''+Tiravirgula(txtPrecoVenda.Text)+''' where id='''+txtIdProduto.Text+'''',0,0);
    btnConsultarProduto.Click;
    limparProduto('Produto atualizado com sucesso');
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios ou Selecione um produto');
  end;
end;

procedure Testoque.limparProduto(msg: string);
begin
  txtProduto.Clear;
  txtProduto.SetFocus;
  txtIdProduto.Clear;
  txtPrecoVenda.Clear;
  txtPrecoCompra.Clear;
//  ShowMessage(msg);
  btnConsultarProduto.Click;
end;

procedure Testoque.BitBtn6Click(Sender: TObject);
 var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if (txtIdProduto.Text<>'')then
    begin
      msql(qrManterProduto,'update produto set ativo=0 where id='''+txtIdProduto.Text+'''',0,0);
      limparProduto('Produto excluído com sucesso');
    end
    else
    begin
      ShowMessage('Selecione um produto');
    end;
  end;

end;

procedure Testoque.txtProdutoChange(Sender: TObject);
begin
  msql(qrConsultarProduto,'select p.vendaspor,p.id,p.id_categoria,p.precoCompra,p.precoVenda,p.id,p.descricao ,c.descricao as categoria from produto p inner join categoria c on p.id_categoria =c.id where p.ativo=1 and p.descricao like '''+txtProduto.Text+'%'' order by p.descricao',0,1);
end;

procedure Testoque.txtBaldeChange(Sender: TObject);
begin
  if cbBalde.Text<>'' then
  begin
    msql(qrConsultarBalde,'select b.id,b.quantidade,b.descricao,b.quantidade,p.descricao as produto from configBalde b inner join produto p on p.produto=b.produto where b.ativo=1 and b.descricao like '''+cbBalde.Text+'%'' order by b.descricao',0,1);
  end
  else
  begin
    btnConsultarBalde.Click;
  end;
end;

procedure Testoque.btnAtualizarBaldeClick(Sender: TObject);
begin
  if (cbBaldeProduto.Text<>'')and(cbBalde.Text<>'')and(txtIdBalde.Text<>'')then
  begin
    msql(qrManterBalde,'update configBalde set descricao='''+RemoveAcento(trim(cbBalde.Text))+''',produto='''+cbBaldeProduto.Text+''',quantidade='''+txtQtdBalde.text+''' where id='''+txtIdBalde.Text+'''',0,0);
    limparBalde('Balde atualizado com sucesso');
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios ou Selecione um balde');
  end;
end;

procedure Testoque.txtQtdBaldeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if (cbBaldeProduto.Text<>'')and(cbBalde.Text<>'')and(txtQtdBalde.Text<>'')then
    begin
      msql(qrManterBalde,'select descricao from configBalde where  descricao='''+cbBalde.Text+'''',0,1);
      if qrManterBalde.RecordCount > 0 then
      begin
        ShowMessage('Balde já Existe ou Já foi excluído');
      end
      else
      begin
        msql(qrManterBalde,'insert into configBalde values(null,'''+cbBaldeProduto.Text+''', '''+cbBalde.Text+''','''+txtQtdBalde.Text+''',''1'')',0,0);
        limparBalde('Balde inserido com sucesso');
      end;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end;
  if key=#27 then
  begin
    cbBaldeProduto.DroppedDown:=true;
    cbBaldeProduto.SetFocus;
  end;
end;

procedure Testoque.TabSheet5Show(Sender: TObject);
begin
  msql(qrComboProduto,'select id,descricao from produto where ativo=1 and descricao not like ''%BALDE%''  order by descricao asc',0,1);
  cbBaldeProduto.Items.Clear;
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbBaldeProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;
  msql(qrConsBalde,'select id,descricao from produto where ativo=1 and descricao like ''%BALDE%'' order by descricao asc',0,1);
  cbBalde.Items.Clear;
  with qrConsBalde do
    begin
      while not qrConsBalde.Eof do
        begin
          cbBalde.Items.Add(qrConsBalde.fieldbyname('descricao').AsString);
          qrConsBalde.Next;
        end;
    end;
end;

procedure Testoque.txtBaldeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    cbBaldeProduto.DroppedDown:=true;
    cbBaldeProduto.SetFocus;
  end;
end;

procedure Testoque.cbBaldeProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtdBalde.SetFocus;
  end;
  if key=#27 then
  begin
    cbBalde.SetFocus;
  end;
end;

procedure Testoque.limparBalde(msg: string);
begin
  btnConsultarBalde.Click;
 cbBalde.SetFocus;
  txtIdBalde.Clear;
  txtQtdBalde.Clear;
  cbBaldeProduto.ItemIndex:=-1;
  cbBalde.ItemIndex:=-1;
 // ShowMessage(msg);
end;

procedure Testoque.btnConsultarBaldeClick(Sender: TObject);
begin
  msql(qrConsultarBalde,'select * from configBalde where ativo=1  order by descricao',0,1);
end;

procedure Testoque.DBGrid4DblClick(Sender: TObject);
begin
  txtIdBalde.Text:=qrConsultarBalde.fieldbyname('id').AsString;
  txtQtdBalde.Text:=qrConsultarBalde.fieldbyname('quantidade').AsString;
  cbBaldeProduto.ItemIndex := cbBaldeProduto.items.IndexOf(qrConsultarBalde.fieldbyname('produto').AsString);
  cbBalde.ItemIndex := cbBalde.items.IndexOf(qrConsultarBalde.fieldbyname('descricao').AsString);
end;

procedure Testoque.btnExcluirBaldeClick(Sender: TObject);
 var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if (txtIdBalde.Text<>'')then
    begin
      msql(qrManterBalde,'update configBalde set ativo=0 where id='''+txtIdBalde.Text+'''',0,0);
      limparBalde('Balde excluído com sucesso');
    end
    else
    begin
      ShowMessage('Selecione um balde');
    end;
  end;

end;

procedure Testoque.btnCadastrarClick(Sender: TObject);
var idTransf : Integer; obs:string;
label x;
begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''ESTOQUE''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
      goto x;
    end;
if naoPodeInserir = true then
begin
  ShowMessage('Caixa já encerrado e transmitido');
  goto x;
end;
  obs:= 'Origem: '+cbCaixaDe.Text +' - Destino: '+cbCaixaPara.Text;
  if txtPeso.Text='' then txtPeso.Text:='0';
    if rbTransferenciaProdutos.Checked=true then
  begin
    if(StrToInt(txtQtdDe.Text) < 1)then
    begin
      ShowMessage('Qtd "De" menor que 0');
      goto x;
    end;
    if (cbCaixaDe.Text<>'')and(cbCaixaPara.Text<>'')and(cbProduto.Text<>'')and(txtQtd.Text<>'')then
    begin
      msql(qrAcoes,'select max(id_transf)as id from controleestoque where descricao=''TRANSF/PROD DIFERENTES''',0,1);
      idTransf := qrAcoes.FieldByName('id').AsInteger + 1;

        inserirControleEstoque(qrRegistrar,cbCaixaPara.Text,
        data,'TRANSF/PROD DIFERENTES',
        cbProdPara.Text,txtQtd.Text,'0',
        txtPeso.Text,'0','1',idUsuario,'1',obs, idTransf,'');

        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,'TRANSF/PROD DIFERENTES',
        cbProduto.Text,'0',txtQtd.Text,
        '0',txtPeso.Text,'0',idUsuario,'1',obs, idTransf,'');

        msql(qrCategoriaManter,'select max(id)as id from controleEstoque where descricao=''TRANSFERENCIA''',0,1);

        msql(qrRegistrar,'insert into transfProduto values(null,'''+qrCategoriaManter.Fieldbyname('id').AsString+''','''+data+''','''+cbCaixaDe.Text+''','''+cbCaixaPara.Text+''','''+cbProduto.Text+''','''+txtQtd.Text+''','''+TimeToStr(now)+''','''+idUsuario+''')',0,0);

     // end;
      txtQtd.Clear;
      txtPeso.Clear;
      cbProduto.SetFocus;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end
  else
  if rbTransferencia.Checked=true then
  begin
    if(StrToInt(txtQtdDe.Text) < 1)then
    begin
      ShowMessage('Qtd "De" menor que 0');
      goto x;
    end;
    if (cbCaixaDe.Text<>'')and(cbCaixaPara.Text<>'')and(cbProduto.Text<>'')and(txtQtd.Text<>'')then
    begin
     { if cbCaixaPara.Text='FILIAL 2' then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,'TRANSFERENCIA',
        cbProduto.Text,'0',txtQtd.Text,
        '0',txtPeso.Text,'0',idUsuario,'1','');
      end
      else
      begin }
        inserirControleEstoque(qrRegistrar,cbCaixaPara.Text,
        data,'TRANSFERENCIA',
        cbProduto.Text,txtQtd.Text,'0',
        txtPeso.Text,'0','1',idUsuario,'1',obs, 0,'');

        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,'TRANSFERENCIA',
        cbProduto.Text,'0',txtQtd.Text,
        '0',txtPeso.Text,'0',idUsuario,'1',obs, 0,'');

        msql(qrCategoriaManter,'select max(id)as id from controleEstoque where descricao=''TRANSFERENCIA''',0,1);

        msql(qrRegistrar,'insert into transfProduto values(null,'''+qrCategoriaManter.Fieldbyname('id').AsString+''','''+data+''','''+cbCaixaDe.Text+''','''+cbCaixaPara.Text+''','''+cbProduto.Text+''','''+txtQtd.Text+''','''+TimeToStr(now)+''','''+idUsuario+''')',0,0);

     // end;
      txtQtd.Clear;
      txtPeso.Clear;
      cbProduto.OnSelect(Sender);
      cbProduto.DroppedDown:=true;
      cbProduto.SetFocus;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end
  else
  if rbIncluir.Checked=true then
  begin
    if (cbCaixaDe.Text<>'')and(cbProduto.Text<>'')and(txtQtd.Text<>'')and(txtPComp.Text<>'')and(txtPVenda.Text<>'')then
    begin
      inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
      data,'INCLUIR PRODUTO',
      cbProduto.Text,txtQtd.Text,'0',
      txtPeso.Text,'0','1',idUsuario,'1','', 0,'');

      msql(qrRegistrar,'update produto set precoCompra='''+Tiravirgula(txtPComp.Text)+''',precoVenda='''+Tiravirgula(txtPVenda.Text)+'''  where descricao='''+cbProduto.Text+'''',0,0);
      txtQtd.Clear;
      txtPeso.Clear;
      cbProduto.DroppedDown:=true;
      cbProduto.SetFocus;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end

  else if rbBaixa.Checked = true then
  begin
    if (cbCaixaDe.Text<>'')and(txtObs.GetTextLen <> 0)and(cbCatBaixa.Text<>'')and(cbProduto.Text<>'')and(txtQtd.Text<>'')then
    begin
      msql(qrBaixa,'select cd from parametros where tipo=''CBE'' and descricao='''+cbCatBaixa.Text+'''',0,1);
     // if (cbCatBaixa.Text='AVARIA')or(cbCatBaixa.Text='CONS. PROPRIO')or(cbCatBaixa.Text='FALTA DE ESTOQUE')then
     if qrBaixa.FieldByName('cd').AsString = 'D' then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,cbCatBaixa.Text,
        cbProduto.Text,'0',txtQtd.Text,
        '0',txtPeso.Text,'0',idUsuario,'1',txtObs.Text,0,'');
        txtQtd.Clear;
        txtPeso.Clear;
        txtObs.Clear;
        cbCatBaixa.ItemIndex:=-1;
        cbProduto.DroppedDown:=true;
        cbProduto.SetFocus;
      end
      else
     // if (cbCatBaixa.Text='SOBRA DE ESTOQUE')then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,cbCatBaixa.Text,
        cbProduto.Text,txtQtd.Text,'0',txtPeso.Text,
        '0','1',idUsuario,'1',txtObs.Text, 0,'');
        txtQtd.Clear;
        txtPeso.Clear;
        txtObs.Clear;
        cbCatBaixa.ItemIndex:=-1;
        cbProduto.DroppedDown:=true;
        cbProduto.SetFocus;
      end;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
  end;
  txtPeso.Text:='';
  txtQtdAt.Clear;
  txtPesoAt.Clear;
  txtQtd.Clear;
  txtPesoDe.Clear;
  txtPesoPara.Clear;
  txtQtdDe.Clear;
  txtQtdPara.Clear;
  btnConsRe.Click;
  cbProduto.OnSelect(Sender);
  x:
end;

procedure Testoque.txtPrecoVendaKeyPress(Sender: TObject; var Key: Char);
begin
 if key=#13 then
  begin
    cbV.SetFocus;
    cbV.DroppedDown:=true;
  end;
  if key=#27 then
  begin
    txtProduto.SetFocus;
  end;
end;

procedure Testoque.cbProdutoSelect(Sender: TObject);

begin
  msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaDe.Text+''' and produto='''+cbProduto.Text+''' and ativo=1',0,1);
  txtQtdDe.Text:=qrTransf.fieldbyname('qtd').AsString;
  txtPesoDe.Text:=qrTransf.fieldbyname('peso').AsString;
  if txtQtdDe.Text='' then txtQtdDe.Text:='0';
  if txtPesoDe.Text='' then txtPesoDe.Text:='0';

  msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaPara.Text+''' and produto='''+cbProduto.Text+''' and ativo=1',0,1);
  txtQtdPara.Text:=qrTransf.fieldbyname('qtd').AsString;
  txtPesoPara.Text:=qrTransf.fieldbyname('peso').AsString;
  if txtQtdPara.Text='' then txtQtdPara.Text:='0';
  if txtPesoPara.Text='' then txtPesoPara.Text:='0';


  msql(qrTransf,'select precoCompra,precoVenda from produto where descricao='''+cbProduto.Text+''' and ativo=1',0,1);
  if qrTransf.RecordCount = 0 then
  begin
    msql(qrTransf,'select precoCompra,precoVenda from combo where descr='''+cbProduto.Text+''' ',0,1);
  end;
  txtPComp.Text:=qrTransf.fieldbyname('precoCompra').AsString;
  txtPVenda.Text:=qrTransf.fieldbyname('precoVenda').AsString;
//  if rbTransferencia.Checked= true then
 // begin
   { msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaDe.Text+''' and produto='''+cbProduto.Text+''' and ativo=1',0,1);
    txtQtdDe.Text:=qrTransf.fieldbyname('qtd').AsString;
    txtPesoDe.Text:=qrTransf.fieldbyname('peso').AsString;
    msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaPara.Text+'''and produto='''+cbProduto.Text+''' and ativo=1',0,1);
    txtQtdPara.Text:=qrTransf.fieldbyname('qtd').AsString;
    txtPesoPara.Text:=qrTransf.fieldbyname('peso').AsString;
    if txtPesoDe.Text='' then txtPesode.Text:='0';
    if txtQtdDe.Text='' then txtQtdde.Text:='0';
    if txtQtdpara.Text='' then txtQtdpara.Text:='0';
    if txtpesopara.Text='' then txtpesopara.Text:='0';
{  end
  else
  begin
    if rbIncluir.Checked=true then
    begin
      msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaDe.Text+''' and produto='''+cbProduto.Text+''' and ativo=1',0,1);
      txtQtdDe.Text:=qrTransf.fieldbyname('qtd').AsString;
      txtQtdPara.Text:=qrTransf.fieldbyname('peso').AsString;
      if txtQtdDe.Text='' then txtQtdDe.Text:='0';
      if txtQtdPara.Text='' then txtQtdPara.Text:='0';
      msql(qrTransf,'select precoCompra,precoVenda from produto where descricao='''+cbProduto.Text+''' and ativo=1',0,1);
      txtPComp.Text:=qrTransf.fieldbyname('precoCompra').AsString;
      txtPVenda.Text:=qrTransf.fieldbyname('precoVenda').AsString;
    end;
  end;}
  cbProduto.DroppedDown:=true;
end;

procedure Testoque.txtProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtPrecoCompra.SetFocus;
  end;
  if key=#27 then
  begin
    cbCategoria.DroppedDown:=true;
    cbCategoria.SetFocus;
  end;
end;

procedure Testoque.txtPrecoCompraKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtPrecoVenda.SetFocus;
  end;
  if key=#27 then
  begin
    txtProduto.SetFocus;
  end;
end;

procedure Testoque.cbCategoriaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtProduto.SetFocus;
  end;
end;

procedure Testoque.rbIncluirClick(Sender: TObject);
begin
  label15.Visible:=false;
  cbProdPara.Visible:=false;
  txtQtdAt.Visible:=true;
  txtPesoAt.Visible:=true;
    txtPrecoCompra.Clear;
  txtPrecoVenda.Clear;
  txtQtd.Clear;
  txtPeso.Clear;
  txtQtdde.Clear;
  txtPesode.Clear;
  txtQtdpara.Clear;
  txtPesoPara.Clear;
  Label3.Visible:=false;
  cbCatBaixa.Visible:=false;
  txtObs.Visible:=false;
  Label4.Visible:=false;
  cbCaixaPara.Visible:=false;
  txtQtd.Top:=96;
  txtPeso.Top:=96;
  txtQtdAt.Top:=150;
  txtPesoAt.Top:=150;
  btnCadastrar.Top:=180;
  btnConsRe.Top:=222;
  txtQtdDe.Visible:=true;
  txtqtdDe.EditLabel.Caption:='QTD Ant';
  txtqtdPara.EditLabel.Caption:='Peso Ant';
  //txtPesoDe.EditLabel.Caption:='QTD Ant';
 // txtPesoPara.EditLabel.Caption:='Peso Ant';
  txtPesoDe.Visible:=false;
  txtQtdPara.Visible:=true;
  txtPesoPara.Visible:=false;
  txtPComp.Visible:=true;
  txtPVenda.Visible:=true;
end;

procedure Testoque.rbBaixaClick(Sender: TObject);
begin
  label15.Visible:=false;
  cbProdPara.Visible:=false;
  txtQtdAt.Visible:=true;
  txtPesoAt.Visible:=true;
  txtPrecoCompra.Clear;
  txtPrecoVenda.Clear;
  txtPeso.Clear;
  txtQtdde.Clear;
  txtPesode.Clear;
  txtQtdpara.Clear;
  txtPesoPara.Clear;
  Label3.Visible:=true;
  cbCatBaixa.Visible:=true;
  txtObs.Visible:=true;
  Label4.Visible:=false;
  cbCaixaPara.Visible:=false;
  txtQtd.Top:=96;
  txtPeso.Top:=96;
  txtQtdAt.Top:=150;
  txtPesoAt.Top:=150;
  btnCadastrar.Top:=180;
  btnConsRe.Top:=222;
  txtQtdDe.Visible:=true;
  txtqtdDe.EditLabel.Caption:='QTD Ant';
  txtqtdPara.EditLabel.Caption:='Peso Ant';
  //txtPesoDe.EditLabel.Caption:='QTD Ant';
 // txtPesoPara.EditLabel.Caption:='Peso Ant';
  txtPesoDe.Visible:=false;
  txtQtdPara.Visible:=true;
  txtPesoPara.Visible:=false;
  txtPComp.Visible:=false;
  txtPVenda.Visible:=false;
end;

procedure Testoque.rbTransferenciaClick(Sender: TObject);
begin
  label15.Visible:=false;
  cbProdPara.Visible:=false;
  txtPComp.Clear;
  txtPVenda.Clear;
  txtQtd.Clear;
  txtPeso.Clear;
  txtQtdde.Clear;
  txtPesode.Clear;
  txtQtdpara.Clear;
  txtPesoPara.Clear;
  Label3.Visible:=false;
  cbCatBaixa.Visible:=false;
  txtObs.Visible:=false;
  Label4.Visible:=true;
  cbCaixaPara.Visible:=true;
  txtQtdAt.Top:=186;
  txtPesoAt.Top:=186;
  txtqtdDe.EditLabel.Caption:='QTD. De';
  txtqtdPara.EditLabel.Caption:='QTD. Para';
    txtQtd.Top:=148;
  txtPeso.Top:=148;
  btnCadastrar.Top:=223;
  btnConsRe.Top:=265;
  txtQtdAt.Visible:=false;
  txtPesoAt.Visible:=false;
  txtQtdDe.Visible:=true;
  txtPesoDe.Visible:=true;
  txtQtdPara.Visible:=true;
  txtPesoPara.Visible:=true;
  txtPComp.Visible:=false;
  txtPVenda.Visible:=false;
end;

procedure Testoque.TabSheet1Show(Sender: TObject);
begin
  rbIncluir.Checked:=true;
  rbIncluirClick(Sender);
  msql(qrComboProduto,'select id,descricao from produto where ativo=1 order by descricao asc',0,1);
  cbProduto.Items.Clear;
    cbProdPara.Items.Clear;
  with qrComboProduto do
  begin
    while not qrComboProduto.Eof do
      begin
        cbProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
        cbProdPara.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
        qrComboProduto.Next;
      end;
  end;

end;

procedure Testoque.BitBtn1Click(Sender: TObject);
var saldAnt,saldo:string;
begin
 with qrEstoque do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd as credito, debitoQtd as debito FROM controleEstoque');
     // sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
     { sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque,(SELECT @debito_credito := 0, @saldo := 0) as vars');  }
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where ativo=1 and caixa='''+cbCaixa.Text+'''');
      end
      else
      begin
        sql.Add('where ativo=1 ');
      end;
      if(cbDesc.Text<>'')then
      begin
        sql.Add('and descricao='''+cbDesc.Text+'''');
      end;
      if(cbProd2.Text<>'')then
      begin
        sql.Add('and produto='''+cbProd2.Text+'''');

        {with relConsEstoque.qr do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select sum(creditoQtd)-sum(debitoQtd) as saldAnt from controleEstoque  where produto='''+cbProd2.Text+''' and dataCadastro<'''+convdt(DateToStr(Dt1.Date))+''' and ativo=1');
          if(cbCaixa.Text<>'')then
          begin
            sql.Add(' and caixa='''+cbCaixa.Text+'''');
          end;

          Open;
        end;
        saldAnt:=relConsEstoque.qr.fieldbyname('saldAnt').AsString;
        if saldAnt='' then saldAnt:='0';
        txtQtdAnt.Text:=saldAnt;

        with relConsEstoque.qr do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select sum(creditoQtd)-sum(debitoQtd) as saldoAt from controleEstoque where produto='''+cbProd2.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''and ativo=1');
          if(cbCaixa.Text<>'')then
          begin
            sql.Add(' and caixa='''+cbCaixa.Text+'''');
          end;
          Open;
        end;
        saldo:=relConsEstoque.qr.fieldbyname('saldoAt').AsString;
        if saldo='' then saldo:='0';
        txtQtdAtu.Text:=saldo;
            txtFinal.Text:=FormatFloat('00',StrToInt(txtQtdAnt.Text)+StrToInt(txtQtdAtu.Text));     }
      end;
      if cbProd2.Text='' then
      begin
        txtQtdAnt.Clear;
        txtQtdAtu.Clear;
      end;
      sql.Add(' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY dataCadastro,descricao,produto');
      //sql.Add(' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY dataCadastro,descricao,produto) AS extrato');
      {sql.add('union all');
      sql.Add('SELECT null,null, null, null, null,null, @saldo,null');}
      Open;
    end;
    DBGrid1DblClick(Sender);
end;

procedure Testoque.DBGrid1DblClick(Sender: TObject);
var saldo,saldAnt,whereAnt,atual,where,qtdDia,qtdP:string;
begin
  if (cbcaixa.Text<>'')and(cbProd2.Text<>'')then
  begin
   msql(qrCategoriaManter,'select sum(creditoQtd)-sum(debitoQtd) as c from controleEstoque where ativo=1 and caixa='''+cbcaixa.Text+''' and produto = '''+cbprod2.Text+''' and dataCadastro < '''+convdt(DateToStr(dt1.Date))+'''',0,1);
    saldAnt:=qrCategoriaManter.fieldbyname('c').AsString;
   // msql(qrCategoriaManter,'select  sum(creditoQtd)-sum(debitoQtd) as d from controleEstoque  where ativo=1 and caixa='''+cbcaixa.Text+''' and produto = '''+cbprod2.Text+''' and dataCadastro >= '''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro <= '''+convdt(DateToStr(Dt2.Date))+'''',0,1);
    //saldo:=qrCategoriaManter.fieldbyname('d').AsString;

    msql(qrCategoriaManter,'select  sum(creditoQtd)-sum(debitoQtd) as atual from controleEstoque  where ativo=1 and caixa='''+cbcaixa.Text+''' and produto = '''+cbprod2.Text+''' and dataCadastro >= '''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro <= '''+convdt(DateToStr(Dt2.Date))+'''',0,1);
    atual:=qrCategoriaManter.fieldbyname('atual').AsString;

    //msql(qrCategoriaManter,'select  sum(creditoQtd)-sum(debitoQtd) as qtdDia from controleEstoque  where ativo=1 and caixa='''+cbcaixa.Text+''' and produto = '''+cbprod2.Text+''' and dataCadastro = '''+convdt(DateToStr(Date))+'''',0,1);
    //qtdDia:=qrCategoriaManter.fieldbyname('qtdDia').AsString;

   // msql(qrCategoriaManter,'select  sum(creditoQtd)-sum(debitoQtd) as atual from controleEstoque  where ativo=1 and caixa='''+cbcaixa.Text+''' and produto = '''+cbprod2.Text+''' ',0,1);
    //atual:=qrCategoriaManter.fieldbyname('atual').AsString;

     if atual='' then begin atual:='0'; end;

       txtQtdAtu.text:=atual;


       if saldAnt='' then begin saldAnt:='0'; end;
   txtQtdAnt.text:=saldAnt;

     txtFinal.text:=  FormatFloat('00',StrToFloat(saldAnt) + StrToFloat(atual));

  end;
end;

procedure Testoque.BitBtn2Click(Sender: TObject);
var saldAnt,saldo,where,caixa,cat,prod:string;
begin
  with relConsestoque2.qrRelGeral do
  begin
    close;
    Sql.Clear;
    Sql.add('SELECT e.produto,p.precoCompra,p.precoVenda,SUM(e.creditoQtd)-sum(e.debitoQtd) AS qtd,SUM(e.creditoPeso)-sum(e.debitoPeso) AS peso,');
    Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttCompra,');
    Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttVenda,');
    Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))-');
    Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as total');
    Sql.add('from controleEstoque e left join produto p on p.descricao=e.produto');
    if(cbCaixa.Text<>'')then
    begin
      sql.Add('where e.caixa='''+cbCaixa.Text+''' and e.ativo=1 and p.ativo=1');
      relConsestoque2.qrCaixa.Caption:='Caixa: '+cbcaixa.Text;
    end
    else
    begin
      relConsestoque2.qrCaixa.Caption:='Caixa: TODOS';
      sql.Add('where  e.ativo=1 and p.ativo=1');
    end;
    sql.Add('group by e.produto,p.precoCompra,p.precoVenda order by e.produto asc');
    Open;
  end;

  relConsEstoque2.QRLabel20.Caption:='Relatório de Geral de Produtos';
  relConsestoque2.Preview;
end;

procedure Testoque.DBGrid5DblClick(Sender: TObject);
  var rp:integer; v,motivo,idDe,idPara,caixaDe,caixaPara:string;
  label x;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
      motivo := inputbox('Alerta', 'Digite o Motivo do Estorno', '');
      if motivo = '' then
      begin
         ShowMessage('Informe o Motivo');
         goto x;
      end
      else
      begin
    msql(qrRegistrar,'select descricao from controleestoque where descricao like ''%ESTORNO%'' and descricao='''+qrAcoes.fieldbyname('descricao').AsString+'''',0,1);
   if qrRegistrar.RecordCount > 0 then
   begin
     ShowMessage('Não pode excluir o estorno');
     goto x;
   end;
   if(qrAcoes.fieldbyname('descricao').AsString = 'ESTORNO: TRANSFERENCIA') then
   begin
     ShowMessage('Não pode excluir o estorno');
     goto x;
   end;
   if(qrAcoes.fieldbyname('descricao').AsString='TRANSF/PROD DIFERENTES')then
    begin
      msql(qrCategoriaManter,'select id_transf from controleestoque where id='''+qrAcoes.fieldbyname('id').AsString+'''',0,1);
      while(not qrCategoriaManter.Eof) do
      begin
        msql(qrManterProduto,'delete from controleEstoque where id_transf='''+qrCategoriaManter.fieldbyname('id_transf').AsString+'''',0,0);
        qrCategoriaManter.Next;
      end;
      btnConsRe.Click;
      goto x;
    end
    else

    if(qrAcoes.fieldbyname('descricao').AsString='TRANSFERENCIA')then
    begin
      msql(qrE,'select * from controleEstoque where cd=1 and hora='''+qrAcoes.fieldbyname('hora').AsString+'''and descricao=''TRANSFERENCIA''',0,1);
     { inserirControleEstoque(qrManterProduto,qrE.fieldbyname('caixa').AsString,
      data,'ESTORNO: TRANSFERENCIA',
      qrE.fieldbyname('produto').AsString,'0',
      qrE.fieldbyname('creditoQtd').AsString,
      '0',qrE.fieldbyname('creditoPeso').AsString,'0',
      qrE.fieldbyname('id_usuario').AsString,'1',qrE.fieldbyname('obs').AsString); }
      idPara:= qrE.fieldbyname('id').AsString;
      caixaPara:= qrE.fieldbyname('caixa').AsString;

      msql(qrE,'select * from controleEstoque where cd=0 and hora='''+qrAcoes.fieldbyname('hora').AsString+''' and descricao=''TRANSFERENCIA''',0,1);

     { inserirControleEstoque(qrManterProduto,qrE.fieldbyname('caixa').AsString,
      data,'ESTORNO: TRANSFERENCIA',
      qrE.fieldbyname('produto').AsString,qrE.fieldbyname('debitoQtd').AsString,
      '0',
      qrE.fieldbyname('debitoPeso').AsString,'0','1',
      qrE.fieldbyname('id_usuario').AsString,'1',qrE.fieldbyname('obs').AsString); }

      msql(qrManterProduto,'delete from transfProduto where id_est='''+qrE.fieldbyname('id').AsString+'''',0,0);
      idDe:= qrE.fieldbyname('id').AsString;
      caixaDe:= qrE.fieldbyname('caixa').AsString;
      msql(qrManterProduto,'insert into estorno values (null,''TRANSFERENCIA'','''+data+''',now(),'''+idUsuario+''','''+caixaDe+''','''+caixaPara+''','''+qrE.fieldbyname('produto').asString+''','''+qrE.fieldbyname('debitoQtd').AsString+''','''+UpperCase(motivo)+''',null)',0,0);
      msql(qrManterProduto,'delete from controleEstoque where id='''+idDe+'''',0,0);
      msql(qrManterProduto,'delete from controleEstoque where id='''+idPara+'''',0,0);
    end
    else
    begin
      if (qrAcoes.fieldbyname('cd').AsString='0')then
      begin
        {inserirControleEstoque(qrManterProduto,qrAcoes.fieldbyname('caixa').AsString,
        data,'ESTORNO: '+qrAcoes.fieldbyname('descricao').AsString,
        qrAcoes.fieldbyname('produto').AsString,qrAcoes.fieldbyname('debitoQtd').AsString,
        '0',qrAcoes.fieldbyname('debitoPeso').AsString,'0','1',
        qrAcoes.fieldbyname('id_usuario').AsString,'1',qrAcoes.fieldbyname('obs').AsString);}

        msql(qrManterProduto,'insert into estorno values (null,'''+qrAcoes.fieldbyname('descricao').AsString+''','''+data+''',now(),'''+idUsuario+''','''+qrAcoes.fieldbyname('caixa').AsString+''',null,'''+qrAcoes.fieldbyname('produto').asString+''','''+qrAcoes.fieldbyname('debitoQtd').AsString+''','''+UpperCase(motivo)+''',null)',0,0);

        msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrAcoes.fieldbyname('produto').asString+'''',0,1);
        if qrBalde.RecordCount > 0 then
        begin
          v:= FormatFloat('00',StrToFloat(qrAcoes.fieldbyname('debitoQtd').AsString)* StrToFloat(qrBalde.fieldbyname('quantidade').AsString));
          if v='' then v:='0';
         { inserirControleEstoque(qrManterProduto,qrAcoes.fieldbyname('caixa').AsString,
          data,'ESTORNO: '+qrAcoes.fieldbyname('descricao').AsString,
          qrBalde.fieldbyname('produto').AsString,v,
          '0',qrAcoes.fieldbyname('debitoPeso').AsString,'0','1',
          qrAcoes.fieldbyname('id_usuario').AsString,'1',qrAcoes.fieldbyname('obs').AsString); }

          msql(qrManterProduto,'insert into estorno values (null,'''+qrAcoes.fieldbyname('descricao').AsString+''','''+data+''',now(),'''+idUsuario+''','''+qrAcoes.fieldbyname('caixa').AsString+''',null,'''+qrBalde.fieldbyname('produto').asString+''','''+v+''','''+UpperCase(motivo)+''',null)',0,0);

        end;
      end
      else
      begin
      if (qrAcoes.fieldbyname('cd').AsString='1')then

        // if (qrAcoes.fieldbyname('descricao').AsString='VENDAS')then
      //   BEGIN
          msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrAcoes.fieldbyname('produto').asString+'''',0,1);
          if qrBalde.RecordCount > 0 then
          begin
             v:= FormatFloat('00',StrToFloat(qrAcoes.fieldbyname('creditoQtd').AsString)* StrToFloat(qrBalde.fieldbyname('quantidade').AsString));
            if v='' then v:='0';
          {inserirControleEstoque(qrManterProduto,qrAcoes.fieldbyname('caixa').AsString,
          data,'ESTORNO: '+qrAcoes.fieldbyname('descricao').AsString,
          qrBalde.fieldbyname('produto').AsString,
          '0',v,
          '0',qrAcoes.fieldbyname('creditoPeso').AsString,'0',qrAcoes.fieldbyname('id_usuario').AsString,'1',qrAcoes.fieldbyname('obs').AsString);}

          msql(qrManterProduto,'insert into estorno values (null,'''+qrAcoes.fieldbyname('descricao').AsString+''','''+data+''',now(),'''+idUsuario+''','''+qrAcoes.fieldbyname('caixa').AsString+''',null,'''+qrBalde.fieldbyname('produto').asString+''','''+v+''','''+UpperCase(motivo)+''',null)',0,0);

          end;

          {inserirControleEstoque(qrManterProduto,qrAcoes.fieldbyname('caixa').AsString,
          data,'ESTORNO: '+qrAcoes.fieldbyname('descricao').AsString,
          qrAcoes.fieldbyname('produto').AsString,
          '0',qrAcoes.fieldbyname('creditoqtd').AsString,
          '0',qrAcoes.fieldbyname('creditoPeso').AsString,'0',qrAcoes.fieldbyname('id_usuario').AsString,'1',qrAcoes.fieldbyname('obs').AsString); }

          msql(qrManterProduto,'insert into estorno values (null,'''+qrAcoes.fieldbyname('descricao').AsString+''','''+data+''',now(),'''+idUsuario+''','''+qrAcoes.fieldbyname('caixa').AsString+''',null,'''+qrAcoes.fieldbyname('produto').AsString+''','''+qrAcoes.fieldbyname('creditoqtd').AsString+''','''+UpperCase(motivo)+''',null)',0,0);


          end;
      end;
    end;
    msql(qrManterProduto,'delete from controleEstoque where id='''+qrAcoes.fieldbyname('id').AsString+'''',0,0);
    btnConsRe.Click;
    end;
    x:
end;

procedure Testoque.btnConsReClick(Sender: TObject);
begin
  msql(qrAcoes,'select * from controleEstoque inner join usuario on usuario.id=controleEstoque.id_usuario where dataCadastro='''+data+''' and descricao<>''VENDAS'' and descricao<>''ESTORNO DE VENDAS'' and controleEstoque.ativo=1 order by controleEstoque.id desc',0,1);
end;

procedure Testoque.cbProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if rbIncluir.Checked=true then
    begin
      txtQtd.SetFocus;
    end
    else
    if rbBaixa.Checked = true then
    begin
      cbCatBaixa.SetFocus;
      //cbCatBaixa.DroppedDown:=true;
    end
    else
    if rbTransferencia.Checked=true then
    begin
      txtQtd.SetFocus;
    end
    else
    if rbTransferenciaProdutos.Checked=true then
    begin
    cbProdPara.DroppedDown:=true;
      cbProdPara.SetFocus;
    end;
  end;
  if key=#27 then
  begin
    cbCaixaDe.SetFocus;
  end;
end;

procedure Testoque.cbCatBaixaKeyPress(Sender: TObject; var Key: Char);
begin
 if key=#13 then
  begin
      txtObs.SetFocus;
  end;
  if key=#27 then
  begin
    cbProduto.SetFocus;
  end;
end;

procedure Testoque.cbCaixaDeSelect(Sender: TObject);
begin
  if cbProduto.Text<>'' then
    cbProduto.OnSelect(Sender);
end;

procedure Testoque.cbCaixaDeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if (rbIncluir.Checked=true)or(rbBaixa.Checked=true)then
    begin
      cbProduto.SetFocus;
      cbProduto.DroppedDown:=true;
    end
    else
    if (rbTransferencia.Checked=true)then
    begin
    cbCaixaPara.DroppedDown:=true;
      cbCaixaPara.SetFocus;
    end
    else
    if (rbTransferenciaProdutos.Checked=true)then
    begin
        cbCaixaPara.DroppedDown:=true;
      cbCaixaPara.SetFocus;
    end;
  end;
end;

procedure Testoque.cbCaixaParaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if (rbTransferencia.Checked=true) or (rbTransferenciaProdutos.Checked=true)then
    begin
      cbProduto.DroppedDown:=true;
      cbProduto.SetFocus;
    end;
  end;
end;

procedure Testoque.TabSheet2Show(Sender: TObject);
begin
  msql(qrComboProduto,'select id,descricao from produto where ativo=1 order by descricao asc',0,1);
  cbProd2.Items.Clear;
  cbProd2.Items.Add('');
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbProd2.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;
end;

procedure Testoque.BitBtn1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  BitBtn1.Click;
end;

procedure Testoque.cbCaixaSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

procedure Testoque.cbDescSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

procedure Testoque.cbProdSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

procedure Testoque.txtQtdChange(Sender: TObject);
begin
  if txtQtd.Text<>'' then
  begin
    if txtQtdDe.Text='' then txtQtdDe.Text:='0';
    if rbIncluir.Checked=true then
    begin
      txtQtdAt.Text:=FormatFloat('00',StrToInt(txtQtdDe.Text)+StrToInt(txtQtd.Text)) ;
    end
    else
    if cbCatBaixa.Text='SOBRA DE ESTOQUE' THEN
    BEGIN
      txtQtdAt.Text:=FormatFloat('00',StrToInt(txtQtdDe.Text)+StrToInt(txtQtd.Text));
    END
    ELSE
    if (cbCatBaixa.Text='AVARIA')or(cbCatBaixa.Text='CONS. PROPRIO')or(cbCatBaixa.Text='FALTA DE ESTOQUE')then
    begin
      txtQtdAt.Text:=FormatFloat('00',StrToInt(txtQtdDe.Text)-StrToInt(txtQtd.Text));
    END;
  end
  ELSE
  BEGIN
    txtQtdAt.Clear;
  END;
end;

procedure Testoque.txtPesoChange(Sender: TObject);
begin
  if txtPeso.Text<>'' then
  begin
    if txtQtdPara.Text='' then txtQtdPara.Text:='0';
    if rbIncluir.Checked=true then
    begin
      txtPesoAt.Text:=FormatFloat('00',StrToInt(txtQtdPara.Text)+StrToInt(txtPeso.Text)) ;
    end
    else
    if cbCatBaixa.Text='SOBRA DE ESTOQUE' THEN
    BEGIN
      txtPesoAt.Text:=FormatFloat('00',StrToInt(txtQtdPara.Text)+StrToInt(txtPeso.Text)) ;
    END
    ELSE
    if (cbCatBaixa.Text='AVARIA')or(cbCatBaixa.Text='CONS. PROPRIO')or(cbCatBaixa.Text='FALTA DE ESTOQUE')then
    begin
      txtPesoAt.Text:=FormatFloat('00',StrToInt(txtQtdPara.Text)-StrToInt(txtPeso.Text)) ;
    END;
  end
  ELSE
  BEGIN
    txtPesoAt.Clear;
  END;
end;

procedure Testoque.txtQtdKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.SetFocus;
  end;
end;

procedure Testoque.txtPesoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.SetFocus;
  end;
end;

procedure Testoque.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_f2 then
  begin
    cbProduto.DroppedDown:=true;
    cbProduto.SetFocus;
  end;
end;

procedure Testoque.txtObsKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtd.SetFocus;
  end;
end;

procedure Testoque.BitBtn5Click(Sender: TObject);
begin
    with relConsestoque.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT e.hora,e.dataCadastro,e.caixa,e.descricao,e.produto, e.creditoQtd - e.debitoQtd as qtd,u.login');
      sql.add('FROM controleEstoque e inner join usuario u on u.id=e.id_usuario inner join produto p on p.descricao=e.descricao');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where e.ativo=1 and e.caixa='''+cbCaixa.Text+''' and p.ativo=1');
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(dt1.Date)+' Á '+DateToStr(dt2.Date);
      end
      else
      begin
        sql.Add('where e.ativo=1 and p.ativo=1');
         relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(dt1.Date)+' Á '+DateToStr(dt2.Date);
      end;
      if(cbDesc.Text<>'')then
      begin
        sql.Add('and e.descricao='''+cbDesc.Text+'''');
      end;
      if(cbProd2.Text<>'')then
      begin
        sql.Add('and e.produto='''+cbProd2.Text+'''');
        msql(qrCategoriaManter,'select sum(creditoqtd)-sum(debitoqtd)as t from controleestoque where produto='''+cbProd2.Text+''' and dataCadastro>='''+convdt(DateToStr(dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(dt2.Date))+'''',0,1);
        relConsestoque.qtd.Enabled:=true;
        relConsestoque.qtd.Caption:='Quantidade total de produto: '+qrCategoriaManter.fieldbyname('t').AsString;
      end
      else
      begin
        relConsestoque.qtd.Enabled:=false;
      end;
      sql.Add(' and dataCadastro>='''+convdt(DateToStr(dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(dt2.Date))+'''');
      Open;
    end;
    relConsestoque.Preview;
end;

procedure Testoque.saldoAnt;
var sald,saldo:string;
begin

end;

procedure Testoque.txtPesoExit(Sender: TObject);
begin
  if txtQtdPara.Text='' then txtQtdPara.Text:='0';
  if txtPesoPara.Text='' then txtPesoPara.Text:='0';
end;

procedure Testoque.cbCaixaParaSelect(Sender: TObject);
begin
  if cbProduto.Text<>'' then
    cbProduto.OnSelect(Sender);
end;

procedure Testoque.TabSheet2Exit(Sender: TObject);
begin
  qrEstoque.SQL.Clear;
  cbCaixa.ItemIndex:=-1;
  cbProduto.ItemIndex:=-1;
  cbDesc.ItemIndex:=-1;
end;

procedure Testoque.btnInclusaoClick(Sender: TObject);
begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT e.produto,p.precoCompra,p.precoVenda,SUM(e.creditoQtd)-sum(e.debitoQtd) AS qtd,SUM(e.creditoPeso)-sum(e.debitoPeso) AS peso,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttCompra,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttVenda,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))-');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as total');
      Sql.add('from controleEstoque e left join produto p on p.descricao=e.produto');
     if(cbCaixa.Text<>'')then
      begin
        sql.Add('where e.ativo=1 and caixa='''+cbCaixa.Text+''' and e.descricao=''INCLUIR PRODUTO''');
        relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
      end
      else
      begin
        sql.Add('where e.ativo=1 and e.descricao=''INCLUIR PRODUTO''');
        relConsestoque2.qrCaixa.Caption:='Caixa: TODOS      Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
      end;
      if(cbProd2.Text<>'')then
      begin
        sql.Add('and produto='''+cbProd2.Text+'''');
      end;
      sql.Add(' and e.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and e.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  group by e.produto,p.precoCompra,p.precoVenda order by e.produto asc');

      Open;
        end;
  relConsEstoque2.QRLabel20.Caption:='Relatório de Geral de Produtos Incluídos';
 relConsestoque2.Preview;


end;

procedure Testoque.cbProd2Select(Sender: TObject);
begin
  if cbProd2.Text<>'' then
  begin
    BitBtn1.Click;
  end;
end;

procedure Testoque.cbProd2Exit(Sender: TObject);
begin
    BitBtn1.Click;
end;

procedure Testoque.btnBaixaClick(Sender: TObject);
begin
   with relConsestoque.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT obs,dataCadastro,caixa,e.descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque e inner join produto p on p.descricao=e.produto, (SELECT @debito_credito := 0, @saldo := 0) as vars');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where e.ativo=1 and p.ativo=1 and caixa='''+cbCaixa.Text+''' and descricao in(''FALTA DE ESTOQUE'',''AVARIA'',''SOBRA DE ESTOQUE'',''CONS. PROPRIO'')');
      end
      else
      begin
        sql.Add('where e.ativo=1 and p.ativo=1 and  e.descricao in(''FALTA DE ESTOQUE'',''AVARIA'',''SOBRA DE ESTOQUE'',''CONS. PROPRIO'')');
      end;
      if(cbProd2.Text<>'')then
      begin
        sql.Add('and produto='''+cbProd2.Text+'''');
      end;
      sql.Add(' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY dataCadastro,descricao,produto) AS extrato');

      sql.add('union all');
      sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
      Open;
    end;
    if(cbCaixa.Text<>'')then
    begin
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
    end
    else
    begin
      relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
    end;
    saldoAnt;
    relConsestoque.Preview;
end;

procedure Testoque.btnTtClick(Sender: TObject);
begin
  consultaEstoque.showmodal;
end;

procedure Testoque.uAtClick(Sender: TObject);
begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''RECEBIMENTOS FIADO''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
    end
    ELSE
if naoPodeInserir = false then
begin
  baixa.data:=data;
  baixa.idUsuario:=idUsuario;
  baixa.showmodal;
end
else
begin
  ShowMessage('Caixa já encerrado e transmitido');
end;
end;

procedure Testoque.dt1Change(Sender: TObject);
begin
    BitBtn1.Click;
end;

procedure Testoque.dt2Change(Sender: TObject);
begin
    BitBtn1.Click;
end;

procedure Testoque.AtivarProdutos1Click(Sender: TObject);
begin
  ativarDesativarProduto.showmodal;
end;

procedure Testoque.btnGClick(Sender: TObject);
begin
 if(cbV.Text<>'')and (cbCategoria.Text<>'')and(txtProduto.Text<>'')and(txtPrecoVenda.Text<>'')and(txtPrecoCompra.Text<>'')then
    begin
      msql(qrManterProduto,'select descricao from produto where  descricao='''+txtProduto.Text+'''',0,1);
      if qrManterProduto.RecordCount > 0 then
      begin
        ShowMessage('Produto já Existe ou Já foi excluído');
      end
      else
      begin
        msql(qrManterProduto,'insert into produto values(null,'''+idCategoria+''', '''+RemoveAcento(trim(txtProduto.Text))+''',''1'','''+cbV.Text+''','''+Tiravirgula(txtPrecoCompra.Text)+''','''+Tiravirgula(txtPrecoVenda.Text)+''',null,null)',0,0);
        limparProduto('Produto inserido com sucesso');
      end;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
end;

procedure Testoque.btnExClick(Sender: TObject);
begin
  if txtIdProduto.Text<>'' then
  begin
    msql(qrManterProduto,'update produto set ativo=0 where id='''+txtIdProduto.Text+'''',0,0);
 btnConsultarProduto.Click;
    limparProduto('Produto excluído com sucesso');
  end
  else
  begin
    ShowMessage('Selecione um produto');
  end;
end;

procedure Testoque.rbTransferenciaProdutosClick(Sender: TObject);
begin
  label15.Visible:=true;
  cbProdPara.Visible:=true;
  txtPComp.Clear;
  txtPVenda.Clear;
  txtQtd.Clear;
  txtQtdde.Clear;
  txtQtdpara.Clear;
  Label3.Visible:=false;
  cbCatBaixa.Visible:=false;
  txtObs.Visible:=false;
  Label4.Visible:=true;
  cbCaixaPara.Visible:=true;
  txtQtd.Top:=148;
  txtQtdAt.Top:=100;
  txtqtdDe.EditLabel.Caption:='QTD. De';
  txtqtdPara.EditLabel.Caption:='QTD. Para';
  btnCadastrar.Top:=247;
  btnConsRe.Top:=289;
  txtQtdAt.Visible:=false;
  txtPesoAt.Visible:=false;
  txtQtdDe.Visible:=true;
  txtPesoDe.Visible:=false;
    txtPeso.Visible:=false;
  txtQtdPara.Visible:=true;
  txtPesoPara.Visible:=false;
  txtPComp.Visible:=false;
  txtPVenda.Visible:=false;
end;

procedure Testoque.cbProdParaKeyPress(Sender: TObject; var Key: Char);
begin
 if key=#13 then
 begin
  txtQtd.SetFocus;
  end;
end;

procedure Testoque.cbProdParaSelect(Sender: TObject);
begin
  msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaDe.Text+''' and produto='''+cbProduto.Text+''' and ativo=1',0,1);
  txtQtdDe.Text:=qrTransf.fieldbyname('qtd').AsString;
  txtPesoDe.Text:=qrTransf.fieldbyname('peso').AsString;
  if txtQtdDe.Text='' then txtQtdDe.Text:='0';
  if txtPesoDe.Text='' then txtPesoDe.Text:='0';

  msql(qrTransf,'select sum(creditoQtd)-sum(debitoQtd)as qtd,sum(creditoPeso)-sum(debitoPeso)as peso from controleEstoque where caixa='''+cbCaixaPara.Text+''' and produto='''+cbProdPara.Text+''' and ativo=1',0,1);
  txtQtdPara.Text:=qrTransf.fieldbyname('qtd').AsString;
  txtPesoPara.Text:=qrTransf.fieldbyname('peso').AsString;
  if txtQtdPara.Text='' then txtQtdPara.Text:='0';
  if txtPesoPara.Text='' then txtPesoPara.Text:='0';


  msql(qrTransf,'select precoCompra,precoVenda from produto where descricao='''+cbProduto.Text+''' and ativo=1',0,1);
  if qrTransf.RecordCount = 0 then
  begin
    msql(qrTransf,'select precoCompra,precoVenda from combo where descr='''+cbProduto.Text+''' ',0,1);
  end;
  txtPComp.Text:=qrTransf.fieldbyname('precoCompra').AsString;
  txtPVenda.Text:=qrTransf.fieldbyname('precoVenda').AsString;
end;
function AnsiStartsText(const ASubText, AText: string): Boolean;
begin
  Result := AnsiSameText(Copy(AText, 1, Length(ASubText)), ASubText);
end;
procedure Testoque.cbProdutoChange(Sender: TObject);
var
  I: Integer;
  TextoFiltrado: string;
begin
  // Filtra os itens com base no texto digitado
  TextoFiltrado := cbProduto.Text;

    for I := 0 to cbProduto.Items.Count - 1 do
    begin
 if AnsiStartsText(TextoFiltrado, cbProduto.Items[I]) then
        cbProduto.SetFocus;
    end;

  cbProduto.DroppedDown := True;
  cbProduto.SelStart := Length(TextoFiltrado);

end;

end.
