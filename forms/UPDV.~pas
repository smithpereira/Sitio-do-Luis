unit UPDV;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, ZConnection,ShellApi,
  VDOBasePrinter, VDOCaPrinter, Mask;

type
  Tpdv = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrProduto: TZQuery;
    qrEstoque: TZQuery;
    qrConsultar: TZQuery;
    DataSource1: TDataSource;
    qrTotalVendas: TZQuery;
    qrAcao: TZQuery;
    qrQtdAtual: TZQuery;
    pgControl: TPageControl;
    tabVNormais: TTabSheet;
    tabEst: TTabSheet;
    GroupBox1: TGroupBox;
    txtPrecoVenda: TLabeledEdit;
    txtQtdAtual: TLabeledEdit;
    txtQtd: TLabeledEdit;
    txtDesconto: TLabeledEdit;
    btnOutros: TBitBtn;
    btnDinheiro: TBitBtn;
    btnLimpar: TBitBtn;
    btnRFiado: TBitBtn;
    cbImp: TCheckBox;
    DBGrid1: TDBGrid;
    tabMD: TTabSheet;
    TabSheet5: TTabSheet;
    txtTotalPagar: TLabeledEdit;
    gridMovDiversos: TDBGrid;
    DBGrid2: TDBGrid;
    GroupBox2: TGroupBox;
    txtCV: TLabeledEdit;
    txtTotal: TLabeledEdit;
    rbMaiorIgual: TRadioButton;
    rbMenorIgual: TRadioButton;
    GroupBox3: TGroupBox;
    txtDescricao: TLabeledEdit;
    Label4: TLabel;
    cbCD: TComboBox;
    Label5: TLabel;
    cbCategoria: TComboBox;
    txtValor: TLabeledEdit;
    qrConsulTemp: TZQuery;
    qrConsVendas: TZQuery;
    dsConsVendas: TDataSource;
    DBGrid4: TDBGrid;
    qrItensVenda: TZQuery;
    dsItensVenda: TDataSource;
    btnConsVendas: TBitBtn;
    txtCVSel: TLabeledEdit;
    btnEstornar: TBitBtn;
    DBGrid3: TDBGrid;
    dsForma: TDataSource;
    qrForma: TZQuery;
    BitBtn1: TBitBtn;
    qrMD: TZQuery;
    qrCategoria: TZQuery;
    btnConsMD: TBitBtn;
    dsConsMD: TDataSource;
    qrConsMD: TZQuery;
    txtTotalVenda: TLabeledEdit;
    txtTotalForma: TLabeledEdit;
    LabeledEdit1: TLabeledEdit;
    mCE: TMenuItem;
    mCC: TMenuItem;
    mFM: TMenuItem;
    Parmetros1: TMenuItem;
    mR: TMenuItem;
    ControledeVendas1: TMenuItem;
    qrContador: TZQuery;
    txtDataEncerra: TMaskEdit;
    txtCaixaFC: TEdit;
    txtSaldAnt: TLabeledEdit;
    txtRecV: TLabeledEdit;
    txtRecMD: TLabeledEdit;
    txtDespMD: TLabeledEdit;
    txtDin: TLabeledEdit;
    txtCCred: TLabeledEdit;
    txtCDeb: TLabeledEdit;
    txtFia: TLabeledEdit;
    txtDescon: TLabeledEdit;
    recFiadoDinheiro: TLabeledEdit;
    txtRecFiD: TLabeledEdit;
    txtRecFiC: TLabeledEdit;
    txtTransfD: TLabeledEdit;
    txtTransfC: TLabeledEdit;
    txtSald: TLabeledEdit;
    txtFinalEnc: TLabeledEdit;
    txtDiferenca: TLabeledEdit;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn2: TBitBtn;
    txtTotalDesconto: TLabeledEdit;
    qrEncerra: TZQuery;
    qrBalde: TZQuery;
    mCU: TMenuItem;
    qrMaxExtrato: TZQuery;
    txtProduto: TLabeledEdit;
    DBGrid5: TDBGrid;
    dsProduto: TDataSource;
    qrProd: TZQuery;
    Label1: TLabel;
    cbFuncionario: TComboBox;
    ControleFuncionrio1: TMenuItem;
    qrMaxIdMD: TZQuery;
    qrConsFunc: TZQuery;
    Backup1: TMenuItem;
    Timer1: TTimer;
    BitBtn4: TBitBtn;
    Transmisso1: TMenuItem;
    tabMesas: TTabSheet;
    DBGrid6: TDBGrid;
    txtTotalPagarMesa: TLabeledEdit;
    cbImpMesa: TCheckBox;
    BitBtn5: TBitBtn;
    GroupBox4: TGroupBox;
    txtPrecoVendaMesa: TLabeledEdit;
    txtQtdAtMesa: TLabeledEdit;
    txtQtdMesa: TLabeledEdit;
    txtDescMesa: TLabeledEdit;
    txtProdMesa: TLabeledEdit;
    txtMesa: TLabeledEdit;
    txtNome: TLabeledEdit;
    txtPeso: TLabeledEdit;
    DBGrid7: TDBGrid;
    btnDinheiroMesa: TBitBtn;
    btnLimparMesa: TBitBtn;
    btnRFiadoMesa: TBitBtn;
    BitBtn6: TBitBtn;
    btnAbrir: TBitBtn;
    qrMesa: TZQuery;
    qrConsultarMesa: TZQuery;
    qrTotalVendasMesa: TZQuery;
    DataSource2: TDataSource;
    qrProdMesa: TZQuery;
    DataSource3: TDataSource;
    Button1: TButton;
    txtCC: TLabeledEdit;
    txtCd: TLabeledEdit;
    txtDesc: TLabeledEdit;
    txtFiado: TLabeledEdit;
    txtDinheiro: TLabeledEdit;
    txtValorPago: TLabeledEdit;
    txtTroco: TLabeledEdit;
    lbCliente: TLabel;
    txtDescontoP: TLabeledEdit;
    qrConsulTemp2: TZQuery;
    txtVPMesa: TLabeledEdit;
    txtTrocoM: TLabeledEdit;
    txtDM: TLabeledEdit;
    txtCCM: TLabeledEdit;
    txtCDM: TLabeledEdit;
    txtDescM: TLabeledEdit;
    txtFM: TLabeledEdit;
    lbClienteM: TLabel;
    btnD: TBitBtn;
    BitBtn7: TBitBtn;
    Timer2: TTimer;
    ConfigTickets1: TMenuItem;
    qrConfig: TZQuery;
    qrC: TZQuery;
    qrFin: TZQuery;
    qrFin2: TZQuery;
    ConfigF111: TMenuItem;
    qrF11: TZQuery;
    Timer3: TTimer;
    qrM: TZQuery;
    Label6: TLabel;
    qrP1: TZQuery;
    ConfigCombo1: TMenuItem;
    cbEvento: TCheckBox;
    cbEventoVendas: TCheckBox;
    Zedelivery1: TMenuItem;
    tabZe: TTabSheet;
    BitBtn8: TBitBtn;
    qrZe: TZQuery;
    dsZe: TDataSource;
    DBGrid8: TDBGrid;
    Button2: TButton;
    btnEditar: TButton;
    Edit1: TEdit;
    txtZe: TEdit;
    Button3: TButton;
    Button4: TButton;
    DataSource4: TDataSource;
    DataSource5: TDataSource;
    txtTTPan: TLabeledEdit;
    VDOCaPrinter3: TVDOCaPrinter;
    VDOCaPrinter2: TVDOCaPrinter;
    DSCat: TDataSource;
    qrCat: TZQuery;
    Button5: TButton;
    Button6: TButton;
    txtDataZe: TMaskEdit;
    nomeArq: TEdit;
    qrt: TZQuery;
    qrt2: TZQuery;
    Button7: TButton;
    qrConfigPack: TZQuery;
    qrPack: TZQuery;
    Button8: TButton;
    qrEC: TZQuery;
    AtualizarResgatarServidor1: TMenuItem;
    qrAcaoServ: TZQuery;
    CadastrodeMotivos1: TMenuItem;
    Button9: TButton;
    qrExistP: TZQuery;
    qrTr: TZQuery;
    cc: TMenuItem;
    qrCaixa: TZQuery;
    CadastrodeCo1: TMenuItem;
    btnTime: TButton;
    qrTime: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure txtQtdKeyPress(Sender: TObject; var Key: Char);
    procedure consultarVendas;
    procedure btnLimparClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure txtDescontoKeyPress(Sender: TObject; var Key: Char);
    procedure btnDinheiroClick(Sender: TObject);
    procedure tabVNormaisShow(Sender: TObject);
    procedure btnOutrosClick(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure btnConsVendasClick(Sender: TObject);
    procedure txtCVChange(Sender: TObject);
    procedure txtTotalChange(Sender: TObject);
    procedure btnEstornarClick(Sender: TObject);
    procedure DBGrid4DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbCDKeyPress(Sender: TObject; var Key: Char);
    procedure cbCategoriaKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescricaoKeyPress(Sender: TObject; var Key: Char);
    procedure txtValorKeyPress(Sender: TObject; var Key: Char);
    procedure btnConsMDClick(Sender: TObject);
    procedure gridMovDiversosDblClick(Sender: TObject);
    procedure mCEClick(Sender: TObject);
    procedure btnRFiadoClick(Sender: TObject);
    procedure Parmetros1Click(Sender: TObject);
    procedure ControledeVendas1Click(Sender: TObject);
        function centraliza(texto: String; tamanho: Integer): String;
    procedure atualizarEncerra;
    procedure TabSheet5Show(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure txtFinalEncChange(Sender: TObject);
    procedure txtFinalEncKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure txtDiferencaChange(Sender: TObject);
    procedure mCCClick(Sender: TObject);
    procedure mCUClick(Sender: TObject);
    procedure mRClick(Sender: TObject);
    procedure mFMClick(Sender: TObject);
    procedure carregarParametros;
    procedure txtProdutoChange(Sender: TObject);
    procedure DBGrid5KeyPress(Sender: TObject; var Key: Char);
    procedure txtProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure limpar;
    procedure cbCategoriaExit(Sender: TObject);
    procedure cbFuncionarioKeyPress(Sender: TObject; var Key: Char);
    procedure ControleFuncionrio1Click(Sender: TObject);
    procedure tabMDShow(Sender: TObject);
    procedure txtDescontoExit(Sender: TObject);
    procedure Backup1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure btnAbrirClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure btnRFiadoMesaClick(Sender: TObject);
    procedure btnLimparMesaClick(Sender: TObject);
    procedure btnOutrosMesaClick(Sender: TObject);
    procedure consultarVendasMesa;
    procedure txtProdMesaChange(Sender: TObject);
    procedure txtProdMesaKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid7KeyPress(Sender: TObject; var Key: Char);
    procedure txtDescMesaExit(Sender: TObject);
    procedure txtDescMesaKeyPress(Sender: TObject; var Key: Char);
    procedure txtQtdMesaKeyPress(Sender: TObject; var Key: Char);
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure txtPesoKeyPress(Sender: TObject; var Key: Char);
    procedure limparMesa;
    procedure tabEstShow(Sender: TObject);
    procedure rbMaiorIgualClick(Sender: TObject);
    procedure rbMenorIgualClick(Sender: TObject);
    procedure btnDinheiroMesaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cbCategoriaSelect(Sender: TObject);
    procedure Transmisso1Click(Sender: TObject);
    procedure txtCCChange(Sender: TObject);
    procedure txtCdChange(Sender: TObject);
    procedure txtDescChange(Sender: TObject);
    procedure txtFiadoChange(Sender: TObject);
    procedure txtCCKeyPress(Sender: TObject; var Key: Char);
    procedure txtCdKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescKeyPress(Sender: TObject; var Key: Char);
    procedure txtValorPagoChange(Sender: TObject);
    procedure txtFiadoKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescontoPExit(Sender: TObject);
    procedure txtDescontoPKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid6DblClick(Sender: TObject);
    procedure txtVPMesaChange(Sender: TObject);
    procedure txtCCMChange(Sender: TObject);
    procedure txtCCMKeyPress(Sender: TObject; var Key: Char);
    procedure txtCDMChange(Sender: TObject);
    procedure txtCDMKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescMChange(Sender: TObject);
    procedure txtDescMKeyPress(Sender: TObject; var Key: Char);
    procedure txtFMChange(Sender: TObject);
    procedure txtFMKeyPress(Sender: TObject; var Key: Char);
    procedure btnDClick(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure ConfigTickets1Click(Sender: TObject);
    Function GetStateK (Key: integer): boolean;
    procedure ConfigF111Click(Sender: TObject);
    procedure Timer3Timer(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure ConfigCombo1Click(Sender: TObject);
    procedure cbEventoVendasClick(Sender: TObject);
    procedure Zedelivery1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure tabZeShow(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure cbCategoriaZeSelect(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure AtualizarResgatarServidor1Click(Sender: TObject);
    procedure DBGrid3DblClick(Sender: TObject);
    procedure CadastrodeMotivos1Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure ccClick(Sender: TObject);
    procedure btnTimeClick(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
  private
    { Private declarations }    pg,idCategoria:string;
  public
     vendaspor,caixa,data,data2,idUsuario,idCliente,nivel,produto,idProduto,motivo,usuario:string; autorizaEstorno:integer;
     naoPodeInserir,fecha,cbImpressao,cbImpressaoMesa: Boolean;
  end;

var
  pdv: Tpdv;  produto,tipo:string;  evento:integer;

implementation

uses Biblioteca, UFormaPgto,  UPagamentos, UParametros,
  UControleVendas, uRelEncerraCaixa, UControleCliente, UControleUsuario,
  UPreRel, UFechamentoMensal, UControleFuncionario, UEstoque, UBackup,
  StrUtils, UPorcoes, UMesa, uRelatorioMesa, UFormaPgtoMesa, UTransmissao,
  uCliente, UEstornoItens, UPrerel2, uRelMesa, UConfigTicket, UconfigF11,
  UProdutosCombo, UConfigCombo, ULogin, UValidaCombo, UExibirZeDelivery,
  Udm, UMovZe, UPlanilhasImportadas, UConfigPack,
  UAtualizarResgatarServidor, UAlterarFormaPgto, UCadMotivo,
  USelecionarMotivo, USelecionarTipoEstorno, UCaixas, UConexao;

{$R *.dfm}

procedure Tpdv.Fechar1Click(Sender: TObject);
var rp:integer;
begin
  if caixa='FILIAL 2' then
  begin
    with qrM do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select id from mesa where dataCadastro='''+data+''' and sit=''ABERTA''');
      Open;
    end;
    if qrM.RecordCount > 0 then
    begin
      ShowMessage('Existe mesa aberta');
    end
    else
    begin
      Application.Terminate;
    end;
  end
  else
  begin
      Application.Terminate;
  end;
end;

procedure Tpdv.FormShow(Sender: TObject);
begin

  {if usuario = 'LUIS' then
  begin
    btnEditar.Visible:=true;
  end
  else
  begin
    btnEditar.Visible:=false;
  end;}
  msql(qrConfig,'select dtCad from configtick_data where dtCad='''+convdt(DateToStr(now))+''' and caixa='''+caixa+'''',0,1);
  if qrConfig.RecordCount=0 then
  begin
    msql(qrAcao,'delete from contador where caixa='''+caixa+'''',0,0);
 msql(qrAcao,'insert into configtick_data values(null,'''+convdt(DateToStr(now))+''','''+caixa+''')',0,0);
 msql(qrC,'select id,nini from configtick',0,1);
    while not qrC.Eof do
    begin
      msql(qrAcao,'insert into contador values(null,'''+caixa+''','''+qrC.fieldbyname('id').AsString+''','''+qrC.fieldbyname('nini').AsString+''')',0,0);
  qrC.Next;
    end;
  end;
   msql(qrF11,'select ativo from configf11 where caixa='''+caixa+'''',0,1);
  if qrF11.FieldByName('ativo').AsInteger=1 then
  begin
    cbImp.Enabled:=true;
    cbImpMesa.Enabled:=true;
    cbImp.Checked:=true;
  end
  else
  begin
    cbImp.Enabled:=false;
    cbImpMesa.Enabled:=false;
    cbImp.Checked:=false;
  end;

  if(caixa = 'FILIAL 2')then
  begin
    Timer2.Enabled := true;
  end
  else
  begin
        Timer2.Enabled := false;
  end;

  carregarParametros;
  //cbProduto.SetFocus;
  cbFuncionario.Enabled:=false;
  consultarVendas;
end;

procedure Tpdv.cbProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtd.SetFocus;
  end;
end;

procedure Tpdv.txtQtdKeyPress(Sender: TObject; var Key: Char);
var desconto,desc,precoVenda,precoCompra,qtdAtual,qtd,qtdImp,cx:string;
label x;
begin
  if key=#13 then
  begin
   { msql(qrExistP,'select * from itens_vendas_temp where produto ='''+produto+''' and quantidade='''+txtQtd.Text+'''',0,1);
    if(qrExistP.RecordCount > 0)then
    begin
      ShowMessage('Já foi adicionado um produto com essa quantidade e nome. Por favor, adicionar o mesmo produto com quantidade diferente');
      goto x;

    end;
         }


   msql(qrAcao,'select  produto from combo_produto  where combo='''+produto+'''',0,1);
   if(qrAcao.RecordCount > 0)then
   begin
     while(not qrAcao.Eof)do
     begin
       cx:= GetNomeCaixaPaiOrFilho(caixa,qrCaixa);
       msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa='''+cx+'''',0,1);

     {  if caixa='MATRIZ 2' then
       begin
         msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa=''MATRIZ''',0,1);
         cx:='MATRIZ';
       end
       else
       begin
         msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa='''+caixa+'''',0,1);
         cx:=caixa;
       end;
          }


       if(StrToFloat( qrQtdAtual.FieldByName('qtd2').AsString) <= 0)then
       begin
         validaCombo.caixa:=cx;
         validaCombo.combo.Text:=produto;
         validaCombo.Show;
         goto x;
       end;
       qrAcao.Next;
     end;
   end;


    desc:=txtDescontoP.Text;
    if desc='' then desc:='0';
    desconto:=txtDesconto.Text;
    if desconto='' then desconto:='0';
    precoCompra:=qrProd.fieldbyname('precoCompra').AsString;
    if precoVenda='' then precoVenda:='0';
    precoVenda:=txtPrecoVenda.Text;
    if precoVenda='' then precoVenda:='0';
    qtdAtual:=txtQtdAtual.Text;
    if qtdAtual='' then qtdAtual:='0';

    if txtDescontoP.Text<>'' then
    begin
      desconto:=formatfloat('0.00',strtofloat(desc)* StrToFloat(precoVenda)/100);
    end;

    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*StrToFloat(txtQtd.Text));
    end
    else
    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    begin
      qtd:=txtQtd.Text;
    end;
      if (StrToFloat(qtd)> StrToFloat(qtdAtual))then
      begin
        ShowMessage('Quantidade em branco ou Quantidade maior que Atual');
      end
      else
      begin
        msql(qrEstoque,'select c.qtdImpressao from categoria c inner join produto p on p.id_categoria=c.id where p.descricao='''+produto+'''',0,1);
        if qrEstoque.RecordCount <> 0 then
        begin
          qtdImp:=qrEstoque.fieldbyname('qtdImpressao').AsString;
        end
        else
        begin
          {msql(qrEstoque,'select id from produto where descricao='''+produto+''' and id_categoria=20000',0,1);
          if(qrEstoque.RecordCount > 0)then
          begin }
            qtdImp:='1';
          //end;
        end;
        msql(qrEstoque,'insert into itens_vendas_temp values(null,'''+caixa+''','''+produto+''','''+txtqtd.Text+''',''0'','''+Tiravirgula(precoCompra)+''','''+Tiravirgula(precoVenda)+''','''+Tiravirgula(desconto)+''','''+qtdImp+''','''+TimeToStr(now)+''','''+idProduto+''')',0,0);
        limpar;
        idProduto:='';
        consultarVendas;
       end;
       txtDescontop.Clear;
  end;
  if key=#27 then
  begin
    //limpar;               n       b
    txtProduto.SetFocus;
  end;
  x:
end;

procedure Tpdv.consultarVendas;
var tt,qtdTemp,prod,qtdEst:string;
begin
  msql(qrConsultar,'select id,produto,precoVenda,sum(quantidade)as quantidade,sum(desconto)as desconto,sum((precoVenda - desconto)* quantidade)as total,hora from itens_vendas_temp where caixa='''+caixa+''' GROUP BY ID,PRODUTO,PRECOVENDA,HORA order by id desc',0,1);
  msql(qrTotalVendas,'select sum((precoVenda - desconto)* quantidade)as total from itens_vendas_temp where caixa='''+caixa+'''',0,1);
  if qrTotalVendas.RecordCount > 0 then
  begin
     TNumericField(qrConsultar.FieldByName('precoVenda')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('desconto')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('total')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('quantidade')).DisplayFormat := '00';
      tt:=FormatFloat('0.00',StrToFloatDef(qrTotalVendas.fieldbyname('total').AsString,0));
      txtTotalPagar.Text:=tt;
      txtDinheiro.Text:=tt;
  end
  else
  begin
    txtTotalPagar.Text:='0,00';
  end;
{  msql(qrBalde,'select produto from configBalde where descricao='''+produto+'''',0,1);
  if qrBalde.RecordCount > 0 then
  begin
    prod:=qrBalde.fieldbyname('produto').AsString;
  end
  else
  begin
    prod:=produto;
  end;
  msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_temp where produto='''+produto+''' and caixa='''+caixa+'''',0,1);
  qtdTemp:=qrQtdAtual.fieldbyname('qtd').AsString;
  if qtdTemp='' then qtdTemp:='0';
  msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where produto='''+produto+''' and caixa='''+caixa+'''',0,1);
  qtdEst:=qrQtdAtual.fieldbyname('qtd2').AsString;
  if qtdEst='' then qtdEst:='0';
  txtQtdAtual.Text:=FormatFloat('00',StrToFloat(qtdEst)-StrToFloat(qtdTemp)); }
end;

procedure Tpdv.btnLimparClick(Sender: TObject);
begin
  msql(qrAcao,'delete from itens_vendas_temp where caixa='''+caixa+'''',0,0);
  consultarVendas;
  txtCC.OnChange(Sender);
  txtProduto.Clear;
  txtProduto.SetFocus;
end;

procedure Tpdv.DBGrid1DblClick(Sender: TObject);
begin
   msql(qrAcao,'delete from itens_vendas_temp where id='''+qrConsultar.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,0);
   consultarVendas;
  txtCC.OnChange(Sender);
end;

procedure Tpdv.txtDescontoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtd.SetFocus;
  end;
  if key=#27 then
  begin
    txtProduto.Clear;
    txtProduto.SetFocus;
  end;
end;

procedure Tpdv.btnDinheiroClick(Sender: TObject);
label lb;
const
cjustif = #13#97#51;
cl12cpi = #13#77;
Esp =  #13+'P';
EscCR = #13;
Tab8 =#13#68#20;

var teveDesc,fin,total,dinheiro,ccredito,desconto,fiado,cdebito, idVendas,texto,cx,cx1,contador,produto,qtd,cont2:string;  arq:TextFile;   cont,cont25,z1,z:integer;

begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''VENDAS''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
      goto lb;
    end;


  if txtTotalPagar.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto lb; end;

  dinheiro:=txtDinheiro.Text;
  if dinheiro='' then dinheiro:='0';
  ccredito:=txtcc.Text;
  if ccredito='' then ccredito:='0';
  cdebito:=txtCD.Text;
  if cdebito='' then cdebito:='0';
  desconto:=txtDesc.Text;
  if desconto='' then desconto:='0';
  fiado:=txtFiado.Text;
  if fiado='' then fiado:='0';

  total:=FormatFloat('0.00',StrToFloat(dinheiro)+StrToFloat(ccredito)+StrToFloat(cdebito)+StrToFloat(desconto)+StrToFloat(fiado));
  if (StrToFloat(total)<>StrToFloat(txtTotalPagar.Text))then
  begin
   ShowMessage('Valores não conferem com o Total á Pagar'); goto lb;
  end;
  if StrToFloat(desconto) > 0 then
  begin
    teveDesc:='1';
  end
  else
  begin
    teveDesc:='0';
  end;


  if StrToFloat(txtTotalPagar.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto lb; end;

 //INSERIR VENDAS
  if StrToFloat(Fiado)>0 then
  begin
    if idCliente='' then
    begin
      ShowMessage('Cliente é Obrigatório');
      goto lb;
    end
    else
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''','''+idCliente+''',null,null,'''+Tiravirgula(txtTotalPagar.Text)+''',''1'','''','''+teveDesc+''',''0'',''0'','''+IntToStr(evento)+''')');
        ExecSQL;
      end;

      msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
      idVendas:=FormatFloat('00',StrToFloatdef(qrConsulTemp.fieldbyname('cv').AsString,0));
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas_pgto values(null,'''+caixa+''','''+idVendas+''',null,');
        SQL.Add(''''+Tiravirgula(txtFiado.Text)+''',''0'','''+data+''',null,''0'')');
        ExecSQL;
      end;
   end;
  end
  else
  begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''',null,null,null,'''+Tiravirgula(txtTotalPagar.Text)+''',''1'','''','''+teveDesc+''',''0'',''0'','''+IntToStr(evento)+''')');
        ExecSQL
      end;
      msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
      idVendas:=FormatFloat('00',StrToFloatdef(qrConsulTemp.fieldbyname('cv').AsString,0));
  end;

  //inserir forma pgto
    if StrToFloat(dinheiro)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''DINHEIRO'','''+Tiravirgula(dinheiro)+''')',0,0);
   end;
    if StrToFloat(desconto)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''DESCONTO'','''+Tiravirgula(desconto)+''')',0,0);
  end;
    if StrToFloat(ccredito)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''CCREDITO'','''+Tiravirgula(CCredito)+''')',0,0);
  end;
    if StrToFloat(cDebito)>0 then
    begin
  msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''CDEBITO'','''+Tiravirgula(CDebito)+''')',0,0);
    end;
    if StrToFloat(Fiado)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''FIADO'','''+Tiravirgula(Fiado)+''')',0,0);
    end;//baixa estoque

 AssignFile(arq,'COM8');
  texto:=' SITIO DO LUIS                 '+DateToStr(now)+ ' '+TimeToStr(now);

  //inserir itens de vendas
  msql(qrConsulTemp,'select i.*,p.id as idProduto,i.produto from itens_vendas_temp i inner join produto p on p.descricao=i.produto  where i.caixa='''+caixa+'''',0,1);
  {if qrConsulTemp.RecordCount = 0 then
  begin
    msql(qrConsulTemp,'select i.* from itens_vendas_temp i inner join combo c on c.descr=i.produto  where i.caixa='''+caixa+'''',0,1);
  end;  }

  while(not qrConsulTemp.Eof)do
  begin
    if cbImp.Checked=true then
    begin
       if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=1 then
       begin
         for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString)do
         begin
           with VDOCaPrinter2 do
           begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                contador:= 'CV: '+idVendas;
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);
                Replicate(00, 54);
                Font.Size := 12;
                Font.Name := 'Verdana';
               // Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, centraliza('VALE 1',40), True);
                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);

                Previous;
                EndDoc;
            end;
       end;

    end;
    if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=2 then
    begin
      cx1:= GetNomeCaixaPaiOrFilho(caixa,qrCaixa);
      msql(qrContador,'select ct.id_conf,c.sigla,c.obs,ct.cont from contador ct inner join configtick c on ct.id_conf=c.id where ct.caixa='''+cx1+''' and c.id_produto='''+qrConsulTemp.FieldByName('idProduto').AsString+'''',0,1);

      {if caixa='MATRIZ 2' then
      begin
        msql(qrContador,'select ct.id_conf,c.sigla,c.obs,ct.cont from contador ct inner join configtick c on ct.id_conf=c.id where ct.caixa=''MATRIZ'' and c.id_produto='''+qrConsulTemp.FieldByName('idProduto').AsString+'''',0,1);
      end
      else
      begin
        msql(qrContador,'select ct.id_conf,c.sigla,c.obs,ct.cont from contador ct inner join configtick c on ct.id_conf=c.id where ct.caixa='''+caixa+''' and c.id_produto='''+qrConsulTemp.FieldByName('idProduto').AsString+'''',0,1);
      end;
           }


      for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString) do
      begin

      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into porcoes values(null,'''+data+''','''+TimeToStr(now)+''','''+caixa+''','''+IntToStr(cont25)+''',');
        Sql.Add(''''+idVendas+''','''+qrConsulTemp.FieldByName('produto').AsString+''',''PENDENTE'',NULL)');
        ExecSQL;
      end;
        for z1:=1 to 2 do
        begin
          with VDOCaPrinter2 do
          begin
            BeginDoc;
            Font.Size := 8;
            Font.Name := 'Verdana';
            Font.Style := [fsBold];
            cont2:= ''+IntToStr(cont);
            contador:= 'CV: '+idVendas;
            Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
            Print(00,' '+contador,true);


            Replicate(00, 54);

        //   contador2:= '10'+qrx.fieldbyname('id').AsString;
            Font.Size := 12;
            Font.Name := 'Verdana';
            //Print(00,'                                 '+ contador, True);
            Font.Size := 12;
            Font.Name := 'Verdana';

            Print(00, centraliza('VALE 1 - '+qrContador.fieldbyname('sigla').AsString+''+idVendas,40), True);

            Font.Style := [fsBold];
            Font.Size := 18;
            Font.Name := 'Verdana';

            Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);
            Font.Size := 7;
            Font.Name := 'Verdana';

            Print(00,'', True);
            Print(00,qrContador.fieldbyname('obs').AsString, True);

            NewLine(15);

            EndDoc;
          end;
          end;
          cont := cont+1;

                msql(qrAcao,'update contador set cont = '''+IntToStr(cont)+''' where caixa='''+GetNomeCaixaPaiOrFilho(caixa,qrCaixa)+''' and id_conf='''+qrContador.fieldbyname('id_conf').asString+''' ',0,0);
      {
      if caixa='MATRIZ 2' then
      begin
        msql(qrAcao,'update contador set cont = '''+IntToStr(cont)+''' where caixa=''MATRIZ'' and id_conf='''+qrContador.fieldbyname('id_conf').asString+''' ',0,0);
      end
      else
      begin
        msql(qrAcao,'update contador set cont = '''+IntToStr(cont)+''' where caixa=''MATRIZ'' and id_conf='''+qrContador.fieldbyname('id_conf').asString+''' ',0,0);
      end;

      }

     end;
    end;
    end;
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into itens_vendas values(null,'''+caixa+''','''+idVendas+''','''+qrConsulTemp.fieldbyname('produto').asString+''',');
      SQL.Add(''''+qrConsulTemp.fieldbyname('quantidade').asString+''','''+Tiravirgula(qrConsulTemp.fieldbyname('peso').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('precoCompra').asString)+''','''+Tiravirgula(qrConsulTemp.fieldbyname('precoVenda').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('desconto').asString)+''',''1'','''+TimeToStr(now)+''')');
      ExecSQL;
    end;
    cx:= GetNomeCaixaPaiOrFilho(caixa,qrCaixa);
    {if caixa='MATRIZ 2' then
    begin
      cx:='MATRIZ';
    end
    else
    begin
      cx:=caixa;
    end;
        }
    msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*strtofloat(qrConsulTemp.fieldbyname('quantidade').asString));
      inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrBalde.fieldbyname('produto').AsString,
      '0',qtd,
      '0','0','0',idUsuario,'1','', 0,idVendas);
    end;
    msql(qrBalde,'select  produto from combo_produto  where combo='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      while not qrBalde.Eof do
      begin
        inserirControleEstoque(qrAcao,cx,
        data,'VENDAS',
        qrBalde.fieldbyname('produto').AsString,
        '0','1',
        '0','0','0',idUsuario,'1','', 0,idVendas);
        qrBalde.Next;
      end;
    end;



          inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrConsulTemp.fieldbyname('produto').asString,
      '0',qrConsulTemp.fieldbyname('quantidade').asString,
      '0','0','0',idUsuario,'1','', 0,idVendas);


    {msql(qrBalde,'select p.descricao from combo_produto cp inner join produto c on c.id=cp.id_combo inner join produto p on p.id=cp.id_produto where c.descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      while not qrBalde.eof do
      begin
        inserirControleEstoque(qrAcao,cx,
        data,'VENDAS',
        qrBalde.fieldbyname('descricao').AsString,
        '0','1',
        '0','0','0',idUsuario,'1','');
        qrBalde.Next;
      end;
    end; }


    qrConsulTemp.Next;
  end;
  //deletar vendas temp
  btnLimpar.Click;
  //limpar
  idCliente:='';
  txtPrecoVenda.Clear;
  txtValorPago.Clear;
  txtTroco.Clear;
  txtDinheiro.Clear;
  txtCC.Clear;
  txtCd.Clear;
  txtFiado.Clear;
  txtDesc.Clear;
  txtTotalPagar.Clear;
  txtQtdAtual.Clear;
  txtDesconto.Clear;
  txtQtd.Clear;
  txtProduto.Clear;
  txtProduto.SetFocus;
  lbCliente.Visible:=false;
   msql(qrF11,'select ativo from configf11 where caixa='''+caixa+'''',0,1);
  if qrF11.FieldByName('ativo').AsInteger=1 then
  begin
    cbImp.Enabled:=true;
    cbImpMesa.Enabled:=true;
    cbImp.Checked:=true;
  end
  else
  begin
    cbImp.Enabled:=false;
    cbImpMesa.Enabled:=false;
    cbImp.Checked:=false;
  end;
  txtCC.OnChange(Sender);
  lb:
end;

procedure Tpdv.tabVNormaisShow(Sender: TObject);
begin
  txtProduto.SetFocus;
  consultarVendas;
end;

procedure Tpdv.btnOutrosClick(Sender: TObject);
label x;
begin
  if txtTotalPagar.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto x; end;
  if StrToFloat(txtTotalPagar.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto x; end;
  if cbImp.Checked=true then
  begin
    formaPgto.cbIp.Checked:=true;
  end
  else
  begin
    formaPgto.cbIp.Checked:=true;
  end;
  formaPgto.estorno:='0';
  formaPgto.txtTTGeral.Text:=txtTotalPagar.Text;
  formaPgto.idUsuario:=StrToInt(idUsuario);
  formaPgto.data:=data;
  formaPgto.caixa:=caixa;
  formaPgto.showmodal;
  x:
end;

procedure Tpdv.DBGrid2DblClick(Sender: TObject);
var tv,tf:string;
begin
   msql(qrItensVenda,'select id,id_vendas,produto,quantidade,desconto,peso,precoCompra,precoVenda,IF(peso > 0 ,(precoVenda - desconto)* peso,(precoVenda - desconto)* quantidade) as total from itens_vendas  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+''' and ativo=1',0,1);
  TNumericField(qrItensVenda.FieldByName('precoCompra')).DisplayFormat := '0.00';
  TNumericField(qrItensVenda.FieldByName('desconto')).DisplayFormat := '0.00';
  TNumericField(qrItensVenda.FieldByName('precoVenda')).DisplayFormat := '0.00';
  TNumericField(qrItensVenda.FieldByName('peso')).DisplayFormat := '0.00';
  TNumericField(qrItensVenda.FieldByName('total')).DisplayFormat := '0.00';


  msql(qrForma,'select * from formapgto  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,1);
 { msql(qrItensVenda,'select total from itens_vendas  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+''' and ativo=1',0,1);
  tv:=qrItensVenda.fieldbyname('total').AsString;
  if tv='' then tv:='0';
  msql(qrForma,'select sum(valor)from formapgto  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,1);
   }
  txtCVSel.Text:=qrConsVendas.fieldbyname('id').AsString;
end;

procedure Tpdv.btnConsVendasClick(Sender: TObject);
var  sql:string;
begin
  with qrConsVendas do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.mesa,v.nome_mesa,v.id,v.hora, u.login, v.total, c.nome from vendas v inner join usuario u on u.id=v.id_usuario left join cliente c on c.id=v.id_cliente ');
    SQL.Add('where v.caixa='''+caixa+'''  and v.dataCadastro='''+data+'''  and v.ativo=1 group by v.id order by v.id desc');
    Open;
  end;
  TNumericField(qrConsVendas.FieldByName('total')).DisplayFormat := '0.00';
end;

procedure Tpdv.txtCVChange(Sender: TObject);
var  sql:string;
begin
  if txtCV.Text<>'' then
  begin
    if rbMaiorIgual.Checked=true then
    begin
      if caixa='FILIAL 2' then
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.mesa,v.nome_mesa,v.id,v.hora, u.login, v.total, c.nome');
          SQL.Add('from vendas v  inner join usuario u on v.id_usuario=u.id left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.id>='''+txtCV.Text+'''  and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end
      else
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.id,v.hora, v.id_usuario, v.total, c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.id>='''+txtCV.Text+'''  and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end;
    end
    else
    if rbMenorIgual.Checked=true then
    begin
      if caixa='FILIAL 2' then
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.mesa,v.nome_mesa,v.id,v.hora, v.id_usuario, v.total, c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.id<='''+txtCV.Text+'''  and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end
      else
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.id,v.hora, v.id_usuario, v.total, c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.id<='''+txtCV.Text+'''  and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end;
    end;
  end;
  TNumericField(qrConsVendas.FieldByName('total')).DisplayFormat := '0.00';
end;

procedure Tpdv.txtTotalChange(Sender: TObject);
var sql:string;
begin
  if txtTotal.Text<>'' then
  begin

    if rbMaiorIgual.Checked=true then
    begin
      if caixa='FILIAL 2' then
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.mesa,v.nome_mesa,v.id,v.hora, u.login,  v.total,  c.nome');
          SQL.Add('from vendas v inner join usuario u on v.id_usuario=u.id left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.total>='''+txtTotal.Text+'''  and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end
      else
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.id,v.hora, v.id_usuario,  v.total,  c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.total>='''+txtTotal.Text+''' and  v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end;
    end
    else
    if rbMenorIgual.Checked=true then
    begin
      if caixa='FILIAL 2' then
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.mesa,v.nome_mesa,v.id,v.hora, v.id_usuario,  v.total,  c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.total<='''+txtTotal.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end
      else
      begin
        with qrConsVendas do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select v.id,v.hora, v.id_usuario,  v.total,  c.nome');
          SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
          SQL.Add('where v.total<='''+txtTotal.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
          Open;
        end;
      end;
    end;
  end;

end;

procedure Tpdv.btnEstornarClick(Sender: TObject);
 var rp,qtd:integer; v,cx:string;
 label x;
begin
  {if caixa='ZE DELIVERY' then
  begin
    ShowMessage('Não é possível estornar essa venda');
    goto x;
  end; }
  cx:= GetNomeCaixaPaiOrFilho(caixa,qrCaixa);
   {
  if caixa='MATRIZ 2' THEN
  BEGIN
    cx:='MATRIZ';
  END
  else
  begin
    cx:=caixa;
  end;
     }


  if autorizaEstorno=1 then
  begin
    msql(qrConsulTemp,'select * from itens_vendas where id_vendas='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,1);
    while(not qrConsulTemp.Eof)do
    begin
     msql(qrBalde,'select produto from combo_produto  where combo='''+qrConsulTemp.fieldbyname('produto').asString+''' ',0,1);
     if qrBalde.RecordCount > 0 then
      begin
        while not qrBalde.Eof do
        begin
        v:= FormatFloat('00',StrToFloat(qrConsulTemp.fieldbyname('quantidade').AsString)* 1);
        if v='' then v:='0';
        msql(qrAcao,'insert into estorno values (null,''VENDAS'','''+data+''',now(),'''+idUsuario+''','''+caixa+''',null,'''+qrBalde.fieldbyname('produto').asString+''',''1'','''+motivo+''','''+txtCVSel.Text+''')',0,0);

        inserirControleEstoque(qrAcao,cx,
        data,'ESTORNO DE VENDAS',
        qrBalde.fieldbyname('produto').AsString,v,'0',
        '0','0','1',idUsuario,'1',UpperCase(motivo), 0,'');
        qrBalde.Next;
        end;
      end;
      msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
      if qrBalde.RecordCount > 0 then
      begin
        v:= FormatFloat('00',StrToFloat(qrConsulTemp.fieldbyname('quantidade').AsString)* StrToFloat(qrBalde.fieldbyname('quantidade').AsString));
        if v='' then v:='0';
       msql(qrAcao,'insert into estorno values (null,''VENDAS'','''+data+''',now(),'''+idUsuario+''','''+caixa+''',null,'''+qrBalde.fieldbyname('produto').asString+''','''+v+''','''+motivo+''','''+txtCVSel.Text+''')',0,0);
        inserirControleEstoque(qrAcao,cx,
        data,'ESTORNO DE VENDAS',
        qrBalde.fieldbyname('produto').AsString,
        v,'0',
        '0','0','1',idUsuario,'1',UpperCase(motivo), 0,'');
      end;
      inserirControleEstoque(qrAcao,cx,
        data,'ESTORNO DE VENDAS',
        qrConsulTemp.fieldbyname('produto').asString,
        qrConsulTemp.fieldbyname('quantidade').asString,
        '0',
        '0','0','1',idUsuario,'1',UpperCase(motivo), 0,'');

     msql(qrAcao,'insert into estorno values (null,''VENDAS'','''+data+''',now(),'''+idUsuario+''','''+caixa+''',null,'''+qrConsulTemp.fieldbyname('produto').asString+''','''+qrConsulTemp.fieldbyname('quantidade').asString+''','''+motivo+''','''+txtCVSel.Text+''')',0,0);

      qrConsulTemp.Next;

    end;
    msql(qrAcao,'update vendas set motivo='''+motivo+''',ativo=0 where id='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from porcoes where cv='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from vendas_pgto where id_venda='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
    msql(qrAcao,'delete from vendas_pg where id_venda='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
//  msql(qrAcao,'delete from itens_vendas where id_vendas='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
   // msql(qrAcao,'delete from formapgto where id_vendas='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);

    btnConsVendas.Click;
    qrItensVenda.SQL.Clear;
    qrForma.SQL.Clear;
    txtCVSel.Clear;
    motivo:='';
  end;
  x:
end;

procedure Tpdv.DBGrid4DblClick(Sender: TObject);
begin
  if naoPodeInserir = true then
  begin
    ShowMessage('Caixa já foi encerrado e transmitido');
  end
  else
  begin
    selecionarTipoEstorno.idItem:=pdv.qrItensVenda.fieldbyname('id').AsString;
    selecionarTipoEstorno.txtCV.Text:=qrItensVenda.fieldbyname('id_vendas').AsString;
    selecionarTipoEstorno.txtTotalV.Text:=FormatFloat('0.00',StrToFloat(qrConsVendas.fieldbyname('total').AsString));
    selecionarTipoEstorno.txtProduto.Text:=qrItensVenda.fieldbyname('produto').AsString;
    selecionarTipoEstorno.txtQuantidade.Text:=qrItensVenda.fieldbyname('quantidade').AsString;
    selecionarTipoEstorno.txtTotal.Text:=FormatFloat('0.00',StrToFloat(qrItensVenda.fieldbyname('precoVenda').AsString)*StrToFloat(qrItensVenda.fieldbyname('quantidade').AsString));
    selecionarTipoEstorno.txtPV.Text:=qrItensVenda.fieldbyname('precoVenda').AsString;
    selecionarTipoEstorno.show;
   end; 

end;

procedure Tpdv.BitBtn1Click(Sender: TObject);
begin
  if txtCVSel.Text<>'' then
  begin
    formaPgto.idVendas:=txtCVSel.Text;
    formaPgto.estorno:='1';
    formaPgto.txtTTGeral.Text:=qrConsVendas.fieldbyname('total').AsString;
    formapgto.pg:=pg;
    formapgto.showmodal;
  end
  else
  begin
    ShowMessage('Selecione um CV');
  end;
end;

procedure Tpdv.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var OldValue: LongInt;
begin
 if key = vk_f4 then
  begin
    txtDescontoP.SetFocus;
  end
  else
   if key = vk_f1 then
  begin
    if tabVNormais.Visible=true then
    begin
      txtCD.SetFocus;
    end
    else
    if tabMesas.Visible=true then
    begin
      txtCDM.SetFocus;
    end;
  end
  else
 if key = vk_f7 then
  begin
    if tabVNormais.Visible=true then
    begin
      txtCC.SetFocus;
    end
    else
    if tabMesas.Visible=true then
    begin
      txtCCM.SetFocus;
    end;
  end
  else
 if key = vk_f6 then
  begin
    if tabVNormais.Visible=true then
    begin
      cliente.ShowModal;
    end
    else
    if tabMesas.Visible=true then
    begin
      cliente.ShowModal;
    end;
  end
  else
 if key = vk_f8 then
  begin

    if tabVNormais.Visible=true then
    begin
      txtValorPago.SetFocus;
    end
    else
    if tabMesas.Visible=true then
    begin
      txtVPMesa.SetFocus;
    end;
  end
  else
 if key = vk_f2 then
  begin
    if tabVNormais.Visible=true then
    begin
      txtProduto.Clear;
      txtProduto.SetFocus;
    end
    else
    if tabMesas.Visible=true then
    begin
      txtProdMesa.Clear;
      txtProdMesa.SetFocus;
    end;
  end
  else
  if key = vk_f3 then
  begin
    if tabVNormais.Visible=true then
    begin
      txtDesconto.Clear;
      txtDesconto.SetFocus;
    end
    else
    if tabMesas.Visible=true then
    begin
      txtDescMesa.Clear;
      txtDescMesa.SetFocus;
    end;
  end
  else
  if key = vk_f11 then
  begin

   if tabVNormais.Visible=true then
    begin
      if cbImp.Checked=true then
         cbImp.Checked:=false
      else
        cbImp.Checked:=true;
      end
    else
    if tabMesas.Visible=true then
    begin
      if cbImpMesa.Checked=true then
         cbImpMesa.Checked:=false
      else
        cbImpMesa.Checked:=true;
    end;

  end
  else
  if key = vk_f9 then
  begin
    if tabVNormais.Visible=true then
    begin
      btnDinheiro.Click;
    end
    else
    if tabMesas.Visible=true then
    begin
      btnDinheiroMesa.Click;
    end;
  end
  else
 { if key = vk_f8 then
  begin
    if TabSheet1.Visible=true then
    begin
      btnOutros.Click;
    end
    else
    if tabMesas.Visible=true then
    begin
      btnOutrosMesa.Click;
    end;
  end; }
  {if key = vk_f1 then
  begin
      btnLimpar.Click;
  end
  else}
  if key = vk_f10 then
  begin
    if tabVNormais.Visible=true then
    begin
      btnLimparClick(Sender);
      key := 0;
    end
    else
    if tabMesas.Visible=true then
    begin
      btnLimparMesaClick(Sender);
      key := 0;
    end;
  end
  else
  if key = vk_f12 then
  begin
    if tabVNormais.Visible=true then
    begin
      btnRFiado.Click;
    end
    else
    if tabMesas.Visible=true then
    begin
      btnRFiadoMesa.Click;
    end;
  end;
  SystemParametersInfo(97, Word(False), @OldValue, 0);
end;

procedure Tpdv.cbCDKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#27 then
  begin
    cbCategoria.SetFocus;
    cbCategoria.DroppedDown:=true;
  end
  else
  IF KEY=#13 THEN
  begin
    if cbCategoria.Text='PGTO FUNCIONARIOS' then
    begin
      cbFuncionario.Enabled:=TRUE;
      cbFuncionario.SetFocus;
      cbFuncionario.DroppedDown:=TRUE;
    END
    else
    begin
      txtDescricao.SetFocus;
    end;
  end;
end;

procedure Tpdv.cbCategoriaKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#13 THEN
  begin
    cbCD.SetFocus;
    cbCD.DroppedDown:=true;
  end;
end;

procedure Tpdv.txtDescricaoKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbCD.DroppedDown:=true;
    cbCD.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    txtValor.SetFocus;
  end;
end;

procedure Tpdv.txtValorKeyPress(Sender: TObject; var Key: Char);
label x;
var id,evento:integer;
begin
  IF KEY=#27 THEN
  begin
    txtDescricao.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''MOVIMENTO DIVERSOS''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
      goto x;
    end
    else
    if naoPodeInserir = true then
     begin
       ShowMessage('Caixa já foi encerrado e transmitido');
       goto x;
     end;
    if  cbCategoria.Text='PGTO FUNCIONARIOS' then
    begin
      if cbFuncionario.Text='' then
      begin
        ShowMessage('Funcionário Obrigatório');
        goto x;
      end;
      if cbCD.Text='C' then
      begin
        ShowMessage('Não é possivel lançar Crédito do Funcionário');
        goto x;
      end;
    end;
    if  cbFuncionario.Text<>'' then
    begin
      if cbCategoria.Text<>'PGTO FUNCIONARIOS' then
      begin
        ShowMessage('Categoria Inválida');
        goto x;
      end;
    end;
    if(cbCD.Text<>'')and(cbCategoria.Text<>'')and(txtDescricao.Text<>'')and(txtValor.Text<>'')then
    begin
      msql(qrMaxIdMD,'select max(id)as id from mov',0,1);
      id:=qrMaxIdMD.fieldbyname('id').AsInteger + 1;
      if cbCD.Text='C' then
      begin
        if cbCategoria.Text='PGTO FUNCIONARIOS' then
        begin
          with qrMD do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into controleFuncionario values(null,'''+IntToStr(id)+''','''+data+''','''+TimeToStr(now)+''',');
            SQL.Add('''1'','''+cbfuncionario.text+''','''+Tiravirgula(txtValor.Text)+''',''0'',''1'','''+idUsuario+''')');
            ExecSQL;
          end;

        end;
        with qrMD do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add('''C'',''MD'','''+RemoveAcento(trim(txtDescricao.Text))+''','''+Tiravirgula(txtValor.Text)+''',''0'',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''',''MOV.DIVERSOS'',''0'',''0'','''+cbFuncionario.Text+''', null, null)');
          ExecSQL;
        end;

      end
      else
      if cbCD.Text='D' then
      begin
        if cbEvento.Checked=true then
        begin
          evento:=1;
        end
        else
        begin
          evento:=0;
        end;
        if cbCategoria.Text='PGTO FUNCIONARIOS' then
        begin
          with qrMD do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into controleFuncionario values(null,'''+IntToStr(id)+''','''+data+''','''+TimeToStr(now)+''',');
            SQL.Add('''0'','''+cbfuncionario.text+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''')');
            ExecSQL;
          end;

        end;
        with qrMD do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add('''D'',''MD'','''+RemoveAcento(trim(txtDescricao.Text))+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''',''MOV.DIVERSOS'',''0'','''+IntToStr(evento)+''','''+cbFuncionario.Text+''', null, null)');
          ExecSQL;
        end;
      end;

      txtDescricao.Clear;
      txtValor.Clear;
      cbCategoria.ItemIndex:=-1;
      cbFuncionario.ItemIndex:=-1;
      cbCategoria.SetFocus;
      cbCategoria.DroppedDown:=true;
      btnConsMD.Click;
    end
    else
    begin
      ShowMessage('Todos os campos são Obrigatórios');
    end;
  end;
  x:

end;

procedure Tpdv.btnConsMDClick(Sender: TObject);
begin
  with qrConsMD do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from mov m left join usuario u on m.id_usuario=u.id WHERE m.ativo=1 and mov=''MD'' and m.caixa='''+caixa+''' and m.dataCadastro='''+data+'''');
    Open;
  end;
  TNumericField(qrConsMD.FieldByName('credito')).DisplayFormat := '0.00';
  TNumericField(qrConsMD.FieldByName('debito')).DisplayFormat := '0.00';
end;

procedure Tpdv.gridMovDiversosDblClick(Sender: TObject);
 var rp:integer;

begin
cbCategoria.ItemIndex := cbCategoria.items.IndexOf(qrConsMD.fieldbyname('categoria').AsString);
cbCd.ItemIndex := cbCd.items.IndexOf(qrConsMD.fieldbyname('cd').AsString);
cbFuncionario.ItemIndex := cbFuncionario.items.IndexOf(qrConsMD.fieldbyname('funcionario').AsString);
txtDescricao.Text:= qrConsMD.fieldbyname('descricao').AsString;
if cbCD.Text='C' then
begin
  txtValor.Text:= qrConsMD.fieldbyname('credito').AsString;
end
else
begin
    txtValor.Text:= qrConsMD.fieldbyname('debito').AsString;
end;
Edit1.Text:= qrConsMD.fieldbyname('id').AsString;
end;

procedure Tpdv.mCEClick(Sender: TObject);
begin
  estoque.idUsuario:=idUsuario;
  estoque.usuario  :=usuario;
  estoque.caixa:=caixa;
  estoque.data:=data;
  estoque.naoPodeInserir:=naoPodeInserir;
  estoque.showModal;
end;

procedure Tpdv.btnRFiadoClick(Sender: TObject);
label x;
begin
    msql(qrTr,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo = ''RECEBIMENTOS FIADO''',0,1);
    if qrTr.RecordCount > 0 THEN
    begin
      ShowMessage('Já foi transmitido hoje');
      goto x;
    end;
  pagamentos.data:=data;
  pagamentos.idUsuario:=idUsuario;
  pagamentos.caixa:=caixa;
  pagamentos.showModal;
  x:
end;

procedure Tpdv.Parmetros1Click(Sender: TObject);
begin
  parametros.showModal;
end;

procedure Tpdv.ControledeVendas1Click(Sender: TObject);
begin
  controleVendas.showModal;
end;

function Tpdv.centraliza(texto: String; tamanho: Integer): String;
var aux: Integer;
    textoCentralizado: String;
begin
  if (tamanho > length(texto)) then
    begin
      aux := trunc((tamanho - length(texto))/ 2);

      textoCentralizado := stringOfchar(' ',aux) + texto + stringOfchar(' ',aux);

      if (Length(textoCentralizado) < tamanho) then
        textoCentralizado := textoCentralizado+' ';

    end
    else
      textoCentralizado := texto;

  Result := textoCentralizado;
end;

procedure Tpdv.atualizarEncerra;
var recFiaCC,recFiaCD,saDesc,saDescIt,ttdesc,ttdescItens,trac,trad,recFiadoDin,saldoAnt,tic,movc,movd,ttDin,ttCC,ttcd,ttf,recF,trC,trD,pcc,pcd,desconto,saldoAnterior:string;
label x;
begin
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

//   saldoAnterior:=FormatFloat('0.00',(StrToFloat(tic)+StrToFloat(ttCC)+StrToFloat(ttCd)+StrToFloat(movc)+StrToFloat(trac)+StrToFloat(recFiadoDin)+StrToFloat(recFiaCC)++StrToFloat(recFiaCD))-(StrToFloat(movd)+StrToFloat(trad)));
   saldoAnterior:=FormatFloat('0.00',(StrToFloat(tic)+StrToFloat(movc)+StrToFloat(trac)+StrToFloat(recFiadoDin))-(StrToFloat(movd)+StrToFloat(trad)));

   if saldoAnterior ='' then saldoAnterior:='0';
   txtSaldAnt.Text:=saldoAnterior;


   //Total de Receitas Vendas

   msql(qrEncerra,'select sum(f.valor)as tic from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+'''  and f.caixa='''+caixa+''' and v.ativo=1' ,0,1);
   tic:=qrEncerra.fieldbyname('tic').AsString;
   if tic = '' then tic:='0';

   txtRecV.Text:=FormatFloat('0.00',StrToFloat(tic));
   //Total de Dinheiro

   msql(qrEncerra,'select sum(f.valor)as tic from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and f.caixa='''+caixa+''' and v.ativo=1 and f.forma=''DINHEIRO''',0,1);
   tic:=qrEncerra.fieldbyname('tic').AsString;
   if tic = '' then tic:='0';

   msql(qrEncerra,'select sum(m.credito)as movc from mov m  where m.dataCadastro='''+data+''' and m.ativo=1 and m.caixa='''+caixa+''' and m.cd=''C''   and m.categoria<>''TRANSF.RECURSOS''',0,1);
   movc:=qrEncerra.fieldbyname('movc').AsString;
   if movc = '' then movc:='0';

   txtRecMD.Text:=FormatFloat('0.00',StrToFloat(movc));

   ttDin:=FormatFloat('0.00',StrToFloat(tic));
   txtDin.Text:=ttDin;

   //Total em Cartão de Crédito

   msql(qrEncerra,'select sum(f.valor)as ttcc from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and v.caixa='''+caixa+''' and v.ativo=1 and f.forma=''CCREDITO''',0,1);
   ttcc:=qrEncerra.fieldbyname('ttcc').AsString;
   if ttcc = '' then ttcc:='0';
   txtCCred.Text:=FormatFloat('0.00',StrToFloat(ttcc));

      //Total em Desconto

   msql(qrEncerra,'select sum(f.valor)as ttcc from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and F.caixa='''+caixa+''' and v.ativo=1 and f.forma=''DESCONTO''',0,1);
   ttdesc:=qrEncerra.fieldbyname('ttcc').AsString;
   if ttdesc = '' then ttdesc:='0';


  { msql(qrEncerra,'select sum(desconto*quantidade)as t from itens_vendas i inner join vendas v on i.id_vendas=v.id   where v.ativo=1 and v.dataCadastro='''+data+''' and v.caixa='''+caixa+''' and i.desconto > 0',0,1);
   ttdescItens:=qrEncerra.fieldbyname('t').AsString;
   if ttdescItens = '' then ttdescItens:='0';}

   txtTotalDesconto.Text:=FormatFloat('0.00',StrToFloat(ttdesc));

   //Total em Cartão de Débito

   msql(qrEncerra,'select sum(f.valor)as ttcd from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and f.caixa='''+caixa+''' and v.ativo=1 and f.forma=''CDEBITO''',0,1);
   ttcd:=qrEncerra.fieldbyname('ttcd').AsString;
   if ttcd = '' then ttcd:='0';
   txtCDeb.Text:=FormatFloat('0.00',StrToFloat(ttcd));
   //Total em Fiado

   msql(qrEncerra,'select sum(f.valor)as ttf from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and f.caixa='''+caixa+''' and v.ativo=1 and  f.forma=''FIADO''',0,1);
   ttf:=qrEncerra.fieldbyname('ttf').AsString;
   if ttf = '' then ttf:='0';
   txtFia.Text:=FormatFloat('0.00',StrToFloat(ttf));

   //Total de Despesa
   msql(qrEncerra,'select sum(m.debito)as movd from mov m where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''D''   and m.categoria<>''TRANSF.RECURSOS''',0,1);
   movd:=qrEncerra.fieldbyname('movd').AsString;
   if movd = '' then movd:='0';
   txtDespMD.Text:=FormatFloat('0.00',StrToFloat(movd));

          //Transferencia de recursos    - credito
   msql(qrEncerra,'select sum(m.credito)as trC from  mov m where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''C''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trC:=qrEncerra.fieldbyname('trC').AsString;
   if trC = '' then trC:='0';
   txtTransfC.Text:=FormatFloat('0.00',StrToFloat(trC));

          //Transferencia de recursos    - debito
   msql(qrEncerra,'select sum(m.debito)as trD from  mov m  where m.dataCadastro='''+data+''' and m.caixa='''+caixa+''' and m.ativo=1 and m.cd=''D''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trD:=qrEncerra.fieldbyname('trD').AsString;
   if trD = '' then trD:='0';
   txtTransfD.Text:=FormatFloat('0.00',StrToFloat(trD));

   //''PGTO FIADO desconto''
   msql(qrEncerra,'select sum(VALOR)as F2 from pagamentos where  forma=''DESCONTO'' AND dataCadastro='''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   desconto:=qrEncerra.fieldbyname('f2').AsString;
   if desconto = '' then desconto:='0';
   txtDescon.Text:=FormatFloat('0.00',StrToFloat(desconto));

   //''PGTO FIADO dinheiro''
   msql(qrEncerra,'select sum(VALOR)as F1 from pagamentos where  forma=''DINHEIRO'' AND dataCadastro='''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recf:=qrEncerra.fieldbyname('f1').AsString;
   if recf = '' then recf:='0';
   recFiadoDinheiro.Text:=FormatFloat('0.00',StrToFloat(recf));

   // pgto cartao debito
   msql(qrEncerra,'select sum(valor)as trD from pagamentos where dataCadastro='''+data+''' and caixa='''+caixa+''' and ativo=1 and forma=''CDEBITO''',0,1);
   txtRecFiD.Text:=FormatFloat('0.00',StrToFloatdef(qrEncerra.fieldbyname('trD').AsString,0));

   //pgto fiado cartao credito
   msql(qrEncerra,'select sum(VALOR)as trC from pagamentos where dataCadastro='''+data+''' and caixa='''+caixa+''' and ativo=1 and forma=''CCREDITO''',0,1);
   txtRecFiC.Text:=FormatFloat('0.00',StrToFloatdef(qrEncerra.fieldbyname('trC').AsString,0));

   //Saldo do Dia
  // txtSald.Text:=FormatFloat('0.00',(StrToFloat(txtCCred.Text)+StrToFloat(txtCDeb.Text)+StrToFloat(recFiadoDinheiro.Text)+StrToFloat(txtRecFiD.Text)+StrToFloat(txtRecFiC.Text)+StrToFloat(txtTransfC.Text)+StrToFloat(txtdIN.Text)+StrToFloat(txtRecMD.Text)+StrToFloat(txtSaldAnt.Text))-(strToFloat(txtDespMD.Text)+ StrToFloat(txtTransfD.Text)));
   txtSald.Text:=FormatFloat('0.00',(StrToFloat(recFiadoDinheiro.Text)+StrToFloat(txtTransfC.Text)+StrToFloat(txtdIN.Text)+StrToFloat(txtRecMD.Text)+StrToFloat(txtSaldAnt.Text))-(strToFloat(txtDespMD.Text)+ StrToFloat(txtTransfD.Text)));

 //  txtSald.Text:=FormatFloat('0.00',StrToFloatdef(txtDin.Text,0)+StrToFloatdef(txtSaldAnt.Text,0));

end;
procedure Tpdv.txtFinalEncKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_BACK then
    txtFinalEnc.Text:='0';
end;

procedure Tpdv.txtDiferencaChange(Sender: TObject);
begin
  if txtDiferenca.Text<>''then
  begin
    if StrToFloatdef(txtSald.Text,0) = StrToFloatdef(txtFinalEnc.Text,0) then
    begin
      txtDiferenca.EditLabel.Caption:='Zerado';
    end
    else
    if StrToFloatdef(txtSald.Text,0)> StrToFloatdef(txtFinalEnc.Text,0) then
    begin
      txtDiferenca.EditLabel.Caption:='Faltando';
    end
    else
    begin
      txtDiferenca.EditLabel.Caption:='Sobrando';
    end;
  end;
end;



procedure Tpdv.TabSheet5Show(Sender: TObject);
begin
  atualizarEncerra;
end;

procedure Tpdv.BitBtn2Click(Sender: TObject);
begin
  with relEncerraCaixa do
  begin
    qrData.Caption:=txtDataEncerra.Text;
    qrCaixa.Caption:=txtCaixaFC.Text;
    saldoAnt.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtSaldAnt.Text,0));
    RecVendas.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtRecV.Text,0));
    RecMD.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtRecMD.Text,0));
    desp.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtDespMD.Text,0));
    Dinheiro.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtDin.Text,0));
    cc.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtCCred.Text,0));
    cd.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtcdeb.Text,0));
    VFiado.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtFia.Text,0));
    Saldo.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtSald.Text,0));
    Final.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtFinalEnc.Text,0));
    Dif.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtDiferenca.Text,0));
    trC.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtTransfC.Text,0));
    trD.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtTransfD.Text,0));
    desconto.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtTotalDesconto.Text,0));
    RFiadoC.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtRecFiC.Text,0)+StrToFloatdef(txtRecFiD.Text,0));
    RFiadoDesconto.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(txtDescon.Text,0));
    qrUsuario.Caption:=usuario;
    RFiado.Caption:=FormatFloat('R$ ###,##0.00',StrToFloatdef(recFiadoDinheiro.Text,0));
    Preview;
  end;
