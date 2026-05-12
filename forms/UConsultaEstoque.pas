unit UConsultaEstoque;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons, Grids, DBGrids, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Menus,DateUtils;


type
  TconsultaEstoque = class(TForm)
    GroupBox1: TGroupBox;
    txtProduto: TLabeledEdit;
    cbCaixa: TComboBox;
    Label7: TLabel;
    dt1: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    dt2: TDateTimePicker;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    qrConsulta: TZQuery;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrCaix: TZQuery;
    procedure BitBtn1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure AjustarColunas(DBGrid : TDBgrid);
    procedure FormShow(Sender: TObject);
    procedure cbCaixaSelect(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  consultaEstoque: TconsultaEstoque;

implementation

uses Biblioteca, Udm, Math;

{$R *.dfm}

procedure TconsultaEstoque.BitBtn1Click(Sender: TObject);
begin
  with qrConsulta do
    begin
      close;
      Sql.Clear;
      sql.add('select produto,caixa,sum(A)as A,sum(C)as C,sum(I)as I,sum(E)as E,sum(F)as F,sum(S)as S,sum(TC)as tc,sum(TD)as td');
      sql.add(',sum(Vendas)as Vendas,sum(EA)as EA,sum(EC)as EC,sum(EF)as EF,sum(ES)as es,sum(etc)as etc,sum(etd)as etd from vw_produtos');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where ativo=1 and caixa='''+cbCaixa.Text+'''');
      end
      else
      begin
        sql.Add('where ativo=1');
      end;
      if(txtProduto.Text<>'')then
      begin
        sql.Add('and produto like'''+txtProduto.Text+'%''');
      end;

      sql.Add(' and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''');
      sql.Add('group by caixa,produto');
      if(cbCaixa.Text<>'')or(txtProduto.Text<>'')then
      begin
        sql.Add('order by produto ');
      end
      else
      begin
      sql.Add('order by caixa,produto ');
      end;
      Open;
    end;
    AjustarColunas(DBGrid1);

end;



procedure TconsultaEstoque.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TconsultaEstoque.AjustarColunas(DBGrid : TDBgrid);
var
  ColumnCount, RowCount : integer;
  DataSetTemp : TDataSet;
  DataSourceTemp : TDataSource;
  contCol, contRow : integer;
  AValue : integer;
  MStrValue, AStrValue : string;
begin
  //captura colunas do dbgrid 
  ColumnCount := DBGrid.Columns.Count;
  //verifica se existem colunas
  if (ColumnCount = 0) then Exit;
  //verifica se o TDataSet do DataSource referenciado no DBGrid está ativo (haha)
  if not DBGrid.DataSource.DataSet.Active  then Exit;

  //captura em variáveis temporárias o dataset e datasource, e também a quantidade de linhas que sua query retornou no record count
  DataSetTemp := DBGrid.DataSource.DataSet;
  DataSourceTemp := DBGrid.DataSource;
  //esta instrução foi feita para evitar que o usuário veja o processo de redimensionamento do dbgrid.  
  DBGrid.DataSource := nil;
  RowCount := DataSetTemp.RecordCount;

  //varre todas as colunas do dbgrid
  for contCol := 0 to ColumnCount-1 do
  begin
    AValue := 0;
    AStrValue := '';

    DataSetTemp.First;
    //Seta o primeiro valor como o TÍTULO da coluna para evitar que os campos fiquem "invisíveis", quando não houver campo preenchido.
    MStrValue := DBGrid.Columns[contCol].Title.Caption;
    while not DataSetTemp.Eof do
    begin
    //captura valor e o length do campo atual 
      AValue := Length(DataSetTemp.FieldByName(DBGrid.Columns[contCol].FieldName).AsString);
      AStrValue := DataSetTemp.FieldByName(DBGrid.Columns[contCol].FieldName).AsString;
      DataSetTemp.Next;

      //verifica se a próxima variável é maior que a anterior
      //e mantém a maior.
      if length(MStrValue) < AValue then
        MStrValue := AStrValue;
    end;

    //seta a largura atual com o tamanho do campo maior capturado       
    //anteriormente (Observe que há uma conversão de texto para Width, 
    //isto é para capturar o valor real da largura do texto.)
    DBGrid.Columns[contCol].Width := Canvas.TextWidth(MStrValue)+8;
  end;

  //DataSource novamente referenciado, para evitar Acess Violation.
  DBGrid.DataSource := DataSourceTemp;
end;
procedure TconsultaEstoque.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
    dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
end;

procedure TconsultaEstoque.cbCaixaSelect(Sender: TObject);
begin
  BitBtn1.Click;
end;

procedure TconsultaEstoque.txtProdutoChange(Sender: TObject);
begin
  BitBtn1.Click;
end;

end.
