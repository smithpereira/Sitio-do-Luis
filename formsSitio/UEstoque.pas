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
    cbProd: TComboBox;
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
    BitBtn6: TBitBtn;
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
    txtSaldoAnterior: TLabeledEdit;
    txtQtdAtual: TLabeledEdit;
    txtQtdFinal: TLabeledEdit;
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
  private
     idCategoria,idProduto,idProdutoReg:string;
  public
    idUsuario,data:string;

  end;

var
  estoque: Testoque;

implementation

uses Biblioteca, Udm, UrelEstoque, DateUtils, uRelControle4,
  uRelConsEstoqye, UPDV, uRelConsEstoqye2;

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
    msql(qrCategoriaConsultar,'select * from parametros where tipo=''PR'' and ativo=1 and descricao like '''+txtCategoria.Text+'%'' order by descricao',0,1);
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
  msql(qrComboProduto,'select id,descricao from produto  order by descricao asc',0,1);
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
          cbProd.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;
    PageControl1.ActivePageIndex:=0;
end;

procedure Testoque.cbCategoriaSelect(Sender: TObject);
begin
  msql(qrComboCategoria,'select id from categoria where descricao='''+cbCategoria.Text+'''',0,1);
  idCategoria:=qrComboCategoria.fieldbyname('id').AsString;
end;

procedure Testoque.DBGrid2DblClick(Sender: TObject);
begin
  txtProduto.Text:=qrConsultarProduto.fieldbyname('descricao').AsString;
  txtPrecoCompra.Text:=qrConsultarProduto.fieldbyname('precoCompra').AsString;
  txtPrecoVenda.Text:=qrConsultarProduto.fieldbyname('precoVenda').AsString;
  txtIdProduto.Text:=qrConsultarProduto.fieldbyname('id').AsString;
  idCategoria:=qrConsultarProduto.fieldbyname('id_categoria').AsString;
  cbCategoria.ItemIndex := cbCategoria.items.IndexOf(qrConsultarProduto.fieldbyname('categoria').AsString);
end;

procedure Testoque.btnConsultarProdutoClick(Sender: TObject);
begin
  msql(qrConsultarProduto,'select p.id_categoria,p.precoCompra,p.precoVenda,p.id,p.descricao ,c.descricao as categoria from produto p inner join categoria c on p.id_categoria =c.id where p.ativo=1 order by p.descricao',0,1);
end;

procedure Testoque.BitBtn4Click(Sender: TObject);
begin
  if (cbCategoria.Text<>'')and(txtProduto.Text<>'')and(txtIdProduto.Text<>'')then
  begin
    msql(qrManterProduto,'update produto set descricao='''+RemoveAcento(trim(txtProduto.Text))+''',id_categoria='''+idCategoria+''',precoCompra='''+Tiravirgula(txtPrecoCompra.Text)+''',precoVenda='''+Tiravirgula(txtPrecoVenda.Text)+''' where id='''+txtIdProduto.Text+'''',0,0);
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
  msql(qrConsultarProduto,'select p.id_categoria,p.precoCompra,p.precoVenda,p.id,p.descricao ,c.descricao as categoria from produto p inner join categoria c on p.id_categoria =c.id where p.ativo=1 order by p.descricao',0,1);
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

begin
  if txtPeso.Text='' then txtPeso.Text:='0';
  if rbTransferencia.Checked=true then
  begin
    if (cbCaixaDe.Text<>'')and(cbCaixaPara.Text<>'')and(cbProduto.Text<>'')and(txtQtd.Text<>'')then
    begin
      inserirControleEstoque(qrRegistrar,cbCaixaPara.Text,
      data,'TRANSFERENCIA',
      cbProduto.Text,txtQtd.Text,'0',
      txtPeso.Text,'0','1',idUsuario,'1','');

      inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
      data,'TRANSFERENCIA',
      cbProduto.Text,'0',txtQtd.Text,
      '0',txtPeso.Text,'0',idUsuario,'1','');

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
      txtPeso.Text,'0','1',idUsuario,'1','');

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
      if (cbCatBaixa.Text='AVARIA')or(cbCatBaixa.Text='CONS. PROPRIO')or(cbCatBaixa.Text='FALTA DE ESTOQUE')then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,cbCatBaixa.Text,
        cbProduto.Text,'0',txtQtd.Text,
        '0',txtPeso.Text,'0',idUsuario,'1','');
        txtQtd.Clear;
        txtPeso.Clear;
        txtObs.Clear;
        cbCatBaixa.ItemIndex:=-1;
        cbProduto.DroppedDown:=true;
        cbProduto.SetFocus;
      end
      else
      if (cbCatBaixa.Text='SOBRA DE ESTOQUE')then
      begin
        inserirControleEstoque(qrRegistrar,cbCaixaDe.Text,
        data,cbCatBaixa.Text,
        cbProduto.Text,txtQtd.Text,'0',txtPeso.Text,
        '0','1',idUsuario,'1','');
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
end;

procedure Testoque.txtPrecoVendaKeyPress(Sender: TObject; var Key: Char);
begin
 if key=#13 then
  begin
    if (cbCategoria.Text<>'')and(txtProduto.Text<>'')and(txtPrecoVenda.Text<>'')and(txtPrecoCompra.Text<>'')then
    begin
      msql(qrManterProduto,'select descricao from produto where  descricao='''+txtProduto.Text+'''',0,1);
      if qrManterProduto.RecordCount > 0 then
      begin
        ShowMessage('Produto já Existe ou Já foi excluído');
      end
      else
      begin
        msql(qrManterProduto,'insert into produto values(null,'''+idCategoria+''', '''+RemoveAcento(trim(txtProduto.Text))+''',''1'','''+Tiravirgula(txtPrecoCompra.Text)+''','''+Tiravirgula(txtPrecoVenda.Text)+''')',0,0);
        limparProduto('Produto inserido com sucesso');
      end;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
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
  txtQtd.Top:=136;
  txtPeso.Top:=136;
  txtQtdAt.Top:=186;
  txtPesoAt.Top:=186;
  txtqtdDe.EditLabel.Caption:='QTD. De';
  txtqtdPara.EditLabel.Caption:='QTD. Para';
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
  msql(qrComboProduto,'select id,descricao from produto  order by descricao asc',0,1);
  cbProduto.Items.Clear;
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
          qrComboProduto.Next;
        end;
    end;
end;

procedure Testoque.BitBtn1Click(Sender: TObject);
var saldAnt,saldo:string;
begin
 if (cbCaixa.Text<>'')and(cbDesc.Text<>'') then
  begin
    with qrEstoque do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and descricao='''+cbDesc.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null,null, null, null, null,null, @saldo');
      Open;
    end;
  end
  else
 if (cbCaixa.Text<>'')and(cbProd.Text<>'') then
  begin
    with qrEstoque do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and produto='''+cbProd.text+'''  and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null,null, null, null, null,null, @saldo');

      Open;
    end;
  end
  else
 if (cbCaixa.Text<>'')and(cbProd.Text<>'')and(cbDesc.Text<>'') then
  begin
    with qrEstoque do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and produto='''+cbProd.text+''' and descricao='''+cbDesc.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''    ORDER BY caixa,produto,descricao) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null,null, null, null, null,null, @saldo');

      Open;
    end;
  end;

end;

procedure Testoque.DBGrid1DblClick(Sender: TObject);
var saldo,saldAnt,whereAnt,where:string;
begin
  if (cbcaixa.Text<>'')and(cbProd.Text<>'')then
  begin
    msql(qrCategoriaManter,'select sum(creditoQtd)-sum(debitoQtd) as c from controleEstoque where caixa='''+cbcaixa.Text+''' and produto='''+cbprod.Text+''' and dataCadastro<'''+convdt(DateToStr(dt1.Date))+'''',0,1);
    saldAnt:=qrCategoriaManter.fieldbyname('c').AsString;
    msql(qrCategoriaManter,'select  sum(creditoQtd)-sum(debitoQtd) as d from controleEstoque  where caixa='''+cbcaixa.Text+''' and produto='''+cbprod.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''',0,1);
    saldo:=qrCategoriaManter.fieldbyname('d').AsString;

    if saldAnt='' then begin saldAnt:='0'; end;
    txtSaldoAnterior.text:=saldAnt;

    if saldo='' then begin saldo:='0'; end;
    txtQtdAtual.text:=saldo;

    txtQtdFinal.Text:=FormatFloat('00',StrToInt(saldAnt)+StrToInt(saldo));
  end;
end;

procedure Testoque.BitBtn2Click(Sender: TObject);
var saldAnt,saldo:string;
begin
  if (cbCaixa.Text='')and(cbProd.Text='') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso  from controleEstoque group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='TODOS';
  end
  else
  if (cbCaixa.Text<>'')and(cbProd.Text='') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso from controleEstoque where caixa='''+cbCaixa.Text+''' group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
  end
  else
  if (cbCaixa.Text<>'')and(cbProd.Text<>'') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso from controleEstoque where produto='''+cbProd.Text+''' group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
  end;
 relConsestoque2.Preview;

end;

procedure Testoque.DBGrid5DblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrManterProduto,'update controleEstoque set ativo=0 where caixa='''+qrAcoes.fieldbyname('caixa').AsString+''' and id='''+qrAcoes.fieldbyname('id').AsString+'''',0,0);
    btnConsRe.Click;
  end;

end;

procedure Testoque.btnConsReClick(Sender: TObject);
begin
  msql(qrAcoes,'select * from controleEstoque where dataCadastro='''+data+''' and descricao<>''VENDAS'' and descricao<>''ESTORNO DE VENDAS'' and ativo=1 order by id desc',0,1);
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
      cbCatBaixa.DroppedDown:=true;
    end
    else
    if rbTransferencia.Checked=true then
    begin
      txtQtd.SetFocus;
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
      cbCaixaPara.SetFocus;
    end;
  end;
end;

procedure Testoque.cbCaixaParaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if (rbTransferencia.Checked=true)then
    begin
      cbProduto.SetFocus;
    end;
  end;
end;

procedure Testoque.TabSheet2Show(Sender: TObject);
begin
  msql(qrComboProduto,'select id,descricao from produto  order by descricao asc',0,1);
  cbProd.Items.Clear;
  cbProd.Items.Add('');
  with qrComboProduto do
    begin
      while not qrComboProduto.Eof do
        begin
          cbProd.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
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
    txtPeso.SetFocus;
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
 if (cbCaixa.Text<>'')and(cbDesc.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and descricao='''+cbDesc.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');
          Open;
        end;
        saldoAnt;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
        relConsestoque.Preview;
      end
      else
     if (cbCaixa.Text<>'')and(cbProd.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and produto='''+cbProd.text+'''  and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');

          Open;
        end;
        saldoAnt;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
        relConsestoque.Preview;
      end
      else
     if (cbCaixa.Text<>'')and(cbProd.Text<>'')and(cbDesc.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where  dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''    ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');

          Open;
        end;
        saldoAnt;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
        relConsestoque.Preview;
      end;
end;

procedure Testoque.saldoAnt;
var sald,saldo:string;
begin
  with relConsEstoque.qr do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select sum(creditoQtd)-sum(debitoQtd) as saldAnt from controleEstoque where caixa='''+cbCaixa.Text+''' and produto='''+cbProd.Text+''' and dataCadastro<'''+convdt(DateToStr(Dt1.Date))+'''');
    Open;
  end;
  sald:=relConsEstoque.qr.fieldbyname('saldAnt').AsString;
  if sald='' then sald:='0';
  with relConsEstoque.qr do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select sum(creditoQtd)-sum(debitoQtd) as saldAnt from controleEstoque where caixa='''+cbCaixa.Text+''' and produto='''+cbProd.Text+''' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' ');
    Open;
  end;
  saldo:=relConsEstoque.qr.fieldbyname('saldAnt').AsString;
  if saldo='' then saldo:='0';
  relConsEstoque.qrSaldoAnt.Caption:=sald;
  relConsEstoque.qrSaldo.Caption:=FormatFloat('00',StrToFloat(sald)+StrToFloat(saldo));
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

end.