end;

procedure Tpdv.txtFinalEncChange(Sender: TObject);
begin
if txtFinalEnc.Text<>''then
begin
  txtDiferenca.Text:=FormatFloat('0.00',StrToFloatdef(txtSald.Text,0)-StrToFloatdef(txtFinalEnc.Text,0));
  if StrToFloat(txtDiferenca.Text) < 0 then
  begin
     txtDiferenca.Text:=FormatFloat('0.00',StrToFloatdef(txtDiferenca.Text,0)* -1);
  end;
end;
 end;
procedure Tpdv.mCCClick(Sender: TObject);
begin
  controleCliente.data:=data;
  controleCliente.idUsuario:=idUsuario;
  controleCliente.caixa:=caixa;
  controleCliente.naoPodeInserir := naoPodeInserir;
  controleCliente.showModal;
end;

procedure Tpdv.mCUClick(Sender: TObject);
begin
  controleUsuario.showModal;
end;

procedure Tpdv.mRClick(Sender: TObject);
begin
  prerel2.data2:=data2;
  prerel2.idUsuario:=idUsuario;
  prerel2.login:= usuario;
  preRel2.showmodal;
end;

procedure Tpdv.mFMClick(Sender: TObject);
begin
  fechamentoMensal.data:=data;
  fechamentoMensal.data2:=data2;
  fechamentoMensal.idUsuario:=idUsuario;
  fechamentoMensal.showModal;
