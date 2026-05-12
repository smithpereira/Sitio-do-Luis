unit UGeradorRelatorioItensVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DateUtils,Buttons, ComCtrls, CheckLst, Menus, QRCtrls, ExtCtrls,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TGeradorRelatorioItensVendas = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ListBox1: TListBox;
    Label1: TLabel;
    IncluirCampo: TBitBtn;
    RemoverCampo: TBitBtn;
    ListBox2: TListBox;
    Label2: TLabel;
    Label3: TLabel;
    CampoUp: TBitBtn;
    CampoDown: TBitBtn;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    CheckListBox1: TCheckListBox;
    Label4: TLabel;
    OrdemUp: TBitBtn;
    OrdemDown: TBitBtn;
    Gerar: TBitBtn;
    cbProduto: TComboBox;
    txtCV: TLabeledEdit;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    Label5: TLabel;
    rbAtivo: TRadioButton;
    rbInativo: TRadioButton;
    qrComboProduto: TZQuery;
    Label6: TLabel;
    cbCaixa: TComboBox;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function PosCampo(Campo:String):Integer;
    procedure IncluirCampoClick(Sender: TObject);
    procedure RemoverCampoClick(Sender: TObject);
    procedure CampoUpClick(Sender: TObject);
    procedure CampoDownClick(Sender: TObject);
    procedure OrdemUpClick(Sender: TObject);
    procedure OrdemDownClick(Sender: TObject);
    procedure GerarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public

   Pagina:Integer;

    QrLabel:array[1..13] of TQrLabel;

    QrDbText:array[1..13] of TQrDbtext;

    Desc,Campo:array[1..13] of String;

    Largura:Array[1..13] of Integer;
  end;

var
  GeradorRelatorioItensVendas: TGeradorRelatorioItensVendas;

implementation

uses URelConsultaVendas, Udm, Biblioteca;

{$R *.dfm}

procedure TGeradorRelatorioItensVendas.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TGeradorRelatorioItensVendas.FormCreate(Sender: TObject);
var

 i:integer;

begin

 // Matriz com Nome de Campo da Tabela

 Campo[1] := 'dataCadastro';

 Campo[2] := 'hora';

 Campo[3] := 'caixa';

 Campo[4] := 'id_vendas';

 Campo[5] := 'produto';

 Campo[6] := 'quantidade';

 Campo[7] := 'peso';

 Campo[8] := 'precoCompra';

 Campo[9] := 'precoVenda';

 Campo[10] := 'desconto';

 // Matriz Com Descrição das Colunas do Relatório

 Desc[1] := 'Data';

 Desc[2] := 'Hora';

 Desc[3] := 'Caixa';

 Desc[4] := 'CV';

 Desc[5] := 'Produto';

 Desc[6] := 'Quantidade';

 Desc[7] := 'Peso';

 Desc[8] := 'P. Compra';

 Desc[9] := 'P. Venda';

 Desc[10] := 'Desconto';


 // Matriz Com a Largura das Colunas

 Largura[1] := 15;   //data

 Largura[2] := 15;   //hora

 Largura[3] := 15;     //caixa

 Largura[4] := 15;   //cv

 Largura[5] := 25;    //produto

 Largura[6] := 15;    //quantidade

 Largura[7] := 15;   //peso

 Largura[8] := 15;   //precoCompra

  Largura[9] := 15;    //precoVenda

 Largura[10] := 15;    //desconto

 // Colocamos as Descrições dos Campos para Seleção no Listbox e CheckListbox

 for i := 1 to 10 do

   begin

    CheckListBox1.Items.Add(Desc[i]);

    ListBox1.Items.Add(Desc[i]);

   end;

end;

function TGeradorRelatorioItensVendas.PosCampo(Campo: String): Integer;
var
 i:integer;

begin

 for i := 1 to 13 do

   begin

   if Campo = Desc[i] then

     begin

       Result := i;

       Break;

     end;

   end;

end;

procedure TGeradorRelatorioItensVendas.IncluirCampoClick(Sender: TObject);
begin
// Verificamos se existem itens

if Listbox1.ItemIndex >= 0 then

  begin

   // Verificamos se o nº de caracteres do campo não ultrapassa o total da pagina

   if Pagina + Largura[PosCampo(Listbox1.Items.Strings[ListBox1.ItemIndex])] > 250 then

       ShowMessage('Campo Supera o Tamanho da Pagina')

    else

      begin

        // Adiciona o Campo escolhido na lista de seleção

        Pagina :=  Pagina + Largura[PosCampo(Listbox1.Items.Strings[ListBox1.ItemIndex])];

        ListBox2.Items.Add(ListBox1.Items.Strings[ListBox1.ItemIndex]);

        ListBox1.Items.Delete(ListBox1.ItemIndex);

      end;

  end;

end;

procedure TGeradorRelatorioItensVendas.RemoverCampoClick(Sender: TObject);
begin
if Listbox2.ItemIndex >= 0 then

  begin

     Pagina :=  Pagina - Largura[PosCampo(Listbox2.Items.Strings[ListBox2.ItemIndex])];

     ListBox1.Items.Add(ListBox2.Items.Strings[ListBox2.ItemIndex]);

     ListBox2.Items.Delete(ListBox2.ItemIndex);

  end;
end;

procedure TGeradorRelatorioItensVendas.CampoUpClick(Sender: TObject);
var

 i: integer;

begin

 if Listbox2.ItemIndex > 0 then

  begin

    i := ListBox2.ItemIndex;

    ListBox2.Items.Move(i,i-1);

    ListBox2.ItemIndex := i-1;

  end;

