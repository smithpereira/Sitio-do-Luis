unit UGeradorRelatorio;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DateUtils,Buttons, ComCtrls, CheckLst, Menus, QRCtrls, ExtCtrls,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TGeradorRelatorio = class(TForm)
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
    cbCaixa: TComboBox;
    txtCV: TLabeledEdit;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    Label5: TLabel;
    rbAtivo: TRadioButton;
    rbInativo: TRadioButton;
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
  GeradorRelatorio: TGeradorRelatorio;

implementation

uses URelConsultaVendas, Udm, Biblioteca;

{$R *.dfm}

procedure TGeradorRelatorio.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TGeradorRelatorio.FormCreate(Sender: TObject);
var

 i:integer;

begin

 // Matriz com Nome de Campo da Tabela

 Campo[1] := 'motivo';

 Campo[2] := 'nome';

 Campo[3] := 'id';

 Campo[4] := 'dataCadastro';

 Campo[5] := 'hora';

 Campo[6] := 'caixa';

 Campo[7] := 'login';

 Campo[8] := 'total';

 Campo[9] := 'dinheiro';

 Campo[10] := 'ccredito';

 Campo[11] := 'cdebito';

 Campo[12] := 'fiado';

 Campo[13] := 'desconto';

 // Matriz Com Descrição das Colunas do Relatório

 Desc[1] := 'Motivo';

 Desc[2] := 'Nome';

 Desc[3] := 'CV';

 Desc[4] := 'Data';

 Desc[5] := 'Hora';

 Desc[6] := 'Caixa';

 Desc[7] := 'Usuário';

 Desc[8] := 'Total';

 Desc[9] := 'Dinheiro';

 Desc[10] := 'C.Crédito';

 Desc[11] := 'C.Débito';

 Desc[12] := 'Fiado';

 Desc[13] := 'Desconto';

 // Matriz Com a Largura das Colunas

 Largura[1] := 20;   //mot

 Largura[2] := 20;   //nom

 Largura[3] := 15;     //cv

 Largura[4] := 15;   //data

 Largura[5] := 15;    //hora

 Largura[6] := 15;    //cax

 Largura[7] := 15;   //usu

 Largura[8] := 15;   //total

  Largura[9] := 15;    //dinh

 Largura[10] := 15;    //cc

 Largura[11] := 15;   //cd

 Largura[12] := 15;   //fiad

  Largura[13] := 15;   //desc

 // Colocamos as Descrições dos Campos para Seleção no Listbox e CheckListbox

 for i := 1 to 13 do

   begin

    CheckListBox1.Items.Add(Desc[i]);

    ListBox1.Items.Add(Desc[i]);

   end;

end;

function TGeradorRelatorio.PosCampo(Campo: String): Integer;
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

procedure TGeradorRelatorio.IncluirCampoClick(Sender: TObject);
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

procedure TGeradorRelatorio.RemoverCampoClick(Sender: TObject);
begin
if Listbox2.ItemIndex >= 0 then

  begin

     Pagina :=  Pagina - Largura[PosCampo(Listbox2.Items.Strings[ListBox2.ItemIndex])];

     ListBox1.Items.Add(ListBox2.Items.Strings[ListBox2.ItemIndex]);

     ListBox2.Items.Delete(ListBox2.ItemIndex);

  end;
end;

procedure TGeradorRelatorio.CampoUpClick(Sender: TObject);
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



procedure TGeradorRelatorio.CampoDownClick(Sender: TObject);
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

procedure TGeradorRelatorio.OrdemUpClick(Sender: TObject);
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

procedure TGeradorRelatorio.OrdemDownClick(Sender: TObject);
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

procedure TGeradorRelatorio.GerarClick(Sender: TObject);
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
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, u.login, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v inner join usuario u on v.id_usuario=u.id left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      if cbCaixa.Text <> '' then
      begin
        SQL.Add('where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''');
        relConsultaVendas.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        SQL.Add('where v.ativo=1');
        relConsultaVendas.qrCaixa.Caption:='Caixa: Todos';
      end;
      if rbAtivo.Checked =true then
      begin
        relConsultaVendas.QRLabel7.Caption:='Relatório de Consulta de Vendas - Ativas';
        SQL.Add('and v.ativo=1');
      end;
      if rbInativo.Checked =true then
      begin
        relConsultaVendas.QRLabel7.Caption:='Relatório de Consulta de Vendas - Inativas';
        SQL.Add('and v.ativo=0');
      end;
      if txtCV.Text <> '' then
      begin
        SQL.Add('and v.id='''+txtCV.Text+'''');
      end;
      SQL.Add('group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome');
      if Ordem <> '' then
      begin
       SQL.Add(Ordem);
      end;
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



procedure TGeradorRelatorio.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
end;

end.