end;

procedure Tpdv.carregarParametros;
begin
  with qrCategoria do
  begin
    Close;
    SQL.Clear;
    SQL.Add('(select id,descricao from parametros where ativo=1 and tipo=''CMD'')') ;
    SQL.Add('union');
    SQL.Add('(select id,descricao from parametros where ativo=1 and tipo=''EV'')order by descricao asc') ;
    OPEN;
  end;
  cbCategoria.Items.Clear;
  cbCategoria.Items.Add('');
  with qrCategoria do
  begin
    while not qrCategoria.Eof do
      begin
        cbCategoria.Items.Add(qrCategoria.fieldbyname('descricao').AsString);
        qrCategoria.Next;
      end;
  end;
  msql(qrCategoria,'select nome from cliente where ativo=1 and func=''SIM'' order by nome asc',0,1);
  cbFuncionario.Items.Clear;
  cbFuncionario.Items.Add('');
  with qrCategoria do
  begin
    while not qrCategoria.Eof do
      begin
        cbFuncionario.Items.Add(qrCategoria.fieldbyname('nome').AsString);
        qrCategoria.Next;
      end;
  end;
end;



procedure Tpdv.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    msql(qrProd,'select id,descricao,precoVenda,precoCompra from produto where descricao like '''+txtProduto.Text+'%'' and ativo=1 order by descricao asc',0,1);
  end
  else
  begin
    qrProd.SQL.Clear;
  end;