end;



procedure TGeradorRelatorioItensVendas.CampoDownClick(Sender: TObject);
var

 i:integer;

begin

 if Listbox2.ItemIndex < ListBox2.Items.Count - 1  then

  begin

    i := ListBox2.ItemIndex;

    ListBox2.Items.Move(i,i+1);

    ListBox2.ItemIndex := i+1;

  end;

end;

procedure TGeradorRelatorioItensVendas.OrdemUpClick(Sender: TObject);
var

 i:integer;

begin

 if CheckListbox1.ItemIndex > 0 then

  begin

    i := CheckListBox1.ItemIndex;

    CheckListBox1.Items.Move(i,i-1);

    CheckListBox1.ItemIndex := i-1;

  end;

end;

procedure TGeradorRelatorioItensVendas.OrdemDownClick(Sender: TObject);
var

 i:integer;

begin

 if CheckListbox1.ItemIndex < CheckListBox1.Items.Count - 1  then

  begin

    i := CheckListBox1.ItemIndex;

    CheckListBox1.Items.Move(i,i+1);

    CheckListBox1.ItemIndex := i+1;

  end;

end;

procedure TGeradorRelatorioItensVendas.GerarClick(Sender: TObject);
var

 i,i2,i3, Col, Tamc:integer;

 NCampo,Ordem:String;

begin



//Verificamos se existem Campos Selecionados

 if Listbox2.Items.Count > 0 then

 begin

 Col := 5;



 for i := 0 to listbox2.Items.Count -1 do

   begin

     Tamc   := Largura[PosCampo(ListBox2.Items.Strings[i])] ;

     NCampo := Campo[PosCampo(ListBox2.Items.Strings[i])];


     QrLabel[i+1] := TQrLabel.Create(relConsultaVendas.Bands.ColumnHeaderBand);

     QrLabel[i+1].Parent     := relConsultaVendas.Bands.ColumnHeaderBand;

     QrLabel[i+1].Left       := Col;

     QrLabel[i+1].Top        := 4;

     QrLabel[i+1].Caption    := ListBox2.Items.Strings[i];

     QrLabel[i+1].Font.Style := [fsbold];


     //Criando Componentes de Exibição de Dados das Colunas

     QrDbtext[i+1] := TQrDbtext.Create(relConsultaVendas.Bands.DetailBand);

     QrDbText[i+1].Parent    :=  relConsultaVendas.Bands.DetailBand;

     QrDbText[i+1].Left       := Col;

     QrDbText[i+1].Top        := 4;

     QrDbText[i+1].DataSet   := relConsultaVendas.qr;

     QrDbText[i+1].DataField := NCampo;



     //Obtendo o Valor da próxima Coluna. Como o valor precisa ser em pixel multiplicamos por

    //  5 o tamanho do Campo.

     Col := Col + (5 * Tamc);



     // Alinhamos a direita o Campo Salario

   {  if NCampo = 'SALARIO' then

       begin

         QrDbText[i+1].AutoSize  := False;

         QrDbText[i+1].Alignment := taRightJustify;

       end;   }

   end;

 

 // Criando Ordenação

 Ordem := '';

 for i2 := 0 to CheckListBox1.Items.Count - 1 do

   begin

    if CheckListBox1.Checked[i2] = True then

       begin

         if Ordem = '' then

            Ordem := Ordem +' Order by ' + Campo[PosCampo(CheckListBox1.Items.Strings[i2])]

          else

            Ordem := Ordem +' , ' + Campo[PosCampo(CheckListBox1.Items.Strings[i2])];

       end;

   end;

 

//Passamos as instruções SQL

    with relConsultaVendas.qr do
    begin
      CLose;
      SQL.Clear;
      SQL.add('select * from itens_vendas i inner join vendas v on v.id=i.id_vendas');

       if rbAtivo.Checked=true then
        begin
          sql.Add('where v.ativo=1');
          relConsultaVendas.QRLabel7.Caption:='Relatório de Consulta de Itens da Vendas - Ativas';
        end
        else
        if rbInativo.Checked=true then
        begin
          sql.Add('where v.ativo=0');
          relConsultaVendas.QRLabel7.Caption:='Relatório de Consulta de Itens da Vendas - Inativas';

        end;
        if cbProduto.Text<>'' then
        begin
          sql.Add('and i.produto='''+cbProduto.Text+'''');
        end;
        if cbCaixa.Text<>'' then
        begin
          sql.Add('and v.caixa='''+cbCaixa.Text+'''');
          relConsultaVendas.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
        end
        else
        begin
          relConsultaVendas.qrCaixa.Caption:='Caixa: Todos';
        end;
        if txtCV.Text<>'' then
        begin
          sql.Add('and v.id='''+txtCV.Text+'''');
        end;
       SQL.add('and v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''');
       Open;
    end;
 //Chamamos o Relatório
relConsultaVendas.qrData.Caption:=DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
 relConsultaVendas.Pagina:=Pagina;
 relConsultaVendas.Preview;



 //Liberamos os Componentes utilizados

 for i3 := 0 to listbox2.Items.Count -1 do
    begin

     QrLabel[i3+1].free;

     QrDbText[i3+1].free;

    end;

 end;
 end;



procedure TGeradorRelatorioItensVendas.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  msql(qrComboProduto,'select descricao from produto where ativo=1 order by descricao asc',0,1);
  cbProduto.Items.Clear;
  cbProduto.Items.Add('');
  with qrComboProduto do
  begin
    while not qrComboProduto.Eof do
      begin
        cbProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
        qrComboProduto.Next;
      end;
  end;
end;

end.
