unit UPDV;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, ZConnection,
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
    TabSheet1: TTabSheet;
    TabSheet3: TTabSheet;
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
    TabSheet4: TTabSheet;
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
    BitBtn3: TBitBtn;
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
    VDOCaPrinter2: TVDOCaPrinter;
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
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure txtQtdKeyPress(Sender: TObject; var Key: Char);
    procedure consultarVendas;
    procedure btnLimparClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure txtDescontoKeyPress(Sender: TObject; var Key: Char);
    procedure btnDinheiroClick(Sender: TObject);
    procedure TabSheet1Show(Sender: TObject);
    procedure btnOutrosClick(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure btnConsVendasClick(Sender: TObject);
    procedure txtCVChange(Sender: TObject);
    procedure txtTotalChange(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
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
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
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
    procedure TabSheet4Show(Sender: TObject);
    procedure txtDescontoExit(Sender: TObject);
  private
    { Private declarations }    pg,idCategoria:string;
  public
    caixa,data,data2,idUsuario,produto:string; autorizaEstorno:integer;
  end;

var
  pdv: Tpdv;  produto:string;

implementation

uses Biblioteca, Udm, UFormaPgto, UEstoque, UPagamentos, UParametros,
  UControleVendas, uRelEncerraCaixa, UControleCliente, UControleUsuario,
  UPreRel, UFechamentoMensal, UControleFuncionario;

{$R *.dfm}

procedure Tpdv.Fechar1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure Tpdv.FormShow(Sender: TObject);
begin
  carregarParametros;
  //cbProduto.SetFocus;
 // cbImp.Checked:=true;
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
var desconto,precoVenda,precoCompra,qtdAtual,qtd,qtdImp:string;
begin
  if key=#13 then
  begin
    desconto:=txtDesconto.Text;
    if desconto='' then desconto:='0';
    precoCompra:=qrProd.fieldbyname('precoCompra').AsString;
    if precoVenda='' then precoVenda:='0';
    precoVenda:=txtPrecoVenda.Text;
    if precoVenda='' then precoVenda:='0';
    qtdAtual:=txtQtdAtual.Text;
    if qtdAtual='' then qtdAtual:='0';

    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*StrToFloat(txtQtd.Text));
    end
    else
    begin
      qtd:=txtQtd.Text;
    end;
      if (txtQtd.Text='')or(StrToFloat(qtd)> StrToFloat(qtdAtual))then
      begin
        ShowMessage('Quantidade em branco ou Quantidade maior que Atual');
      end
      else
      begin
        msql(qrEstoque,'select c.qtdImpressao from categoria c inner join produto p on p.id_categoria=c.id where p.descricao='''+produto+'''',0,1);
        qtdImp:=qrEstoque.fieldbyname('qtdImpressao').AsString;
        msql(qrEstoque,'insert into itens_vendas_temp values(null,'''+caixa+''','''+produto+''','''+txtQtd.Text+''',''0'','''+Tiravirgula(precoCompra)+''','''+Tiravirgula(precoVenda)+''','''+Tiravirgula(desconto)+''','''+Tiravirgula(qtdImp)+''')',0,0);
        limpar;
        consultarVendas;
       end;
  end;
  if key=#27 then
  begin
    //limpar;
    txtProduto.SetFocus;
  end;
end;

procedure Tpdv.consultarVendas;
var tt,qtdTemp,prod,qtdEst:string;
begin
  msql(qrConsultar,'select id,produto,precoVenda,sum(quantidade)as quantidade,sum(desconto)as desconto,sum((precoVenda - desconto)* quantidade)as total from itens_vendas_temp where caixa='''+caixa+''' group by produto,precoVenda order by id desc',0,1);
  msql(qrTotalVendas,'select sum((precoVenda - desconto)* quantidade)as total from itens_vendas_temp where caixa='''+caixa+'''',0,1);
  if qrTotalVendas.RecordCount > 0 then
  begin
     TNumericField(qrConsultar.FieldByName('precoVenda')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('desconto')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('total')).DisplayFormat := '0.00';
      TNumericField(qrConsultar.FieldByName('quantidade')).DisplayFormat := '00';
      tt:=FormatFloat('0.00',StrToFloatDef(qrTotalVendas.fieldbyname('total').AsString,0));
      txtTotalPagar.Text:=tt;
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
  txtProduto.Clear;
  txtProduto.SetFocus;
end;

procedure Tpdv.DBGrid1DblClick(Sender: TObject);
begin
   msql(qrAcao,'delete from itens_vendas_temp where id='''+qrConsultar.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,0);
   consultarVendas;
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

var idVendas,texto,cx,contador,produto,qtd,cont2:string;  arq:TextFile;   cont,z1,z:integer;

begin
  if txtTotalPagar.Text='' then begin ShowMessage('Total á Pagar em Branco'); goto lb; end;
  if StrToFloat(txtTotalPagar.Text)<=0 then begin ShowMessage('Total á Pagar menor ou igual a 0'); goto lb; end;
 //INSERIR VENDAS
  with qrAcao do
  begin
    Close;
    SQL.Clear;
    SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
    SQL.Add(''''+idUsuario+''',null,null,null,'''+Tiravirgula(txtTotalPagar.Text)+''',''1'','''')');
    ExecSQL
  end;
  msql(qrConsulTemp,'select max(id) as cv from vendas where caixa='''+caixa+'''',0,1);
  idVendas:=qrConsulTemp.fieldbyname('cv').AsString;

  //inserir forma pgto
  msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''','''+caixa+''',''DINHEIRO'','''+Tiravirgula(txtTotalPagar.Text)+''')',0,0);
  //baixa estoque

  AssignFile(arq,'COM4');
  texto:=' SITIO DO LUIS                 '+DateToStr(now)+ ' '+TimeToStr(now);


  //inserir itens de vendas
  msql(qrConsulTemp,'select * from itens_vendas_temp   where caixa='''+caixa+'''',0,1);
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
      SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('desconto').asString)+''',''1'')');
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
  btnLimpar.Click;

  //limpar
  txtPrecoVenda.Clear;
  txtTotalPagar.Clear;
  txtQtdAtual.Clear;
  txtDesconto.Clear;
  txtQtd.Clear;
  txtProduto.Clear;
  txtProduto.SetFocus;
  lb:
end;

procedure Tpdv.TabSheet1Show(Sender: TObject);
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
  formapgto.showmodal;
  x:
end;

procedure Tpdv.DBGrid2DblClick(Sender: TObject);
var tv,tf:string;
begin
  msql(qrItensVenda,'select * from itens_vendas  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+''' and ativo=1',0,1);
  msql(qrForma,'select * from formapgto  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,1);
 { msql(qrItensVenda,'select total from itens_vendas  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+''' and ativo=1',0,1);
  tv:=qrItensVenda.fieldbyname('total').AsString;
  if tv='' then tv:='0';
  msql(qrForma,'select sum(valor)from formapgto  where id_vendas='''+qrConsVendas.fieldbyname('id').AsString+''' and caixa='''+caixa+'''',0,1);
   }
  txtCVSel.Text:=qrConsVendas.fieldbyname('id').AsString;
end;

procedure Tpdv.btnConsVendasClick(Sender: TObject);
begin
  with qrConsVendas do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.id,v.hora, v.id_usuario, v.total, c.nome');
    SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
    SQL.Add('where v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
    Open;
  end;
end;

procedure Tpdv.txtCVChange(Sender: TObject);
begin
  if txtCV.Text<>'' then
  begin
    if rbMaiorIgual.Checked=true then
    begin
      with qrConsVendas do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select v.id,v.hora, v.id_usuario, v.total, c.nome');
        SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
        SQL.Add('where v.id>='''+txtCV.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
        Open;
      end;
    end
    else
    if rbMenorIgual.Checked=true then
    begin
      with qrConsVendas do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select v.id,v.hora, v.id_usuario, v.total, c.nome');
        SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
        SQL.Add('where v.id<='''+txtCV.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
        Open;
      end;
    end;
  end;
end;

procedure Tpdv.txtTotalChange(Sender: TObject);
begin
  if txtTotal.Text<>'' then
  begin
    if rbMaiorIgual.Checked=true then
    begin
      with qrConsVendas do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select v.id,v.hora, v.id_usuario,  v.total, v.pg, c.nome');
        SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
        SQL.Add('where v.total>='''+txtTotal.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
        Open;
      end;
    end
    else
    if rbMenorIgual.Checked=true then
    begin
      with qrConsVendas do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select v.id,v.hora, v.id_usuario,  v.total, v.pg, c.nome');
        SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
        SQL.Add('where v.total<='''+txtTotal.Text+''' and v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
        Open;
      end;
    end;
    end;
end;

procedure Tpdv.BitBtn3Click(Sender: TObject);
 var rp,qtd:integer; motivo:string;
 label x;
begin
  if autorizaEstorno=1 then
  begin
    rp:=application.MessageBox('Deseja Estornar as vendas?','Confirmação',4);
    if rp=6 then
    begin
      motivo := inputbox('Alerta', 'Digite o Motivo do Estorno', '');
      if motivo = '' then
      begin
         ShowMessage('Informe o Motivo');
      end
      else
      begin
        msql(qrConsulTemp,'select * from itens_vendas where id_vendas='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,1);
        while(not qrConsulTemp.Eof)do
        begin
          msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
          if qrBalde.RecordCount > 0 then
          begin
            inserirControleEstoque(qrAcao,caixa,
            data,'ESTORNO DE VENDAS',
            qrBalde.fieldbyname('produto').AsString,
            '0',qrBalde.fieldbyname('quantidade').AsString,
            '0','0','0',idUsuario,'1','');
          end;
          inserirControleEstoque(qrAcao,caixa,
            data,'ESTORNO DE VENDAS',
            qrConsulTemp.fieldbyname('produto').asString,
            qrConsulTemp.fieldbyname('quantidade').asString,
            '0',
            '0','0','1',idUsuario,'1','');
          qrConsulTemp.Next;
        end;
        msql(qrAcao,'update vendas set motivo='''+AnsiUpperCase(motivo)+''',ativo=0 where id='''+txtCVSel.Text+''' and caixa='''+caixa+'''',0,0);
        btnConsVendas.Click;
        qrItensVenda.SQL.Clear;
        qrForma.SQL.Clear;
        txtCVSel.Clear;
     end;
    end;
  end;
  x:
end;

procedure Tpdv.DBGrid4DblClick(Sender: TObject);
var precoVenda,desconto,quantidade,total:string;
begin
{  //if autorizaEstorno=1 then
 // begin
    precoVenda:=qrItensVenda.fieldbyname('precoVenda').AsString;
    if precoVenda='' then precoVenda:='0';
    quantidade:=qrItensVenda.fieldbyname('quantidade').AsString;
    if quantidade='' then quantidade:='0';
    desconto:=qrItensVenda.fieldbyname('desconto').AsString;
    if desconto='' then desconto:='0';
    total:=FormatFloat('0.00',StrToFloat(quantidade)*StrToFloat(precoVenda)-StrToFloat(desconto));
inserirControleEstoque(qrAcao,caixa,
      data,'ESTORNO',
      qrItensVenda.fieldbyname('produto').asString,
      qrItensVenda.fieldbyname('quantidade').asString,
      '0',
      '0','0','1',idUsuario,'1','');

    msql(qrAcao,'delete from formapgto where caixa='''+caixa+''' and id_vendas='''+txtCVSel.Text+'''',0,0);
    msql(qrAcao,'update itens_vendas set ativo=0 where caixa='''+caixa+''' and id='''+qrItensVenda.fieldbyname('id').AsString+'''',0,0);
    DBGrid2.OnDblClick(Sender);
    btnConsVendas.Click;
    qrForma.SQL.Clear;
 // end;      }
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
begin
  if key = vk_f2 then
  begin
    txtProduto.Clear;
    txtProduto.SetFocus;
  end;
  if key = vk_f3 then
  begin
    txtDesconto.SetFocus;
  end;
  if key = vk_f11 then
  begin
    if cbImp.Checked=true then
       cbImp.Checked:=false
    else
      cbImp.Checked:=true;
  end;
  if key = vk_f9 then
  begin
    btnDinheiro.Click;
  end;
  if key = vk_f8 then
  begin
    btnOutros.Click;
  end;
  if key = vk_f10 then
  begin
    btnLimpar.Click;
  end;
  if key = vk_f12 then
  begin
    btnRFiado.Click;
  end;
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
var id:integer;
begin
  IF KEY=#27 THEN
  begin
    txtDescricao.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    if  cbCategoria.Text='PGTO FUNCIONARIOS' then
    begin
      if cbFuncionario.Text='' then
      begin
        ShowMessage('Funcionário Obrigatório');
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
          SQL.Add(''''+cbCategoria.Text+''',''MOV.DIVERSOS'')');
          ExecSQL;
        end;
      end
      else
      if cbCD.Text='D' then
      begin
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
          SQL.Add(''''+cbCategoria.Text+''',''MOV.DIVERSOS'')');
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
    SQL.Add('select * from mov m WHERE m.ativo=1 and mov=''MD'' and m.caixa='''+caixa+''' and m.dataCadastro='''+data+'''');
    Open;
  end;
end;

procedure Tpdv.gridMovDiversosDblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrMD,'update mov set ativo=0 where caixa='''+caixa+''' and id='''+qrConsMD.fieldbyname('id').AsString+'''',0,0);
    msql(qrMD,'update controleFuncionario set ativo=0 where id_mov='''+qrConsMD.fieldbyname('id').AsString+'''',0,0);
    btnConsMD.Click;
  end;
end;

procedure Tpdv.mCEClick(Sender: TObject);
begin
  estoque.idUsuario:=idUsuario;
  estoque.data:=data;
  estoque.showModal;
end;

procedure Tpdv.btnRFiadoClick(Sender: TObject);
begin
  pagamentos.data:=data;
  pagamentos.idUsuario:=idUsuario;
  pagamentos.caixa:=caixa;
  pagamentos.showModal;
end;

procedure Tpdv.Parmetros1Click(Sender: TObject);
begin
  parametros.showModal;
end;

procedure Tpdv.RadioButton1Click(Sender: TObject);
begin
  with qrConsVendas do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.pg,v.id,v.hora, v.id_usuario, v.descontoGeral, v.total, v.pg, c.nome');
    SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
    SQL.Add('where pg=''PARCIAL'' AND v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
    Open;
  end;
  DBGrid2.OnDblClick(Sender);
end;

procedure Tpdv.RadioButton2Click(Sender: TObject);
begin
  with qrConsVendas do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.pg,v.id,v.hora, v.id_usuario, v.descontoGeral, v.total, v.pg, c.nome');
    SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente');
    SQL.Add('where pg=''TOTAL'' AND v.caixa='''+caixa+'''  and v.dataCadastro='''+data+''' and v.ativo=1 group by v.id order by v.id desc');
    Open;
  end;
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
var trac,trad,recFiadoDin,saldoAnt,tic,movc,movd,ttDin,ttCC,ttcd,ttf,recF,trC,trD,pcc,pcd,desconto,saldoAnterior:string;
label x;
begin
   //saldo Anterior
   msql(qrEncerra,'select sum(f.valor)as tic from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro<'''+data+''' and v.ativo=1 and f.caixa='''+caixa+''' and f.forma=''DINHEIRO''',0,1);
   tic:=qrEncerra.fieldbyname('tic').AsString;
   if tic = '' then tic:='0';

   msql(qrEncerra,'select sum(credito)as movc from mov where dataCadastro<'''+data+''' and ativo=1 and cd=''C'' and caixa='''+caixa+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''',0,1);
   movc:=qrEncerra.fieldbyname('movc').AsString;
   if movc = '' then movc:='0';

   msql(qrEncerra,'select sum(m.credito)as trac from mov m  where m.dataCadastro<'''+data+''' and m.ativo=1 and m.caixa='''+caixa+''' and m.cd=''C''  and m.categoria=''TRANSF.RECURSOS''',0,1);
   trac:=qrEncerra.fieldbyname('trac').AsString;
   if trac = '' then trac:='0';

   msql(qrEncerra,'select sum(m.debito)as trad from mov m  where m.dataCadastro<'''+data+''' and m.ativo=1 and  m.caixa='''+caixa+''' and m.cd=''D''   and m.categoria=''TRANSF.RECURSOS''',0,1);
   trad:=qrEncerra.fieldbyname('trad').AsString;
   if trad = '' then trad:='0';

   msql(qrEncerra,'select sum(debito)as movd from mov where dataCadastro<'''+data+''' and cd=''D'' and caixa='''+caixa+''' and mov=''MD'' and ativo=1',0,1);
   movd:=qrEncerra.fieldbyname('movd').AsString;
   if movd = '' then movd:='0';

   msql(qrEncerra,'select sum(VALOR)as recFiadoDin from pagamentos where  forma=''DINHEIRO'' AND dataCadastro<'''+data+''' and caixa='''+caixa+''' and ativo=1',0,1);
   recFiadoDin:=qrEncerra.fieldbyname('recFiadoDin').AsString;
   if recFiadoDin =''  then recFiadoDin:='0';

   saldoAnterior:=FormatFloat('0.00',(StrToFloat(tic)+StrToFloat(movc)+StrToFloat(trac)+StrToFloat(recFiadoDin))-(StrToFloat(movd)+StrToFloat(trad)));
   if saldoAnterior ='' then saldoAnterior:='0';
   txtSaldAnt.Text:=saldoAnterior;


   //Total de Receitas Vendas

   msql(qrEncerra,'select sum(f.valor)as tic from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and f.caixa='''+caixa+''' and v.ativo=1' ,0,1);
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

   msql(qrEncerra,'select sum(f.valor)as ttcc from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and F.caixa='''+caixa+''' and v.ativo=1 and f.forma=''CCREDITO''',0,1);
   ttcc:=qrEncerra.fieldbyname('ttcc').AsString;
   if ttcc = '' then ttcc:='0';
   txtCCred.Text:=FormatFloat('0.00',StrToFloat(ttcc));

      //Total em Desconto

   msql(qrEncerra,'select sum(f.valor)as ttcc from vendas v inner join formapgto f on v.id=f.id_vendas where v.dataCadastro='''+data+''' and F.caixa='''+caixa+''' and v.ativo=1 and f.forma=''DESCONTO''',0,1);
   ttcc:=qrEncerra.fieldbyname('ttcc').AsString;
   if ttcc = '' then ttcc:='0';
   txtTotalDesconto.Text:=FormatFloat('0.00',StrToFloat(ttcc));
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
   txtSald.Text:=FormatFloat('0.00',StrToFloat(recFiadoDinheiro.Text)+StrToFloat(txtTransfC.Text)+StrToFloat(txtdIN.Text)+StrToFloat(txtRecMD.Text)+StrToFloat(txtSaldAnt.Text)-StrToFloat(txtDespMD.Text)- StrToFloat(txtTransfD.Text));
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
  controleCliente.showModal;
end;

procedure Tpdv.mCUClick(Sender: TObject);
begin
  controleUsuario.showModal;
end;

procedure Tpdv.mRClick(Sender: TObject);
begin
  preRel.showmodal;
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
  msql(qrCategoria,'select id,descricao from parametros where ativo=1 and tipo=''CMD'' order by descricao asc',0,1);
  cbCategoria.Items.Clear;
  cbCategoria.Items.Add('');
  cbCategoria.Items.Add('PGTO FUNCIONARIOS');
  cbCategoria.Items.Add('TRANSF.RECURSOS');
  with qrCategoria do
  begin
    while not qrCategoria.Eof do
      begin
        cbCategoria.Items.Add(qrCategoria.fieldbyname('descricao').AsString);
        qrCategoria.Next;
      end;
  end;
  msql(qrCategoria,'select nome from funcionario where ativo=1 order by nome asc',0,1);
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
    msql(qrProd,'select descricao,precoVenda,precoCompra from produto where descricao like '''+txtProduto.Text+'%'' order by descricao asc',0,1);
  end;
end;

procedure Tpdv.DBGrid5KeyPress(Sender: TObject; var Key: Char);
var qtd,qtdTemp,qtdEst,prod:string;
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

    msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_temp where produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    qtdTemp:=qrQtdAtual.fieldbyname('qtd').AsString;
    if qtdTemp='' then qtdTemp:='0';

    if caixa='MATRIZ 2' then
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where produto='''+prod+''' and caixa=''MATRIZ''',0,1);
    end
    else
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where produto='''+prod+''' and caixa='''+caixa+'''',0,1);
    end;

    qtdEst:=qrQtdAtual.fieldbyname('qtd2').AsString;
    if qtdEst='' then qtdEst:='0';
    txtQtdAtual.Text:=FormatFloat('00',StrToFloat(qtdEst)-StrToFloat(qtdTemp));
    txtQtd.SetFocus;
  end;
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
    cbFuncionario.Enabled:=FALSE;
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

procedure Tpdv.TabSheet4Show(Sender: TObject);
begin
  carregarParametros;
  cbCategoria.DroppedDown:=TRUE;
  cbCategoria.SetFocus;
end;

procedure Tpdv.txtDescontoExit(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('O Desconto é prejudicial para a Empresa, Deseja realmente realizar a operação?','Alerta',4);
  if rp=6 then
  begin
    txtQtd.SetFocus;
  end
  else
  begin
    txtDesconto.Clear;
    txtQtd.SetFocus;
  end;
end;

end.