end;

procedure Tpdv.DBGrid5KeyPress(Sender: TObject; var Key: Char);
var qtd,qtdTemp,qtdEst,prod,ehcombo,cx1:string;
label x;
begin
  if key=#27 then
  begin
    txtProduto.SetFocus;
  end
  else
  if key=#13 then
  begin
    msql(qrBalde,'select produto from configBalde where descricao='''+qrProd.fieldbyname('descricao').AsString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      prod:=qrBalde.fieldbyname('produto').AsString;
      produto:=qrProd.fieldbyname('descricao').AsString;
    end
    else
    begin
        prod:=qrProd.fieldbyname('descricao').AsString;
        produto:=prod;
    end;
    txtPrecoVenda.Text:=FormatFloat('0.00',StrToFloat(qrProd.fieldbyname('precoVenda').AsString));
    txtProduto.Text:=qrProd.fieldbyname('descricao').AsString;
    msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_temp where produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    qtdTemp:=qrQtdAtual.fieldbyname('qtd').AsString;
    if qtdTemp='' then qtdTemp:='0';


      cx1:= GetNomeCaixaPaiOrFilho(caixa,qrCaixa);
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa='''+cx1+'''',0,1);

   { if caixa='MATRIZ 2' then
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa=''MATRIZ''',0,1);
    end
    else
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    end;
      }



    idProduto := qrProd.fieldbyname('id').AsString;
    qtdEst:=qrQtdAtual.fieldbyname('qtd2').AsString;
    if qtdEst='' then qtdEst:='0';
    txtQtdAtual.Text:=FormatFloat('00',StrToFloat(qtdEst)-StrToFloat(qtdTemp));
    txtQtd.SetFocus;
  end;
  x:
end;



procedure Tpdv.txtProdutoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    DBGrid5.SetFocus;
  end;
end;

procedure Tpdv.limpar;
begin
  txtPrecoVenda.Clear;
  txtQtdAtual.Clear;
  txtDesconto.Clear;
  txtQtd.Clear;
  qrProd.SQL.Clear;
  txtProduto.Clear;
  txtProduto.SetFocus;
end;

procedure Tpdv.cbCategoriaExit(Sender: TObject);
begin
  if cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
    cbFuncionario.Enabled:=TRUE;
  END
  else
  begin
    cbFuncionario.Enabled:=FALSE;
  end;
end;

procedure Tpdv.cbFuncionarioKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbCategoria.DroppedDown:=true;
    cbCategoria.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    txtDescricao.SetFocus;
  end;
end;

procedure Tpdv.ControleFuncionrio1Click(Sender: TObject);
begin
  controleFuncionario.showmodal;
end;

procedure Tpdv.tabMDShow(Sender: TObject);
begin
  carregarParametros;
  cbCategoria.DroppedDown:=TRUE;
  cbCategoria.SetFocus;
end;

procedure Tpdv.txtDescontoExit(Sender: TObject);
var rp:integer;  ms,descR,desconto,pVenda:string;
begin
  rp:=application.MessageBox('O Desconto é prejudicial para a Empresa, Deseja realmente realizar a operação?','Alerta',4);
  if rp=6 then
  begin
    desconto:=txtDesconto.Text;
    pVenda:=txtPrecoVenda.Text;
    if desconto<>'' then
    begin
      descR:=FormatFloat('0.00',(StrToFloat(desconto)*100)/StrToFloat(pVenda));
      if(StrToFloat(descR)> StrToFloat(nivel))then
      begin
        ShowMessage('Percentual de desconto não permitido');
        txtDesconto.Clear;
      end;
    end;
    txtQtd.SetFocus;
  end
  else
  begin
    txtDesconto.Clear;
    txtQtd.SetFocus;
  end;
  txtDescontoP.Clear;
end;

procedure Tpdv.Backup1Click(Sender: TObject);
var s,n:string;    vFile : PAnsiChar;
i: integer;
sr: TSearchRec;
begin

  //apaga todo diretorio
  I := FindFirst('C:\Google Drive\backup_banco_dedados\*.*', faAnyFile, SR);
  while I = 0 do
  begin
    DeleteFile('C:\backup_banco_dedados\' + SR.Name);
    I := FindNext(SR);
  end;

  //cria backup
   n:='C:\backup_banco_dedados\Backup_'+FormatDateTime('DDMMYYY',strtodate(DateToStr(now)))+'_'+AnsiReplaceStr(TimeToStr(Now),':','');
   S := 'C:\\Program Files\\MySQL\\MySQL Server 5.5\\bin'; // caminho para o MYSQL ( pasta bin )
   ChDir(s);
   ShowMessage(n);
   vFile := PAnsiChar('cmd /c mysqldump -u root -p --password=luis123 -c -e --databases sssistemas_sitio_v2 > '+n+'.sql');
   WinExec(vFile ,SW_HIDE);
    Timer1.Enabled:=false;
    ShowMessage('Backup gerado');
//  backup.showModal;
end;

procedure Tpdv.Timer1Timer(Sender: TObject);
var s,n:string;    vFile : PAnsiChar;
i: integer;
sr: TSearchRec;
begin
  if TimeToStr(Time) = TimeToStr(StrToTime('16:00:00')) then
  begin
  //apaga todo diretorio
  I := FindFirst('C:\Users\Sítio do Luís\Google Drive\backup_banco_dedados\*.*', faAnyFile, SR);
  while I = 0 do
  begin
    DeleteFile('C:\backup_banco_dedados\' + SR.Name);
    I := FindNext(SR);
  end;

  //cria backup
   n:='C:\backup_banco_dedados\Backup_'+FormatDateTime('DDMMYYY',strtodate(DateToStr(now)))+'_'+AnsiReplaceStr(TimeToStr(Now),':','');
   S := '\\192.168.1.110\\MySQL\\MySQL Server 5.5\\bin'; // caminho para o MYSQL ( pasta bin )
   ChDir(s);
   ShowMessage(n);
   vFile := PAnsiChar('cmd /c mysqldump -u root -p --password=luis123 -c -e --databases sssistemas_sitio_v2 > '+n+'.sql');
   WinExec(vFile ,SW_HIDE);
    Timer1.Enabled:=false;
  end;
end;

procedure Tpdv.BitBtn4Click(Sender: TObject);
begin
  porcoes.caixa:=caixa;
  porcoes.data:=data;
  porcoes.showModal;
end;

procedure Tpdv.BitBtn5Click(Sender: TObject);
begin
  mesa.data:=data;
  mesa.showModal;
end;

procedure Tpdv.btnAbrirClick(Sender: TObject);
var mesa:integer;
begin
  msql(qrAcao,'delete from itens_vendas_tempMesa where mesa=''0''',0,0);
  msql(qrMesa,'select max(mesa)as mesa from mesa where dataCadastro='''+data+'''',0,1);
  mesa:= qrMesa.fieldbyname('mesa').AsInteger + 1;
  txtMesa.Text:=IntToStr(mesa);
  txtNome.SetFocus;
  txtNome.Clear;
  qrConsultarMesa.SQL.Clear;
end;

procedure Tpdv.BitBtn6Click(Sender: TObject);
begin
  msql(relMesa.qrRelGeral,'select id,produto,precoVenda,quantidade as qtd, desconto, peso,IF(peso > 0 ,(precoVenda - desconto)* peso,(precoVenda - desconto)* quantidade) as total from itens_vendas_tempMesa where mesa='''+txtMesa.Text+'''    order by id desc',0,1);
  relMesa.qrData.Caption:='Relatório de Itens do Pedido - Mesa: '+txtMesa.Text+' - Nome: '+txtNome.Text;
  relMesa.Preview;
end;

procedure Tpdv.btnRFiadoMesaClick(Sender: TObject);
begin
  pagamentos.data:=data;
  pagamentos.idUsuario:=idUsuario;
  pagamentos.caixa:=caixa;
  pagamentos.showModal;
end;

procedure Tpdv.btnLimparMesaClick(Sender: TObject);
begin
  msql(qrAcao,'delete from itens_vendas_tempMesa where mesa='''+txtMesa.Text+'''',0,0);
msql(qrAcao,'delete from itens_vendas_tempMesa where mesa=''0''',0,0);
consultarVendasMesa;
              txtCCM.OnChange(Sender);
  //txtMesa.Clear;
  //txtNome.Clear;
  idCliente:='';
  txtPrecoVendaMesa.Clear;
  txtVPMesa.Clear;
  txtTrocoM.Clear;
  txtDM.Clear;
  txtCCM.Clear;
  txtCdM.Clear;
  txtFM.Clear;
  txtDesc.Clear;
  txtTotalPagarMesa.Clear;
  txtQtdAtMesa.Clear;
  txtDescM.Clear;
  txtQtdMesa.Clear;
    txtQtdMesa.Clear;
  txtProdMesa.Clear;
  txtProdMesa.SetFocus;
  lbCliente.Visible:=false;
end;

procedure Tpdv.btnOutrosMesaClick(Sender: TObject);
label x;
begin
  if txtTotalPagarMesa.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto x; end;
  if StrToFloat(txtTotalPagarMesa.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto x; end;
  if cbImpMesa.Checked=true then
  begin
    formaPgtoMesa.cbIp.Checked:=true;
  end
  else
  begin
    formaPgtoMesa.cbIp.Checked:=true;
  end;
  formaPgtoMesa.estorno:='0';
  formaPgtoMesa.txtTTGeral.Text:=txtTotalPagarMesa.Text;
  formaPgtoMesa.idUsuario:=StrToInt(idUsuario);
  formaPgtoMesa.data:=data;
  formaPgtoMesa.caixa:=caixa;
  formaPgtoMesa.mesa:=txtMesa.Text;
  formaPgtoMesa.nomeMesa:=txtNome.Text;
  formaPgtoMesa.showmodal;
  x:
end;

procedure Tpdv.consultarVendasMesa;
var tt,qtdTemp,prod,qtdEst,peso,qtd:string;
begin                                                                                                                                                                                                                   //group by produto,precoVenda
  msql(qrConsultarMesa,'select i.id,i.produto,i.precoVenda,i.quantidade ,i.desconto,i.peso,IF(i.peso > 0 ,(i.precoVenda - i.desconto)* i.peso,(i.precoVenda - i.desconto)* i.quantidade) as total,i.hora from itens_vendas_tempMesa i  where i.mesa='''+txtMesa.Text+'''  order by i.id desc',0,1);

  msql(qrTotalVendasMesa,'select sum(IF(peso > 0 ,(precoVenda - desconto)* peso,(precoVenda - desconto)* quantidade)) as peso from itens_vendas_tempMesa i  where i.mesa='''+txtMesa.Text+''' ',0,1);
  peso:=qrTotalVendasMesa.fieldbyname('peso').AsString;
  if peso='' then peso:='0';

 { msql(qrTotalVendasMesa,'select sum(IF(peso <= 0 ,(precoVenda - desconto)* quantidade,0)) as qtd from itens_vendas_tempMesa where mesa='''+txtMesa.Text+'''',0,1);
  qtd:=qrTotalVendasMesa.fieldbyname('qtd').AsString;
  if qtd='' then qtd:='0';
    }

  if qrTotalVendasMesa.RecordCount > 0 then
  begin
     TNumericField(qrConsultarMesa.FieldByName('precoVenda')).DisplayFormat := '0.00';
      TNumericField(qrConsultarMesa.FieldByName('desconto')).DisplayFormat := '0.00';
      TNumericField(qrConsultarMesa.FieldByName('total')).DisplayFormat := '0.00';
      TNumericField(qrConsultarMesa.FieldByName('quantidade')).DisplayFormat := '00';
      tt:=FormatFloat('0.00',StrToFloat(peso));
      txtTotalPagarMesa.Text:=tt;
      txtDM.Text:=tt;
  end
  else
  begin
    txtTotalPagarMesa.Text:='0,00';
      txtDM.Text:='0,00';
  end;
end;

procedure Tpdv.txtProdMesaChange(Sender: TObject);
begin
  if txtProdMesa.Text<>'' then
  begin
    msql(qrProdMesa,'select vendaspor,descricao,precoVenda,precoCompra from produto where ativo=1 and descricao like '''+txtProdMesa.Text+'%'' order by descricao asc',0,1);
  end
  else
  begin
    qrProdMesa.SQL.Clear;
  end;
end;

procedure Tpdv.txtProdMesaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    DBGrid7.SetFocus;
  end;
end;

procedure Tpdv.DBGrid7KeyPress(Sender: TObject; var Key: Char);
var qtd,qtdTemp,qtdTempMesa,qtdEst,prod:string;
label x;
begin
  if key=#27 then
  begin
    txtProdMesa.SetFocus;
  end
  else
  if key=#13 then
  begin
    msql(qrBalde,'select produto from configBalde where descricao='''+qrProdMesa.fieldbyname('descricao').AsString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      prod:=qrBalde.fieldbyname('produto').AsString;
      produto:=qrProdMesa.fieldbyname('descricao').AsString;
    end
    else
    begin
      prod:=qrProdMesa.fieldbyname('descricao').AsString;
      produto:=prod;
    end;
    txtProdMesa.Text:=qrProdMesa.fieldbyname('descricao').AsString;
    vendaspor:=qrProdMesa.fieldbyname('vendaspor').AsString;
    if vendaspor='QTD' then
    begin
      txtPeso.Visible:=false;
    end
    else
    if vendaspor='QTD/PESO' then
    begin
      txtPeso.Visible:=true;
    end;
    txtPrecoVendaMesa.Text:=FormatFloat('0.00',StrToFloat(qrProdMesa.fieldbyname('precoVenda').AsString));

    {msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_tempMesa  where mesa='''+txtMesa.Text+''' and produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    qtdTemp:=qrQtdAtual.fieldbyname('qtd').AsString;
    if qtdTemp='' then qtdTemp:='0';  }


    msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_tempMesa where  produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    qtdTempMesa:=qrQtdAtual.fieldbyname('qtd').AsString;
    if qtdTempMesa='' then qtdTempMesa:='0';

    msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa='''+caixa+'''',0,1);

    qtdEst:=qrQtdAtual.fieldbyname('qtd2').AsString;
    if qtdEst='' then qtdEst:='0';
    txtQtdAtMesa.Text:=FormatFloat('00',StrToFloat(qtdEst)- StrToFloat(qtdTempMesa));
    txtQtdMesa.SetFocus;
  end;
  x:
end;

procedure Tpdv.txtDescMesaExit(Sender: TObject);
var rp:integer;  ms,descR,desconto,pVenda:string;
begin
  rp:=application.MessageBox('O Desconto é prejudicial para a Empresa, Deseja realmente realizar a operação?','Alerta',4);
  if rp=6 then
  begin
    desconto:=txtDescMesa.Text;
    pVenda:=txtPrecoVendaMesa.Text;
    if desconto<>'' then
    begin
      descR:=FormatFloat('0.00',(StrToFloat(desconto)*100)/StrToFloat(pVenda));
      if(StrToFloat(descR)> StrToFloat(nivel))then
      begin
        ShowMessage('Percentual de desconto não permitido');
        txtDescMesa.Clear;
      end;
    end;
    txtQtdMesa.SetFocus;
  end
  else
  begin
    txtDescMesa.Clear;
    txtQtdMesa.SetFocus;
  end;
end;

procedure Tpdv.txtDescMesaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtdMesa.SetFocus;
  end;
  if key=#27 then
  begin
    txtProdMesa.Clear;
    txtProdMesa.SetFocus;
  end;
end;

procedure Tpdv.txtQtdMesaKeyPress(Sender: TObject; var Key: Char);
var desconto,precoVenda,peso,precoCompra,qtdAtual,qtd,qtdImp:string;
label x;
begin
  if key=#13 then
  begin
    if vendaspor='QTD' then
    begin
      desconto:=txtDescMesa.Text;
      if desconto='' then desconto:='0';
      precoCompra:=qrProdMesa.fieldbyname('precoCompra').AsString;
      if precoVenda='' then precoVenda:='0';
      precoVenda:=txtPrecoVendaMesa.Text;
      if precoVenda='' then precoVenda:='0';
      qtdAtual:=txtQtdAtMesa.Text;
      if qtdAtual='' then qtdAtual:='0';

      if txtMesa.Text='' then begin txtMesa.Text:='0' end;

      msql(qrMesa,'select mesa from mesa where mesa='''+txtMesa.Text+''' AND DATACADASTRO='''+DATA+'''',0,1);
      if(qrMesa.RecordCount = 0)then
      begin
        msql(qrMesa,'insert into mesa values(null,'''+data+''','''+txtMesa.Text+''','''+txtNome.Text+''',''ABERTA'')',0,0);
   end;
      peso:=txtPeso.Text;
      if peso='' then peso:='0';

      msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
      if qrBalde.RecordCount > 0 then
      begin
        qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*StrToFloat(txtQtdMesa.Text));
      end
      else
      begin
        qtd:=txtQtdMesa.Text;
      end;
        if (txtQtdMesa.Text='')or(StrToFloat(qtd)> StrToFloat(qtdAtual))then
        begin
          ShowMessage('Quantidade em branco ou Quantidade maior que Atual');
        end
        else
        begin
          msql(qrEstoque,'select c.qtdImpressao,p.id as idProduto from categoria c inner join produto p on p.id_categoria=c.id where p.descricao='''+produto+'''',0,1);
          qtdImp:=qrEstoque.fieldbyname('qtdImpressao').AsString;
          if qtdImp='' then begin qtdImp:='0' end;
          msql(qrEstoque,'insert into itens_vendas_tempMesa values(null,'''+txtMesa.text+''','''+txtnome.text+''','''+caixa+''','''+produto+''','''+txtQtdMesa.Text+''','''+Tiravirgula(peso)+''','''+Tiravirgula(precoCompra)+''','''+Tiravirgula(precoVenda)+''','''+Tiravirgula(desconto)+''','''+qtdImp+''','''+TimeToStr(now)+''',null)',0,0);
    limparMesa;
          consultarVendasMesa;
          txtDM.Text:=txtTotalPagarMesa.Text;
         end;
      end
    else
    begin
      txtPeso.SetFocus;
    end;
  end;
  if key=#27 then
  begin
    txtProdMesa.SetFocus;
  end;
end;

procedure Tpdv.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13  then
  begin
    txtprodMesa.SetFocus;
  end;
end;

procedure Tpdv.txtPesoKeyPress(Sender: TObject; var Key: Char);
var desconto,precoVenda,peso,precoCompra,qtdAtual,qtd,qtdImp:string;
label x;
begin
  if key=#13 then
  begin
    if txtPeso.Text='' then
    begin
      ShowMessage('Peso é obrigatório');
      goto x;
    end;
    desconto:=txtDescMesa.Text;
    if desconto='' then desconto:='0';
    precoCompra:=qrProdMesa.fieldbyname('precoCompra').AsString;
    if precoVenda='' then precoVenda:='0';
    precoVenda:=txtPrecoVendaMesa.Text;
    if precoVenda='' then precoVenda:='0';
    qtdAtual:=txtQtdAtMesa.Text;
    if qtdAtual='' then qtdAtual:='0';

    if txtMesa.Text='' then begin txtMesa.Text:='0' end;

    msql(qrMesa,'select mesa from mesa where mesa='''+txtMesa.Text+''' AND DATACADASTRO='''+DATA+'''',0,1);
    if(qrMesa.RecordCount = 0)then
    begin
      msql(qrMesa,'insert into mesa values(null,'''+data+''','''+txtMesa.Text+''','''+txtNome.Text+''',''ABERTA'')',0,0);

    end;
    peso:=txtPeso.Text;
    if peso='' then peso:='0';

    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*StrToFloat(txtQtdMesa.Text));
    end
    else
    begin
      qtd:=txtQtdMesa.Text;
    end;
      if (txtQtdMesa.Text='')or(StrToFloat(qtd)> StrToFloat(qtdAtual))then
      begin
        ShowMessage('Quantidade em branco ou Quantidade maior que Atual');
      end
      else
      begin
        msql(qrEstoque,'select c.qtdImpressao from categoria c inner join produto p on p.id_categoria=c.id where p.descricao='''+produto+'''',0,1);
        qtdImp:=qrEstoque.fieldbyname('qtdImpressao').AsString;
        if qtdImp = '' then begin qtdImp:='0'; end;
        msql(qrEstoque,'insert into itens_vendas_tempMesa values(null,'''+txtMesa.text+''','''+txtnome.text+''','''+caixa+''','''+produto+''','''+txtQtdMesa.Text+''','''+Tiravirgula(peso)+''','''+Tiravirgula(precoCompra)+''','''+Tiravirgula(precoVenda)+''','''+Tiravirgula(desconto)+''','''+qtdImp+''','''+TimeToStr(now)+''',null)',0,0);

        limparMesa;
        consultarVendasMesa;
        txtDM.Text:=txtTotalPagarMesa.Text;
       end;

  end;
  if key=#27 then
  begin
    //limpar;
    txtQtdMesa.SetFocus;
  end;
  x:

end;

procedure Tpdv.limparMesa;
begin
  txtPrecoVendaMesa.Clear;
  txtPeso.Clear;
  txtQtdAtMesa.Clear;
  txtDescMesa.Clear;
  txtQtdMesa.Clear;
  qrProdMesa.SQL.Clear;
  txtProdMesa.Clear;
  txtProdMesa.SetFocus;
end;

procedure Tpdv.tabEstShow(Sender: TObject);
begin
  if naoPodeInserir = true then
  begin
    Button9.Enabled:=false;
  end
  else
  begin
    Button9.Enabled:=true;
  end;


  if caixa='FILIAL 2' then
  begin
    DBGrid2.Columns[0].Visible:=true;
    DBGrid2.Columns[1].Visible:=true;
    DBGrid2.Columns[2].Visible:=true;
    DBGrid2.Columns[3].Visible:=true;
    DBGrid2.Columns[4].Visible:=true;
    DBGrid2.Columns[5].Visible:=true;
    DBGrid2.Columns[6].Visible:=true;
  end
  else
  begin
    DBGrid2.Columns[0].Visible:=true;
    DBGrid2.Columns[1].Visible:=true;
    DBGrid2.Columns[2].Visible:=true;
    DBGrid2.Columns[3].Visible:=true;
    DBGrid2.Columns[4].Visible:=true;
    DBGrid2.Columns[5].Visible:=false;
    DBGrid2.Columns[6].Visible:=false;
  end;
end;

procedure Tpdv.rbMaiorIgualClick(Sender: TObject);
begin
  if txtTotal.Text<>'' then
  begin
    txtTotal.OnChange(Sender);
  end;
  if txtCV.Text<>'' then
  begin
    txtCV.OnChange(Sender);
  end;
end;

procedure Tpdv.rbMenorIgualClick(Sender: TObject);
begin
  rbMaiorIgual.OnClick(Sender);
end;

procedure Tpdv.btnDinheiroMesaClick(Sender: TObject);
label lb;
const
cjustif = #13#97#51;
cl12cpi = #13#77;
Esp =  #13+'P';
EscCR = #13;
Tab8 =#13#68#20;

var teveDesc,fin,total,dinheiro,ccredito,desconto,fiado,cdebito, idVendas,texto,cx,contador,produto,qtd,cont2:string;  arq:TextFile;   cont,z1,z:integer;

begin
  if txtTotalPagarMesa.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto lb; end;

  dinheiro:=txtDM.Text;
  if dinheiro='' then dinheiro:='0';
  ccredito:=txtccM.Text;
  if ccredito='' then ccredito:='0';
  cdebito:=txtCDM.Text;
  if cdebito='' then cdebito:='0';
  desconto:=txtDescM.Text;
  if desconto='' then desconto:='0';
  fiado:=txtFM.Text;
  if fiado='' then fiado:='0';

  if txtMesa.Text='' then txtMesa.Text:='0';

  total:=FormatFloat('0.00',StrToFloat(dinheiro)+StrToFloat(ccredito)+StrToFloat(cdebito)+StrToFloat(desconto)+StrToFloat(fiado));
  if (StrToFloat(total)<>StrToFloat(txtTotalPagarMesa.Text))then
  begin
   ShowMessage('Valores não conferem com o Total á Pagar'); goto lb;
  end;
  if StrToFloat(desconto) > 0 then
  begin
    teveDesc:='1';
  end
  else
  begin
    teveDesc:='0';
  end;


  if StrToFloat(txtTotalPagarMesa.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto lb; end;
 //INSERIR VENDAS
  if StrToFloat(Fiado)>0 then
  begin
    if idCliente='' then
    begin
      ShowMessage('Cliente é Obrigatório');
      goto lb;
    end
    else
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''','''+idCliente+''','''+txtMesa.Text+''','''+txtNome.Text+''','''+Tiravirgula(txtTotalPagarMesa.Text)+''',1,'''','''+teveDesc+''',0,0,0)');
        ExecSQL;
      end;
      msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
      idVendas:=FormatFloat('00',StrToFloat(qrConsulTemp.fieldbyname('cv').AsString));
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into vendas_pgto values(null,''FILIAL 2'','''+idVendas+''',null,');
      SQL.Add(''''+Tiravirgula(txtFM.Text)+''',''0'','''+data+''',null,''0'')');
      ExecSQL;
    end;
    
   end;
  end
  else
  begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''',null,'''+txtMesa.Text+''','''+txtNome.Text+''','''+Tiravirgula(txtTotalPagarMesa.Text)+''',''1'','''','''+teveDesc+''',''0'',''0'','''+IntToStr(evento)+''')');
        ExecSQL
      end;
      msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
      idVendas:=FormatFloat('00',StrToFloat(qrConsulTemp.fieldbyname('cv').AsString));
  end;
 { msql(qrBalde,'select id,dtCad from financeiro where dtCad='''+data+'''and fin=''VD'' and cx_or='''+caixa+'''',0,1);
  IF qrBalde.RecordCount > 0 then
  begin
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update financeiro set credito=credito+'''+Tiravirgula(txtTotalPagarMesa.Text)+''' where id='''+qrBalde.fieldbyname('id').AsString+'''');
     ExecSQL
    end;
    //se existir data maior
    msql(qrFin,'select id  from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad>'''+data+'''  limit 1',0,1);
    IF qrFin.RecordCount > 0 then
    begin
    //ler todas as datas maiores que atual
      msql(qrFin,'select id from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad>'''+data+''' ',0,1);
      while(not qrFin.eof)do
      begin
        //selecionar data anterior A MAIOR
        msql(qrFin2,'select credito as t from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad<'''+data+''' limit 1',0,1);
        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('update financeiro set saldAnt='''+Tiravirgula(qrFin2.fieldbyname('t').AsString)+''' where id='''+qrFin.fieldbyname('id').AsString+'''');
          ExecSQL
        end;
        qrFin.Next;
      end;
    end;
 //se existir data menor
    msql(qrFin,'select id  from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad<'''+data+'''  limit 1',0,1);
    IF qrFin.RecordCount > 0 then
    begin
    //ler todas as datas menores que atual
      msql(qrFin,'select id from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad<'''+data+''' ',0,1);
      while(not qrFin.eof)do
      begin

        msql(qrFin2,'select credito as t from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad>'''+data+''' limit 1',0,1);
        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('update financeiro set saldAnt='''+Tiravirgula(qrFin2.fieldbyname('t').AsString)+''' where id='''+qrFin.fieldbyname('id').AsString+'''');
          ExecSQL
        end;
        qrFin.Next;
      end;
    end;

  end
  else
  begin
    msql(qrFin,'select id  from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad>'''+data+'''  limit 1',0,1);
    IF qrFin.RecordCount > 0 then
    begin
    //ler todas as datas maiores que atual
      msql(qrFin,'select id from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad>'''+data+''' ',0,1);
      while(not qrFin.eof)do
      begin
        //selecionar data anterior A MAIOR
        msql(qrFin2,'select credito as t from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad<'''+data+''' limit 1',0,1);
        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('update financeiro set saldAnt='''+Tiravirgula(qrFin2.fieldbyname('t').AsString)+''' where id='''+qrFin.fieldbyname('id').AsString+'''');
          ExecSQL
        end;
        qrFin.Next;
      end;
    end
    else
    begin


    fin:='0';
    msql(qrFin,'select sum(credito) as total from financeiro where fin=''VD'' and cx_or='''+caixa+''' 	and dtCad<'''+data+'''',0,1);
     fin:= qrFin.fieldbyname('total').AsString;
    if fin='' then fin:='0';
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into financeiro values(null,'''+data+''',''VD'','''+caixa+''',');
      SQL.Add(''''+Tiravirgula(fin)+''','''+Tiravirgula(txtTotalPagarMesa.Text)+''',''0'')');
      ExecSQL
    end;

    end;
  end;
    }
  msql(qrAcao,'update mesa set sit=''FECHADA'' where mesa='''+txtMesa.Text+''' and dataCadastro='''+data+'''',0,0);

  //inserir forma pgto
    if StrToFloat(dinheiro)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''FILIAL 2'',''DINHEIRO'','''+Tiravirgula(dinheiro)+''')',0,0);
    end;
    if StrToFloat(desconto)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''FILIAL 2'',''DESCONTO'','''+Tiravirgula(desconto)+''')',0,0);
    end;
    if StrToFloat(ccredito)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''FILIAL 2'',''CCREDITO'','''+Tiravirgula(CCredito)+''')',0,0);
    end;
    if StrToFloat(cDebito)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''FILIAL 2'',''CDEBITO'','''+Tiravirgula(CDebito)+''')',0,0);
    end;
    if StrToFloat(Fiado)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''FILIAL 2'',''FIADO'','''+Tiravirgula(Fiado)+''')',0,0);
    end;//baixa estoque

  AssignFile(arq,'COM1');
  texto:=' SITIO DO LUIS                 '+DateToStr(now)+ ' '+TimeToStr(now);

  //inserir itens de vendas
  msql(qrConsulTemp,'select i.*,p.id as idProduto,p.descricao as produto from itens_vendas_tempMesa i inner join produto p on p.descricao=i.produto  where i.mesa='''+txtMesa.Text+''' and caixa='''+caixa+'''',0,1);
  while(not qrConsulTemp.Eof)do
  begin
    if cbImpMesa.Checked=true then
    begin
       if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=1 then
       begin
         for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString)do
         begin
           with VDOCaPrinter2 do
           begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                contador:= 'CV: '+idVendas;
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);
                Replicate(00, 54);
                Font.Size := 12;
                Font.Name := 'Verdana';
               // Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, centraliza('VALE 1',40), True);
                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);

                Previous;
                EndDoc;
            end;
       end;
    end;
    if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=2 then
    begin

       msql(qrContador,'select ct.id_conf,c.sigla,c.obs,ct.cont from contador ct inner join configtick c on ct.id_conf=c.id where ct.caixa='''+caixa+''' and  c.id_produto='''+qrConsulTemp.FieldByName('idProduto').AsString+'''',0,1);
      cont:= qrContador.fieldbyname('cont').AsInteger;

      for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString) do
      begin

      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into porcoes values(null,'''+data+''','''+TimeToStr(now)+''',''FILIAL 2'','''+IntToStr(cont)+''',');
        Sql.Add(''''+idVendas+''','''+qrConsulTemp.FieldByName('produto').AsString+''',''PENDENTE'',NULL)');
        ExecSQL;
      end;
        for z1:=1 to 2 do
        begin
          with VDOCaPrinter2 do
          begin
            BeginDoc;
            Font.Size := 8;
            Font.Name := 'Verdana';
            Font.Style := [fsBold];
            cont2:= 'Nº: '+IntToStr(cont);
            contador:= 'CV: '+idVendas;
            Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
            Print(00,' '+contador,true);


            Replicate(00, 54);

        //   contador2:= '10'+qrx.fieldbyname('id').AsString;
            Font.Size := 12;
            Font.Name := 'Verdana';
            //Print(00,'                                 '+ contador, True);
            Font.Size := 12;
            Font.Name := 'Verdana';

            Print(00, centraliza('VALE 1 - '+cont2,40), True);

            Font.Style := [fsBold];
            Font.Size := 18;
            Font.Name := 'Verdana';

            Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);
             Font.Size := 7;
            Font.Name := 'Verdana';

            Print(00,'', True);
            Print(00,qrContador.fieldbyname('obs').AsString, True);

            NewLine(15);
            EndDoc;
          end;
          end;
          cont := cont+1;
          msql(qrAcao,'update contador set cont = '''+IntToStr(cont)+''' where caixa='''+caixa+''' and id_conf='''+qrContador.fieldbyname('id_conf').asString+'''',0,0);
        end;
    end;
    end;
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into itens_vendas values(null,'''+caixa+''','''+idVendas+''','''+qrConsulTemp.fieldbyname('produto').asString+''',');
      SQL.Add(''''+qrConsulTemp.fieldbyname('quantidade').asString+''','''+Tiravirgula(qrConsulTemp.fieldbyname('peso').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('precoCompra').asString)+''','''+Tiravirgula(qrConsulTemp.fieldbyname('precoVenda').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('desconto').asString)+''',''1'','''+TimeToStr(now)+''')');
      ExecSQL;
    end;
           cx:='FILIAL 2';
    msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*strtofloat(qrConsulTemp.fieldbyname('quantidade').asString));
      inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrBalde.fieldbyname('produto').AsString,
      '0',qtd,
      '0','0','0',idUsuario,'1','', 0,idVendas);
    end;
    inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrConsulTemp.fieldbyname('produto').asString,
      '0',qrConsulTemp.fieldbyname('quantidade').asString,
      '0','0','0',idUsuario,'1','', 0,idVendas);

    qrConsulTemp.Next;
  end;
  //deletar vendas temp
  btnLimparMesa.Click;
  //limpar
  idCliente:='';
  txtPrecoVendaMesa.Clear;
  txtVPMesa.Clear;
  txtTrocom.Clear;
  txtDM.Clear;
  txtCCm.Clear;
  txtCdm.Clear;
  txtFM.Clear;
  txtDescM.Clear;
  txtTotalPagarMesa.Clear;
  txtQtdAtMesa.Clear;
  txtDescMesa.Clear;
  txtMesa.Clear;
  txtNome.Clear;
  txtQtdMesa.Clear;
  txtProdMesa.Clear;
  txtProdMesa.SetFocus;
  lbClientem.Visible:=false;
  //cbImpMesa.Checked:=true;
  txtCCm.OnChange(Sender);
  lb:
 { if txtTotalPagarMesa.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto lb; end;

  dinheiro:=txtDM.Text;
  if dinheiro='' then dinheiro:='0';
  ccredito:=txtCCM.Text;
  if ccredito='' then ccredito:='0';
  cdebito:=txtCDM.Text;
  if cdebito='' then cdebito:='0';
  desconto:=txtDescM.Text;
  if desconto='' then desconto:='0';
  fiado:=txtFM.Text;
  if fiado='' then fiado:='0';

  total:=FormatFloat('0.00',StrToFloat(dinheiro)+StrToFloat(ccredito)+StrToFloat(cdebito)+StrToFloat(desconto)+StrToFloat(fiado));
  if (StrToFloat(total)<>StrToFloat(txtTotalPagarMesa.Text))then
  begin
   ShowMessage('Valores não conferem com o Total á Pagar'); goto lb;
  end;
  if StrToFloat(desconto) > 0 then
  begin
    teveDesc:='1';
  end
  else
  begin
    teveDesc:='0';
  end;

  if StrToFloat(txtTotalPagarMesa.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto lb; end;
 //INSERIR VENDAS

 msql(qrAcao,'update mesa set sit=''FECHADA'' where mesa='''+txtMesa.Text+'''',0,0);

  if StrToFloat(Fiado)>0 then
  begin
    if idCliente='' then
    begin
      ShowMessage('Cliente é Obrigatório');
      goto lb;
    end
    else
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''','''+idCliente+''','''+txtMesa.Text+''','''+txtNome.Text+''','''+Tiravirgula(txtTotalPagarMesa.Text)+''',''1'','''','''+teveDesc+''',''0'',''0'',''0'')');
        ExecSQL;
      end;

   end;
  end
  else
  begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add(''''+idUsuario+''',null,'''+txtMesa.Text+''','''+txtNome.Text+''','''+Tiravirgula(txtTotalPagarMesa.Text)+''',''1'','''',''0'','''+teveDesc+''',''0'',''0'',''0'')');
        ExecSQL
      end;
  end;
  msql(qrConsulTemp2,'select max(id) as cv from vendas where caixa='''+caixa+'''',0,1);
  idVendas:=qrConsulTemp2.fieldbyname('cv').AsString;

  if StrToFloat(Fiado)>0 then
  begin

  end;

  //inserir forma pgto
    if StrToFloat(dinheiro)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''DINHEIRO'','''+Tiravirgula(dinheiro)+''')',0,0);
    end;
    if StrToFloat(desconto)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''DESCONTO'','''+Tiravirgula(desconto)+''')',0,0);
    end;
    if StrToFloat(ccredito)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''CCREDITO'','''+Tiravirgula(CCredito)+''')',0,0);
    end;
    if StrToFloat(cDebito)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''CDEBITO'','''+Tiravirgula(CDebito)+''')',0,0);
    end;
    if StrToFloat(Fiado)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''FIADO'','''+Tiravirgula(Fiado)+''')',0,0);
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into vendas_pgto values(null,'''+caixa+''','''+idVendas+''',null,');
      SQL.Add(''''+Tiravirgula(txtFM.Text)+''',''0'','''+data+''',null,''0'')');
      ExecSQL;
    end;

     { with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into mov_vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(Now)+''',');
        SQL.Add('''VENDAS'','''+idVendas+''','''+idCliente+''',');
        SQL.Add(''''+idUsuario+''',''0'',');
        SQL.Add(''''+Tiravirgula(fiado)+''',''0'',''1'',''0'')');
        ExecSQL;
      end; }
   // end;//baixa estoque

  {AssignFile(arq,'COM3');
  texto:=' SITIO DO LUIS                 '+DateToStr(now)+ ' '+TimeToStr(now);

  //inserir itens de vendas
  msql(qrConsulTemp,'select * from itens_vendas_tempMesa   where caixa='''+caixa+'''',0,1);
  while(not qrConsulTemp.Eof)do
  begin
    if cbImp.Checked=true then
    begin
       if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=1 then
       begin
         for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString)do
         begin
           with VDOCaPrinter2 do
           begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                contador:= 'CV: '+idVendas;
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);
                Replicate(00, 54);
                Font.Size := 12;
                Font.Name := 'Verdana';
               // Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, centraliza('VALE 1',40), True);
                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);

                Previous;
                EndDoc;
            end;
       end;
    end;
    if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=2 then
    begin

       msql(qrContador,'select cont from contador',0,1);
      cont:= qrContador.fieldbyname('cont').AsInteger;

      for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString) do
      begin

            with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into porcoes values(null,'''+data+''','''+TimeToStr(now)+''','''+caixa+''','''+IntToStr(cont)+''',');
        Sql.Add(''''+idVendas+''','''+qrConsulTemp.FieldByName('produto').AsString+''',''PENDENTE'',NULL)');
        ExecSQL;
      end;

        for z1:=1 to 2 do
        begin
          with VDOCaPrinter2 do
          begin
            BeginDoc;
            Font.Size := 8;
            Font.Name := 'Verdana';
            Font.Style := [fsBold];
            cont2:= 'Nº: '+IntToStr(cont);
            contador:= 'CV: '+idVendas;
            Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
            Print(00,' '+contador,true);


            Replicate(00, 54);

        //   contador2:= '10'+qrx.fieldbyname('id').AsString;
            Font.Size := 12;
            Font.Name := 'Verdana';
            //Print(00,'                                 '+ contador, True);
            Font.Size := 12;
            Font.Name := 'Verdana';

            Print(00, centraliza('VALE 1 - '+cont2,40), True);

            Font.Style := [fsBold];
            Font.Size := 18;
            Font.Name := 'Verdana';

            Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

            NewLine(15);
            EndDoc;
          end;
          end;
          cont := cont+1;
          msql(qrContador,'update contador set cont = '''+IntToStr(cont)+'''',0,0);
        end;
    end;
    end;
    with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into itens_vendas values(null,'''+caixa+''','''+idVendas+''','''+qrConsulTemp.fieldbyname('produto').asString+''',');
      SQL.Add(''''+qrConsulTemp.fieldbyname('quantidade').asString+''','''+Tiravirgula(qrConsulTemp.fieldbyname('peso').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('precoCompra').asString)+''','''+Tiravirgula(qrConsulTemp.fieldbyname('precoVenda').asString)+''',');
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('desconto').asString)+''',''1'','''+TimeToStr(now)+''')');
      ExecSQL;
    end;
    if caixa='MATRIZ 2' then
    begin
      cx:='MATRIZ';
    end
    else
    begin
      cx:=caixa;
    end;

    msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*strtofloat(qrConsulTemp.fieldbyname('quantidade').asString));
      inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrBalde.fieldbyname('produto').AsString,
      '0',qtd,
      '0','0','0',idUsuario,'1','');
    end;
    inserirControleEstoque(qrAcao,cx,
      data,'VENDAS',
      qrConsulTemp.fieldbyname('produto').asString,
      '0',qrConsulTemp.fieldbyname('quantidade').asString,
      '0','0','0',idUsuario,'1','');

    qrConsulTemp.Next;
  end;
  //deletar vendas temp
 btnLimparMesa.Click;



  //limpar
  idCliente:='';
  txtPrecoVendaMesa.Clear;
  txtMesa.Clear;
  txtNome.Clear;
  txtVPMesa.Clear;
  txtTrocoM.Clear;
  txtDM.Clear;
  txtCCM.Clear;
  txtCdM.Clear;
  txtFM.Clear;
  txtDesc.Clear;
  txtTotalPagarMesa.Clear;
  txtQtdAtMesa.Clear;
  txtDescM.Clear;
  txtQtdMesa.Clear;
    txtQtdMesa.Clear;
  txtProdMesa.Clear;
  txtProdMesa.SetFocus;
  lbCliente.Visible:=false;
  cbImpMesa.Checked:=true;
  txtCCM.OnChange(Sender);
  lb:  }
end;

procedure Tpdv.Button1Click(Sender: TObject);
var descricao,total:string; rp:integer;
begin
    rp:=application.MessageBox('Deseja realmente gravar a Diferença, lembre-se que não poderá ser excluso no Movimento Diversos?','Confirmação',4);
    if rp=6 then
    begin
   if StrToFloat(txtFinalEnc.Text)> StrToFloat(txtSald.Text)then
   begin
    descricao:='SOBRA DO DIA: '+txtDataEncerra.Text;
    with qrMD do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
      SQL.Add('''C'',''MD'','''+descricao+''','''+Tiravirgula(txtDiferenca.Text)+''',''0'',''1'','''+idUsuario+''',');
      SQL.Add('''SOBRA/FALTA'',''MOV.DIVERSOS'',''0'',''0'', null, null, null)');
      ExecSQL;
    end;

   end
   else
   if StrToFloat(txtFinalEnc.Text)< StrToFloat(txtSald.Text)then
   begin
     descricao:='FALTA DO DIA: '+txtDataEncerra.Text;
      with qrMD do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add('''D'',''MD'','''+descricao+''',''0'','''+Tiravirgula(txtDiferenca.Text)+''',''1'','''+idUsuario+''',');
        SQL.Add('''SOBRA/FALTA'',''MOV.DIVERSOS'',''0'',''0'', null, null, null)');
        ExecSQL;
      end;

   end
   else
   if StrToFloat(txtFinalEnc.Text)= StrToFloat(txtSald.Text)then
   begin
     descricao:='CAIXA ZERADO: '+txtDataEncerra.Text;
      with qrMD do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.Add('''D'',''MD'','''+descricao+''',''0'','''+Tiravirgula(txtFinalEnc.Text)+''',''1'','''+idUsuario+''',');
        SQL.Add('''CAIXA ZERADO'',''MOV.DIVERSOS'',''0'',''0'', null, null, null)');
        ExecSQL;
      end;

   end;
   txtFinalEnc.Clear;
   txtDiferenca.Clear;
   ShowMessage('Registro gravado com sucesso');
   TabSheet5.PageControl.ActivePageIndex:=1;
   btnConsMD.Click;
   end;
end;

procedure Tpdv.cbCategoriaSelect(Sender: TObject);
begin
  if cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
    cbFuncionario.Enabled:=TRUE;
  END
  else
  begin
    cbFuncionario.Enabled:=FALSE;
  end;
end;

procedure Tpdv.Transmisso1Click(Sender: TObject);
begin
//  transmissao.txtData.Text:=data2;
//  transmissao.showModal;
end;

procedure Tpdv.txtCCChange(Sender: TObject);
var ttGeral,d,cc,cd,f,desc,resultado:string;
begin
  if txtTotalPagar.Text<>''then
  begin
    if txtFiado.Text='' then txtFiado.Text:='0';
    txtDinheiro.Text:=FormatFloat('0.00',StrToFloat(txtTotalPagar.Text)-((StrToFloatdef(txtDesc.Text,0)+(StrToFloatdef(txtFiado.Text,0)+StrToFloatdef(txtcc.Text,0)+StrToFloatdef(txtcd.Text,0)))));
  end;
end;

procedure Tpdv.txtCdChange(Sender: TObject);
begin
  txtCC.OnChange(Sender);
end;

procedure Tpdv.txtDescChange(Sender: TObject);
begin
  txtCC.OnChange(Sender);
end;

procedure Tpdv.txtFiadoChange(Sender: TObject);
begin
  txtCC.OnChange(Sender);
end;

procedure Tpdv.txtCCKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtCd.SetFocus;
  end;
end;

procedure Tpdv.txtCdKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtDesc.SetFocus;
  end;
  if key=#27 then
  begin
    txtCC.SetFocus;
  end;
end;

procedure Tpdv.txtDescKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtFiado.SetFocus;
  end;
  if key=#27 then
  begin
    txtCD.SetFocus;
  end;
end;

procedure Tpdv.txtValorPagoChange(Sender: TObject);
begin
  if txtValorPago.Text<>''then
  begin
    txtTroco.Text:=FormatFloat('0.00',StrToFloat(txtValorPago.Text)-StrToFloat(txtTotalPagar.Text));
  end
  else
  txtTroco.Clear;
end;

procedure Tpdv.txtFiadoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#27 then
  txtDesconto.SetFocus;
end;

procedure Tpdv.txtDescontoPExit(Sender: TObject);
var rp:integer;  ms,descR,desc2,desconto,pVenda:string;
begin
  rp:=application.MessageBox('O Desconto é prejudicial para a Empresa, Deseja realmente realizar a operação?','Alerta',4);
  if rp=6 then
  begin
    desconto:=txtDescontoP.Text;
    pVenda:=txtPrecoVenda.Text;
    if desconto<>'' then
    begin
      if(StrToFloat(desconto)> StrToFloat(nivel))then
      begin
        ShowMessage('Percentual de desconto não permitido');
        txtDescontoP.Clear;
      end;
    end;
    txtQtd.SetFocus;
  end
  else
  begin
    txtDescontoP.Clear;
    txtQtd.SetFocus;
  end;
  txtDesconto.Clear;
end;

procedure Tpdv.txtDescontoPKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQtd.SetFocus;
  end;
  if key=#27 then
  begin
    txtProduto.Clear;
    txtProduto.SetFocus;
  end;
end;

procedure Tpdv.DBGrid6DblClick(Sender: TObject);
begin
   msql(qrAcao,'delete from itens_vendas_tempmesa where id='''+qrConsultarMesa.fieldbyname('id').AsString+'''',0,0);
  consultarVendasMesa;
  txtCCM.OnChange(Sender);
end;

procedure Tpdv.txtVPMesaChange(Sender: TObject);
begin
  if txtVPMesa.Text<>''then
  begin
    txtTrocoM.Text:=FormatFloat('0.00',StrToFloat(txtVPMesa.Text)-StrToFloat(txtTotalPagarMesa.Text));
  end
  else
  txtTrocoM.Clear;
end;

procedure Tpdv.txtCCMChange(Sender: TObject);
var ttGeral,d,cc,cd,f,desc,resultado:string;
begin
  if txtTotalPagarMesa.Text<>''then
  begin
    if txtFM.Text='' then txtFM.Text:='0';
    txtDM.Text:=FormatFloat('0.00',StrToFloat(txtTotalPagarMesa.Text)-((StrToFloatdef(txtDescM.Text,0)+(StrToFloatdef(txtFM.Text,0)+StrToFloatdef(txtCCM.Text,0)+StrToFloatdef(txtCDM.Text,0)))));
  end;
end;

procedure Tpdv.txtCCMKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtCDM.SetFocus;
  end;
end;

procedure Tpdv.txtCDMChange(Sender: TObject);
begin
  txtCCM.OnChange(Sender);
end;

procedure Tpdv.txtCDMKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtDescM.SetFocus;
  end;
  if key=#27 then
  begin
    txtCCM.SetFocus;
  end;
end;

procedure Tpdv.txtDescMChange(Sender: TObject);
begin
  txtCCM.OnChange(Sender)
end;

procedure Tpdv.txtDescMKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtFM.SetFocus;
  end;
  if key=#27 then
  begin
    txtCDM.SetFocus;
  end;
end;

procedure Tpdv.txtFMChange(Sender: TObject);
begin
  txtCCM.OnChange(Sender);
end;

procedure Tpdv.txtFMKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#27 then
  txtDescM.SetFocus;
end;

procedure Tpdv.btnDClick(Sender: TObject);
 var motivo,t:string; arq:TextFile; qtd,total:string; tt:real;

 label x;
begin
  motivo := inputbox('Aviso', 'Informe o número de clientes da mesa', '');
  if txtMesa.Text='' then
  begin
    ShowMessage('Mesa é obrigatória');
    goto x;
  end;

  AssignFile(arq,'COM1');


  //inserir itens de vendas
//  msql(qrConsulTemp,'select * from itens_vendas_tempMesa   where caixa='''+caixa+'''',0,1);
//  while(not qrConsulTemp.Eof)do
//  begin
     with VDOCaPrinter3 do
     begin
          BeginDoc;
          Font.Size := 9;
          Font.Name := 'Verdana';
          Font.Style := [fsBold];
          Print(00,'                        Sítio do Luis             ',true);
          Print(00,  '',TRUE);
          Print(00,  '',TRUE);
          Font.Size := 6;
          Font.Name := 'Verdana';
          Print(00, centraliza('     Endereço: Estr. Ilda Alves Pinheiro, 440 - Três Fontes',10),true);
          Print(00, '                         Queimados, RJ - 26382-565    ',true);
          Replicate(00, 80);  //67
          Font.Size := 7;
          Font.Name := 'Arial';
          if txtNome.Text<>'' then
          begin
            Print(00, ' Mesa:'+txtMesa.Text+' - '+txtNome.Text+'                         '+DateToStr(now)+ ' '+TimeToStr(now)+'',true);
          end
          else
          begin
            Print(00, ' Mesa:'+txtMesa.Text+'                                            '+DateToStr(now)+ ' '+TimeToStr(now)+'',true);
          end;
          Font.Style := [fsBold];
          Font.Size := 12;
          Font.Name := 'Verdana';
          Print(00, '', True);
          Print(00, '            DEMONSTRATIVO    ', True);
          Print(00, '', True);
          Font.Size := 7;
          Font.Name := 'Verdana';
          Print(00, centraliza(' CÓDIGO                  DESCRIÇÃO',10),true);
          Print(00, centraliza('   QTD     PESO                      VL. UNI   TOTAL',10),true);
          Replicate(00, 58); //45
          tt:=0;
          msql(qrConsulTemp,'select * from itens_vendas_tempMesa  where mesa='''+txtMesa.Text+'''',0,1);// where caixa='''+caixa+'''
          while(not qrConsulTemp.Eof)do
          begin
            Print(00,centraliza(' '+
                  FormatFloat('00',StrToInt(qrConsulTemp.fieldbyname('id').AsString))+'                      '+
                  qrConsulTemp.fieldbyname('produto').AsString
                 ,10), True);
                 if(StrToFloat(qrConsulTemp.fieldbyname('peso').AsString)>0)then
                 begin
                   total:=FormatFloat('0.00',(StrToFloat(qrConsulTemp.fieldbyname('precoVenda').AsString)-
                         StrToFloat(qrConsulTemp.fieldbyname('desconto').AsString)) * StrToFloat(qrConsulTemp.fieldbyname('peso').AsString));
                 end
                 else
                 begin
                   total:=FormatFloat('0.00',(StrToFloat(qrConsulTemp.fieldbyname('precoVenda').AsString)-
                         StrToFloat(qrConsulTemp.fieldbyname('desconto').AsString)) * StrToFloat(qrConsulTemp.fieldbyname('quantidade').AsString));
                 end;

            Print(00,centraliza('    '+
                  FormatFloat('00',StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString))+'   x   '+
                  FormatFloat('0.00',StrToFloat(qrConsulTemp.fieldbyname('peso').AsString))+'         x        '+
                  FormatFloat('0.00',StrToFloat(qrConsulTemp.fieldbyname('precoVenda').AsString))+'    '+
                  total
                 ,10), True);

                 tt:=tt+StrToFloat(total);

            qrConsulTemp.Next;
          end;
          Replicate(00, 45);
          Print(00, '', True);
          Print(00, centraliza('                                           TOTAL: '+FormatFloat('0.00',tt),10),true);
          Print(00, '', True);
          IF motivo='' then motivo:='0';
          if(StrToInt(motivo)> 0)then
          begin
             qtd:=FormatFloat('0.00',tt / StrToFloat(motivo));
             Print(00, centraliza('                                VL P/PESSOA: '+FormatFloat('0.00',StrToFloat(qtd)),10),true);
          end;
          NewLine(15);

          Previous;
          EndDoc;
      end;
   //   qrConsulTemp.Next;
  //  end;

  x:
end;

procedure Tpdv.BitBtn7Click(Sender: TObject);
begin
  txtNome.Clear;
  msql(qrAcao,'delete from itens_vendas_tempMesa where mesa=''0''',0,0);
txtMesa.Text:=IntToStr(0);
  txtProdMesa.SetFocus;
  txtProdMesa.Clear;
  qrConsultarMesa.SQL.Clear;
end;

procedure Tpdv.ConfigTickets1Click(Sender: TObject);
begin
  ConfigTick.caixa:=caixa;
  configtick.showmodal;
end;

function Tpdv.GetStateK(Key: integer): boolean;
begin
Result := Odd (GetKeyState (Key));
end;

procedure Tpdv.ConfigF111Click(Sender: TObject);
begin
  configf11.showmodal;
end;

procedure Tpdv.Timer3Timer(Sender: TObject);
begin
  msql(qrAcao,'select * from import_ze_delivery',0,1);
  if (qrAcao.RecordCount = 0)then
  begin
      Button4.Enabled:=true;
  end;
  if caixa='FILIAL 2' THEN
  BEGIN
    with qrM do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select id from mesa where dataCadastro='''+data+''' and sit=''ABERTA''');
      Open;
    end;
    if qrM.RecordCount > 0 then
    begin
      with label6 do
      begin
        if (visible = false) then
        begin
          visible := true;
        end
        else
        begin
          visible := false;
        end;
        application.ProcessMessages;
      end;
    end;
  END;

    cbImp.Enabled:=cbImpressao;
    cbImpMesa.Enabled:=cbImpressaoMesa;


end;

procedure Tpdv.Label6Click(Sender: TObject);
begin
  with mesa.qrP do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from mesa where dataCadastro='''+data+''' and mesa<>0 order by mesa asc');
    Open;
  end;
  mesa.Show;
end;

procedure Tpdv.ConfigCombo1Click(Sender: TObject);
begin
  configCombo.showmodal;
end;

procedure Tpdv.cbEventoVendasClick(Sender: TObject);
begin
  if cbEventoVendas.Checked = true then
  begin
    evento:=1;
  end
  else
  begin
    evento:=0;
  end;
end;

procedure Tpdv.Zedelivery1Click(Sender: TObject);
begin
  movze.idUsuario:=idUsuario;
  movze.data:=data;
  movZe.show;
end;



procedure Tpdv.Button2Click(Sender: TObject);
var rp:integer; motivo:string;
label x;
begin
if Edit1.Text='' then begin ShowMessage('Selecione o movimento antes de excluir');
goto x; end;
    rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
    if rp=6 then
    begin
      IF(cbCategoria.Text  = 'SALDO ANTERIOR') THEN
      BEGIN
       ShowMessage('Não é possivel excluir Saldo Anterior');
       goto x;
      END;
      motivo := inputbox('Alerta', 'Digite o motivo da exclusão.', '');
      if motivo = '' then
      begin
         ShowMessage('Informe o Motivo');
         goto x;
      end;

      IF(qrConsMD.fieldbyname('CATEGORIA').AsString  = 'CAIXA ZERADO') THEN
      BEGIN
       ShowMessage('Não é possivel excluir Caixa Zerado');
      END
      ELSE
      IF(qrConsMD.fieldbyname('CATEGORIA').AsString  = 'SALDO ANTERIOR') THEN
      BEGIN
       ShowMessage('Não é possivel excluir Saldo Anterior');
      END
      ELSE
      IF(qrConsMD.fieldbyname('CATEGORIA').AsString  = 'SOBRA/FALTA') THEN
      BEGIN
       ShowMessage('Não é possivel excluir Sobra ou Falta');
      END
      ELSE
      IF(qrConsMD.fieldbyname('CATEGORIA').AsString  = 'CAIXA ZERADO') THEN
      BEGIN
       ShowMessage('Não é possivel excluir Caixa zerado');
      END
      ELSE
      BEGIN
        msql(qrMD,'update mov set ativo=0,motivo='''+motivo+''',tipo_motivo=''EXCLUSÃO'' where caixa='''+caixa+''' and id='''+Edit1.Text+'''',0,0);
        msql(qrMD,'update controleFuncionario set ativo=0 where id_mov='''+Edit1.Text+'''',0,0);
            txtDescricao.Clear;
    txtValor.Clear;
    cbCategoria.ItemIndex:=-1;
    cbFuncionario.ItemIndex:=-1;
    cbCategoria.SetFocus;
    cbCategoria.DroppedDown:=true;
    btnConsMD.Click;
      end;
  end;
  x:
end;

procedure Tpdv.btnEditarClick(Sender: TObject);
label x;
var id,evento:integer;
begin
      IF( cbCategoria.Text = 'SALDO ANTERIOR') THEN
      BEGIN
       ShowMessage('Não é possivel editar Saldo Anterior');
       goto x;
      END;
  if  cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
    if cbFuncionario.Text='' then
    begin
      ShowMessage('Funcionário Obrigatório');
      goto x;
    end;
    if cbCD.Text='C' then
    begin
      ShowMessage('Não é possivel lançar Crédito do Funcionário');
      goto x;
    end;
  end;
  if  cbFuncionario.Text<>'' then
  begin
    if cbCategoria.Text<>'PGTO FUNCIONARIOS' then
    begin
      ShowMessage('Categoria Inválida');
      goto x;
    end;
  end;
  if(cbCD.Text<>'')and(cbCategoria.Text<>'')and(txtDescricao.Text<>'')and(txtValor.Text<>'')then
  begin
    msql(qrMaxIdMD,'select max(id)as id from mov',0,1);
    id:=qrMaxIdMD.fieldbyname('id').AsInteger + 1;
    if cbCD.Text='C' then
    begin
      if cbCategoria.Text='PGTO FUNCIONARIOS' then
      begin
        with qrMD do
        begin
          Close;
          SQL.Clear;
        SQL.Add('update controleFuncionario set debito=0,credito='''+Tiravirgula(txtValor.Text)+''',');
        SQL.Add('funcionario='''+cbFuncionario.Text+''' where id_mov='''+Edit1.Text+'''');
          ExecSQL;
        end;

      end;
      with qrMD do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update mov set descricao='''+RemoveAcento(trim(txtDescricao.Text))+''',cd=''C'',debito=0,credito='''+Tiravirgula(txtValor.Text)+''',');
        SQL.Add('categoria='''+cbCategoria.Text+''',funcionario='''+cbFuncionario.Text+''',tipo_motivo=''EDIÇÃO'' where id='''+Edit1.Text+'''');
        ExecSQL;
      end;

    end
    else
    if cbCD.Text='D' then
    begin
      if cbEvento.Checked=true then
      begin
        evento:=1;
      end
      else
      begin
        evento:=0;
      end;
      if cbCategoria.Text='PGTO FUNCIONARIOS' then
      begin
        with qrMD do
        begin
          Close;
          SQL.Clear;
        SQL.Add('update controleFuncionario set credito=0,debito='''+Tiravirgula(txtValor.Text)+''',');
        SQL.Add('funcionario='''+cbFuncionario.Text+''' where id_mov='''+Edit1.Text+'''');
          ExecSQL;
        end;

      end;
      with qrMD do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update mov set cd=''D'',descricao='''+RemoveAcento(trim(txtDescricao.Text))+''',credito=0,debito='''+Tiravirgula(txtValor.Text)+''',');
        SQL.Add('categoria='''+cbCategoria.Text+''',funcionario='''+cbFuncionario.Text+''',tipo_motivo=''EDIÇÃO'' where id='''+Edit1.Text+'''');
        ExecSQL;
      end;
    end;

    txtDescricao.Clear;
    txtValor.Clear;
    cbCategoria.ItemIndex:=-1;
    cbFuncionario.ItemIndex:=-1;
    cbCategoria.SetFocus;
    cbCategoria.DroppedDown:=true;
    btnConsMD.Click;
  end
  else
  begin
    ShowMessage('Todos os campos são Obrigatórios');
  end;
  x:


end;

procedure Tpdv.Button3Click(Sender: TObject);
var total:string;
begin
  with qrZe do
    begin
      close;
      SQL.Clear;
      SQL.Add('select i.dtCad,hora,numero_pedido,produto,quantidade,preco_real,markup,preco_unit,coalesce(d.desconto,0) as desconto,');
      SQL.Add('((preco_real * quantidade) - coalesce(d.desconto,0)) as subTotal from import_ze_delivery i left join descontoZe d on i.numero_pedido=d.pedido  order by i.dtCad desc');
      Open;
    end;
  TNumericField(pdv.qrZe.FieldByName('preco_real')).DisplayFormat := '0.00';
  TNumericField(pdv.qrZe.FieldByName('preco_unit')).DisplayFormat := '0.00';
  TNumericField(pdv.qrZe.FieldByName('subTotal')).DisplayFormat := '0.00';
  TNumericField(pdv.qrZe.FieldByName('desconto')).DisplayFormat := '0.00';
  TNumericField(pdv.qrZe.FieldByName('quantidade')).DisplayFormat := '00';
   msql(qrAcao,'SELECT SUM((quantidade * preco_real) - coalesce(d.desconto,0)) as total FROM import_ze_delivery i left join descontoZe d on i.numero_pedido=d.pedido ',0,1);
  total:= qrAcao.fieldbyname('total').AsString;
    txtTTPan.Text:='';
  if total='' then total:='0';
  txtTTPan.Text:=FormatFloat('0.00', StrToFloat(total));
  end;
procedure Tpdv.tabZeShow(Sender: TObject);
begin
button3.click;
end;

procedure Tpdv.Button4Click(Sender: TObject);
begin
  zeDelivery.show;
end;

procedure Tpdv.Button5Click(Sender: TObject);
begin
  msql(qrAcao,'select nomeArquivo from finalizaze where nomeArquivo='''+nomeArq.Text+'''',0,1);
  if qrAcao.RecordCount > 0 then
  begin
      msql(qrAcao,'delete from finalizaze where nomeArquivo='''+nomeArq.Text+'''',0,0);
  end;
  msql(qrAcao,'delete from import_ze_delivery',0,0);
  msql(qrAcao,'delete from freteze',0,0);
  msql(qrAcao,'delete from descontoze',0,0);
  txtDataZe.Clear;
  nomeArq.Clear;
  Button3.Click;
end;

procedure Tpdv.cbCategoriaZeSelect(Sender: TObject);
begin
  tipo:=qrCategoria.fieldbyname('cd').AsString
end;

procedure Tpdv.BitBtn8Click(Sender: TObject);
var total,idVendas,dtCad,dinheiro,frete,cartao,desconto,ze,hora,numero,produto,quantidade,precoUnit,precoReal,data,teveDesc:string;
label x;
begin
  if txtdataZE.Text ='  /  /    ' then
  begin
    ShowMessage('Esqueceu de importar tudo abestado, a ideia nao é essa, coloque qualquer data da planilha e comece novamente');
    goto x;
  end;
      with qrAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into vendas values(null,''ZE DELIVERY'','''+CONVDT(txtdataZE.text)+''','''+TimeToStr(now)+''',');
      SQL.Add(''''+idUsuario+''',null,null,null,''0.00'',''1'','''',null,''0'',''0'',''0'')');
      ExecSQL
    end;
    msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
    idVendas:=FormatFloat('00',StrToFloatdef(qrConsulTemp.fieldbyname('cv').AsString,0));
    msql(qrEstoque,'select * from import_ze_delivery where dtcad='''+CONVDT(txtdataZE.text)+'''',0,1);
    while not qrEstoque.Eof do
    begin
      dtCad:=  convdt(qrEstoque.fieldbyname('dtCad').asString);
      hora:=  qrEstoque.fieldbyname('hora').asString;
      numero:=  qrEstoque.fieldbyname('numero_pedido').asString;
      {msql(qrConfigPack,'select id_produto,quantidade from configPack where descricao='''+qrEstoque.fieldbyname('produto').asString+'''',0,1);
      if(qrConfigPack.RecordCount > 0)then
      begin
        msql(qrPack,'select * from produto where id = '''+qrConfigPack.fieldbyname('id_produto').asString+'''',0,1);
        produto:=  qrPack.fieldbyname('descricao').asString;
        quantidade:= FormatFloat('00',StrToFloat(qrConfigPack.fieldbyname('quantidade').asString) * StrToFloat(qrEstoque.fieldbyname('quantidade').asString));
        precoUnit:= FormatFloat('0.00',StrToFloat(qrPack.fieldbyname('precoCompra').AsString));
        precoReal:=  FormatFloat('0.00',StrToFloat(qrPack.fieldbyname('precoVenda').asString));
      end
      else
      begin }
        produto:=  qrEstoque.fieldbyname('produto').asString;
        quantidade:= qrEstoque.fieldbyname('quantidade').asString;
        precoUnit:= FormatFloat('0.00',StrToFloat(qrEstoque.fieldbyname('preco_unit').AsString));
        precoReal:=  qrEstoque.fieldbyname('preco_real').asString;
      //end;

      desconto:=  qrEstoque.fieldbyname('desconto').asString;
      if desconto='' then desconto:='0';
      msql(qrt,'select * from produto where descricao='''+produto+'''',0,1);
      if(qrt.RecordCount =0)then
      begin
        msql(qrt2,'insert into produto values(null,''3'', '''+RemoveAcento(produto)+''',''1'',''QTD'','''+Tiravirgula(precoUnit)+''','''+Tiravirgula(precoReal)+''',null,null)',0,0);
      end;
      msql(qrt2,'update produto set precoCompra='''+Tiravirgula(precoUnit)+''',precoVenda='''+Tiravirgula(precoReal)+''' where descricao='''+produto+'''',0,0);
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into itens_vendas values(null,''ZE DELIVERY'',');
        SQL.Add(''''+idVendas+''','''+produto+''',');
        SQL.Add(''''+quantidade+''',''0'',');
        SQL.Add(''''+Tiravirgula(precoUnit)+''',');
        SQL.Add(''''+Tiravirgula(precoReal)+''',');
        SQL.Add(''''+Tiravirgula(desconto)+''',''1'','''+TimeToStr(now)+''')');
        ExecSQL;
      end;
       inserirControleEstoque(qrAcao,'ZE DELIVERY',
          dtCad,'VENDAS',
          produto,
          '0',quantidade,
          '0','0','0','1','1','', 0,idVendas);
      qrEstoque.Next;
    end;
  msql(qrAcao,'delete from import_ze_delivery where dtCad='''+convdt(txtDataZe.Text)+'''',0,0);
  msql(qrAcao,'delete from descontoZe where dtCad='''+convdt(txtDataZe.Text)+'''',0,0);
  msql(qrAcao,'select min(dtCad) as dtCad from import_ze_delivery',0,1);
 txtDataZe.Text:= qrAcao.fieldbyname('dtCad').asString;
  qrZe.SQL.Clear;
  txtTTPan.Text:='';
  ShowMessage('Importação realizada com sucesso');
  Button3.Click;
  x:
end;

procedure Tpdv.Button6Click(Sender: TObject);
begin
  planilhas.show;
end;

procedure Tpdv.Button7Click(Sender: TObject);
begin
  configPack.showModal;
end;

procedure Tpdv.Button8Click(Sender: TObject);
label x;
var    rp:integer; //motivo:string;
begin
  {msql(qrEC,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''ENCERRA CAIXA''',0,1);
  if qrEC.RecordCount = 0 then
  begin
    ShowMessage('Não foi transmitido');
    goto x;
  end; }
  msql(qrEC,'select * from atualiza_serv where caixa='''+caixa+''' and dtCad='''+data+''' and modulo=''ENCERRA CAIXA''',0,1);
  if qrEC.RecordCount > 0 then
  begin
    ShowMessage('Já foi encerrado');
    goto x;
  end;

   rp:=application.MessageBox('Deseja encerrar o caixa?','Confirmação',4);
   if rp=6 then
   begin
         //motivo := inputbox('Alerta', 'Observação', '');
        msql(qrEC,'select * from encerra_caixa where dtCad = '''+data+''' and caixa='''+caixa+'''',0,1);
        if qrEC.RecordCount > 0 then
        begin
          msql(qrAcao,'update encerra_caixa set status = ''ENCERRADO'' where id = '''+qrEC.fieldbyname('id').AsString+'''',0,0);
        end
        else
        begin
          msql(qrAcao,'insert into encerra_caixa values(null,'''+data+''',now(),null,'''+login.txtUsuario.Text+''','''+caixa+''',''ENCERRADO'')',0,0);
        end;
       { with qrAcaoServ do
        begin
          Close;
          SQL.Clear;
          SQl.Add('insert into encerra_caixa values(null,'''+data+''','''+TimeToStr(now)+''',');
          SQL.add(''''+qrEC.fieldbyname('obs').AsString+''','''+usuario+''','''+caixa+''','''+qrEC.fieldbyname('status').AsString+''')');
          ExecSQL;
        end; }
        ShowMessage('Caixa encerrado com sucesso');
        close;
        login.showmodal;
   end;
   x:
end;

procedure Tpdv.AtualizarResgatarServidor1Click(Sender: TObject);
begin
//  ShowMessage('Servidor Remoto');
if naoPodeInserir = true then
begin
  ShowMessage('Caixa já encerrado e transmitido');
end
else
begin
  atualizaServ.data:=data;
  atualizaServ.idUsuario:=idUsuario;
  atualizaServ.caixa:=caixa;
    atualizaServ.data2:=data2;
  atualizaServ.usuario  :=usuario;
  atualizaServ.showModal;
end;
end;

procedure Tpdv.DBGrid3DblClick(Sender: TObject);
begin
  if naoPodeInserir = true then
  begin
    ShowMessage('Caixa já foi encerrado e transmitido');
  end
  else
  begin
   alterarFP.idVendas:=txtCVSel.Text;
   alterarFP.caixa:=caixa;
   alterarFP.Show;
  end;
end;

procedure Tpdv.CadastrodeMotivos1Click(Sender: TObject);
begin
 if usuario = 'LUIS' then
 begin
  cadmotivo.show;
 end
 else
 begin
   ShowMessage('Não é possivel cadastrar o motivo');
 end;
end;

procedure Tpdv.Button9Click(Sender: TObject);
begin
  selecionarMotivo.show;
end;

procedure Tpdv.ccClick(Sender: TObject);
begin
 if usuario = 'LUIS' then
 begin
  caixas.show;
 end;
end;

procedure Tpdv.btnTimeClick(Sender: TObject);
const
cjustif = #13#97#51;
cl12cpi = #13#77;
Esp =  #13+'P';
EscCR = #13;
Tab8 =#13#68#20;

var teveDesc,fin,total,dinheiro,ccredito,desconto,fiado,cdebito, idVendas,texto,cx,contador,produto,qtd,cont2:string;  arq:TextFile;   cont,z1,z:integer;

begin
  msql(qrConsulTemp,'select i.*,p.id as idProduto,p.descricao as produto from itens_vendas_tempMesa i inner join produto p on p.descricao=i.produto inner join imprimir_itens ii on ii.mesa = i.mesa',0,1);
  while(not qrConsulTemp.Eof)do
  begin
    if cbImpMesa.Checked=true then
    begin
       if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=1 then
       begin
         for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString)do
         begin
           with VDOCaPrinter2 do
           begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                contador:= 'CV: '+idVendas;
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);
                Replicate(00, 54);
                Font.Size := 12;
                Font.Name := 'Verdana';
               // Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, centraliza('VALE 1',40), True);
                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);

                Previous;
                EndDoc;
            end;
       end;
    end;
    if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=2 then
    begin

       msql(qrContador,'select ct.id_conf,c.sigla,c.obs,ct.cont from contador ct inner join configtick c on ct.id_conf=c.id where ct.caixa='''+caixa+''' and  c.id_produto='''+qrConsulTemp.FieldByName('idProduto').AsString+'''',0,1);
      cont:= qrContador.fieldbyname('cont').AsInteger;

      for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString) do
      begin

      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into porcoes values(null,'''+data+''','''+TimeToStr(now)+''',''FILIAL 2'','''+IntToStr(cont)+''',');
        Sql.Add(''''+idVendas+''','''+qrConsulTemp.FieldByName('produto').AsString+''',''PENDENTE'',NULL)');
        ExecSQL;
      end;
        for z1:=1 to 2 do
        begin
          with VDOCaPrinter2 do
          begin
            BeginDoc;
            Font.Size := 8;
            Font.Name := 'Verdana';
            Font.Style := [fsBold];
            cont2:= 'Nº: '+IntToStr(cont);
            contador:= 'CV: '+idVendas;
            Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
            Print(00,' '+contador,true);


            Replicate(00, 54);

        //   contador2:= '10'+qrx.fieldbyname('id').AsString;
            Font.Size := 12;
            Font.Name := 'Verdana';
            //Print(00,'                                 '+ contador, True);
            Font.Size := 12;
            Font.Name := 'Verdana';

            Print(00, centraliza('VALE 1 - '+cont2,40), True);

            Font.Style := [fsBold];
            Font.Size := 18;
            Font.Name := 'Verdana';

            Print(00,centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);
             Font.Size := 7;
            Font.Name := 'Verdana';

            Print(00,'', True);
            Print(00,qrContador.fieldbyname('obs').AsString, True);

            NewLine(15);
            EndDoc;
          end;
          end;
          cont := cont+1;
          msql(qrAcao,'update contador set cont = '''+IntToStr(cont)+''' where caixa='''+caixa+''' and id_conf='''+qrContador.fieldbyname('id_conf').asString+'''',0,0);
        end;
    end;
    end;
      end;
        msql(qrAcao,'delete from imprimir_itens',0,0);
end;

procedure Tpdv.Timer2Timer(Sender: TObject);
begin
  msql(qrTime,'select * from imprimir_itens',0,1);
  if(qrTime.RecordCount > 0) then
  begin
    btnTime.Click;
  END;
end;

end.
